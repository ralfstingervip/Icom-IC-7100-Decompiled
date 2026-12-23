// Post-analysis: decompile every IDA function; one "@@ ea name status" record per function in decomp.txt.
import ghidra.app.decompiler.*;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.mem.MemoryBlock;
import ghidra.program.model.pcode.*;
import ghidra.program.model.symbol.SourceType;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;

public class DecompileAll extends GhidraScript {
	@Override
	protected void run() throws Exception {
		Path d = Path.of(getScriptArgs()[0]);
		List<String> rows = Files.readAllLines(d.resolve("funcs.tsv"));
		for (String l : rows) {
			String[] f = l.split("\t");
			Address a = toAddr(Long.parseUnsignedLong(f[0], 16));
			if (getFunctionAt(a) == null) { disassemble(a); createFunction(a, f[2]); }
			Function fn = getFunctionAt(a);
			if (fn != null && !fn.getName().equals(f[2])) try { fn.setName(f[2], SourceType.IMPORTED); } catch (Exception e) { }
		}
		// RX: a jump that leaves an IDA function for another function's entry is a tail call, not part of the body.
		if (currentProgram.getLanguageID().toString().startsWith("RX")) {
			TreeMap<Long, Long> ends = new TreeMap<>();
			for (String l : rows) { String[] f = l.split("\t"); ends.put(Long.parseUnsignedLong(f[0], 16), Long.parseUnsignedLong(f[1], 16)); }
			Set<Long> owners = new TreeSet<>();
			for (var it = currentProgram.getListing().getInstructions(true); it.hasNext();) {
				var in = it.next();
				if (!in.getFlowType().isJump() || in.getFlows().length > 1) continue;
				long at = in.getAddress().getOffset();
				var own = ends.floorEntry(at);
				// "jmp rN" with no recovered switch targets is a tail call through a function pointer.
				if (own != null && in.getFlowType().isComputed() && in.getFlows().length == 0) {
					in.setFlowOverride(ghidra.program.model.listing.FlowOverride.CALL_RETURN); owners.add(own.getKey()); continue;
				}
				if (in.getFlows().length != 1) continue;
				long to = in.getFlows()[0].getOffset();
				if (own == null || at >= own.getValue() || !ends.containsKey(to) || to == own.getKey()) continue;
				in.setFlowOverride(ghidra.program.model.listing.FlowOverride.CALL_RETURN);
				owners.add(own.getKey());
			}
			for (long o : owners) { removeFunctionAt(toAddr(o)); }
			for (String l : rows) { String[] f = l.split("\t"); Address a = toAddr(Long.parseUnsignedLong(f[0], 16)); if (getFunctionAt(a) == null) createFunction(a, f[2]); }
			println("tail calls in " + owners.size() + " functions");
		}
		// RX big-endian: only instructions are stored word-swapped, so constants between them go back to their raw byte order.
		// Bytes inside an IDA function are left alone: the decompiler also follows code the listing has not disassembled.
		int restored = 0;
		TreeMap<Long, Long> body = new TreeMap<>();
		for (String l : rows) { String[] f = l.split("\t"); body.put(Long.parseUnsignedLong(f[0], 16), Long.parseUnsignedLong(f[1], 16)); }
		for (String l : Files.readAllLines(d.resolve("sw4.tsv"))) {
			String[] f = l.split("\t");
			long lo = Long.parseUnsignedLong(f[0], 16), hi = Long.parseUnsignedLong(f[1], 16);
			byte[] img = new byte[(int) (hi - lo)];
			currentProgram.getMemory().getBytes(toAddr(lo), img);
			for (int i = 0; i < img.length; i++) {
				Address a = toAddr(lo + i);
				var in = body.floorEntry(lo + i);
				if (in != null && lo + i < in.getValue() || currentProgram.getListing().getInstructionContaining(a) != null) continue;
				currentProgram.getListing().clearCodeUnits(a, a, false);
				currentProgram.getMemory().setByte(a, img[i ^ 3]); restored++;
			}
		}
		println("constants restored: " + restored + " bytes");
		// Bottom-up parameter recovery, so call sites show their arguments.
		new ghidra.app.cmd.function.DecompilerParameterIdCmd("Params", currentProgram.getMemory(), SourceType.ANALYSIS, true, true, 60)
			.applyTo(currentProgram, monitor);
		fixSignatures(rows);
		Map<String, String> out = decompile(rows, d);
		// Waiting on a RAM flag that an interrupt changes looks like an endless loop, and the code after it is dropped.
		// Retry those functions with RAM volatile; keep the retry where it recovers code.
		List<String> retry = new ArrayList<>();
		for (String l : rows) if (removed(out.get(l)) > 0) retry.add(l);
		List<MemoryBlock> ram = new ArrayList<>();
		for (MemoryBlock b : getMemoryBlocks()) if (!b.isInitialized() && !b.isVolatile()) { b.setVolatile(true); ram.add(b); }
		int kept = 0;
		for (var e : decompile(retry, d).entrySet())
			if (removed(e.getValue()) < removed(out.get(e.getKey()))) { out.put(e.getKey(), e.getValue()); kept++; }
		for (MemoryBlock b : ram) b.setVolatile(false);
		println("removed blocks: " + retry.size() + " functions, recovered in " + kept);
		try (var w = Files.newBufferedWriter(d.resolve("decomp.txt"))) { for (String l : rows) w.write(out.get(l)); }
		// Byte ranges behind each function's C, so coverage can be checked against the disassembly.
		try (var w = Files.newBufferedWriter(d.resolve("bodies.tsv"))) {
			for (String l : rows) { Function fn = getFunctionAt(toAddr(Long.parseUnsignedLong(l.split("\t")[0], 16)));
				if (fn != null) for (var r : fn.getBody()) w.write(l.split("\t")[0] + "\t" + r.getMinAddress().getOffset() + "\t" + (r.getMaxAddress().getOffset() + 1) + "\n"); }
		}
	}

	// Two mistakes of the bottom-up parameter recovery, corrected with evidence from the callers and repeated until nothing changes:
	// 1) A function that only passes on an inner call's result is typed void. If a caller uses the result register, it returns something.
	// 2) Left-over registers are taken for parameters. If a caller passes a register that the call before destroyed (or that it never
	//    received itself), the callee does not take that parameter nor the ones after it.
	void fixSignatures(List<String> rows) throws Exception {
		String lang = currentProgram.getLanguageID().toString();
		var ret = currentProgram.getRegister(lang.startsWith("RX") ? "R1" : lang.startsWith("h8s") ? "er0" : "A4");
		Set<Function> todo = new LinkedHashSet<>(), everyone = new LinkedHashSet<>();
		for (String l : rows) { Function f = getFunctionAt(toAddr(Long.parseUnsignedLong(l.split("\t")[0], 16))); if (f != null) everyone.add(f); }
		todo.addAll(everyone);
		for (int round = 1; !todo.isEmpty() && round < 40; round++) {
			Set<Function> found = ConcurrentHashMap.newKeySet();
			Map<Function, Integer> cut = new ConcurrentHashMap<>(), regs = new HashMap<>();   // regs: read once, not from the threads
			for (Function g : everyone) { var ps = g.getParameters(); regs.put(g, ps.length > 0 && ps[ps.length - 1].isStackVariable() ? 0 : ps.length); }   // stack arguments: R1-R4 are all in use
			ThreadLocal<DecompInterface> dis = ThreadLocal.withInitial(() -> { var di = new DecompInterface(); var o = new DecompileOptions(); o.grabFromProgram(currentProgram); di.setOptions(o); di.openProgram(currentProgram); all.add(di); return di; });
			ExecutorService ex = Executors.newFixedThreadPool(10);
			List<Future<?>> fs = new ArrayList<>();
			for (Function fn : todo) fs.add(ex.submit(() -> {
				var hf = dis.get().decompileFunction(fn, 60, monitor).getHighFunction();
				if (hf == null) return;
				for (var it = hf.getPcodeOps(); it.hasNext();) {
					var op = it.next();
					if (op.getOpcode() == PcodeOp.CALL) {
						Function g = getFunctionAt(op.getInput(0).getAddress());
						if (g == null || !regs.containsKey(g)) continue;
						for (int i = 2; i < op.getNumInputs() && i <= regs.get(g); i++)
							if (leftOver(op.getInput(i))) { cut.merge(g, i - 1, Math::min); break; }
						continue;
					}
					if (op.getOpcode() != PcodeOp.INDIRECT || op.getOutput() == null || !op.getOutput().getDescendants().hasNext()) continue;
					var r = currentProgram.getRegister(op.getOutput().getAddress(), op.getOutput().getSize());
					if (r == null || !r.getBaseRegister().equals(ret.getBaseRegister()) || !op.getInput(0).isConstant()) continue;
					var by = hf.getOpRef((int) op.getInput(1).getOffset());
					if (by == null || by.getOpcode() != PcodeOp.CALL) continue;
					Function g = getFunctionAt(by.getInput(0).getAddress());
					if (g != null && g.getReturnType() instanceof ghidra.program.model.data.VoidDataType) found.add(g);
				}
			}));
			for (var f : fs) f.get();
			ex.shutdown(); for (var di : all) di.dispose(); all.clear();
			var u4 = ghidra.program.model.data.Undefined4DataType.dataType;
			for (Function g : found) {
				if (g.hasCustomVariableStorage()) g.setReturn(u4, new ghidra.program.model.listing.VariableStorage(currentProgram, ret), SourceType.USER_DEFINED);
				else g.setReturnType(u4, SourceType.USER_DEFINED);
			}
			int cuts = 0; todo = new LinkedHashSet<>(found);
			for (var e : cut.entrySet()) {
				Function g = e.getKey(); int n = g.getParameters().length;
				for (int k = n - 1; k >= e.getValue(); k--) g.removeParameter(k);
				cuts++; todo.add(g); todo.addAll(g.getCallingFunctions(monitor));
			}
			println("signatures, round " + round + ": " + found.size() + " results added, " + cuts + " parameter lists shortened");
		}
	}

	// Value left in a register by an earlier call, or a register the function itself never received.
	boolean leftOver(Varnode v) {
		for (PcodeOp d = v.getDef(); d != null && (d.getOpcode() == PcodeOp.CAST || d.getOpcode() == PcodeOp.COPY || d.getOpcode() == PcodeOp.SUBPIECE); d = v.getDef()) v = d.getInput(0);
		PcodeOp d = v.getDef();
		if (d == null) return v.isInput() && v.isRegister() && v.getHigh() != null && !(v.getHigh() instanceof HighParam);
		return d.getOpcode() == PcodeOp.INDIRECT && d.getInput(0).isConstant() && v.isRegister();
	}
	final Queue<DecompInterface> all = new ConcurrentLinkedQueue<>();

	static int removed(String c) { return c.split("Removing unreachable block", -1).length - 1; }

	Map<String, String> decompile(List<String> rows, Path d) throws Exception {
		int n = 10;
		BlockingQueue<DecompInterface> pool = new ArrayBlockingQueue<>(n);
		for (int i = 0; i < n; i++) {
			DecompInterface di = new DecompInterface();
			DecompileOptions o = new DecompileOptions(); o.grabFromProgram(currentProgram); di.setOptions(o);
			di.openProgram(currentProgram); pool.add(di);
		}
		ExecutorService ex = Executors.newFixedThreadPool(n);
		Map<String, Future<String>> fs = new LinkedHashMap<>();
		for (String l : rows) fs.put(l, ex.submit(() -> {
			String[] f = l.split("\t");
			Function fn = getFunctionAt(toAddr(Long.parseUnsignedLong(f[0], 16)));
			if (fn == null) return "@@ " + f[0] + " " + f[2] + " nofunc 0\n";
			DecompInterface di = pool.take();
			try {
				DecompileResults r = di.decompileFunction(fn, 60, monitor);
				boolean ok = r.decompileCompleted() && r.getDecompiledFunction() != null;
				return "@@ " + f[0] + " " + f[2] + " " + (ok ? "ok" : "fail") + " " + fn.getBody().getNumAddresses() + "\n"
					+ (ok ? r.getDecompiledFunction().getC() : "/* " + r.getErrorMessage() + " */") + "\n";
			} finally { pool.add(di); }
		}));
		Map<String, String> out = new LinkedHashMap<>();
		for (var e : fs.entrySet()) out.put(e.getKey(), e.getValue().get());
		ex.shutdown();
		for (DecompInterface di : pool) di.dispose();
		return out;
	}
}
