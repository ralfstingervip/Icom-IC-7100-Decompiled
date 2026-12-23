// Pre-analysis: memory blocks, symbols and function entries taken from the IDA database.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.data.*;
import ghidra.program.model.lang.Register;
import ghidra.program.model.listing.*;
import ghidra.program.model.mem.MemoryBlock;
import ghidra.program.model.symbol.SourceType;
import java.math.BigInteger;
import java.nio.file.*;

public class IdaImport extends GhidraScript {
	Address at(String h) { return toAddr(Long.parseUnsignedLong(h, 16)); }

	// RX double-precision library: results and arguments are 64 bits wide, in R2:R1 and R4:R3. d = double, i = int, u = uint, l = longlong.
	static final String[] RX64 = { "d:dd FFF7B729 FFF7B834 FFF7B83B FFF7BD59 FFF7C1D4", "i:dd FFF7BAA9 FFF7BB04 FFF7BB78 FFF7BBF0 FFF7C861",
		"d:d FFF7AC43 FFF7ADB7 FFF7AE42 FFF7AF85 FFF7AFB4 FFF7B349 FFF7B389 FFF7B493 FFF7B4D3 FFF7BF4A FFF7C0B4 FFF7C236 FFF7C385 FFF7C462 FFF7C53E FFF7C549",
		"d:i FFF7BC64", "d:u FFF7BCA1", "u:d FFF7BCD1", "i:d FFF7BCD4", "d:di FFF7C8D9 FFF7CB82", "d: FFF7C451", "d:l FFF7CAE4 FFF7CAF8", "l:ll FFF7CB76" };

	Parameter par(String n, char t, int reg, boolean ret) throws Exception {
		DataType dt = switch (t) { case 'd' -> DoubleDataType.dataType; case 'l' -> LongLongDataType.dataType; case 'u' -> UnsignedIntegerDataType.dataType; default -> IntegerDataType.dataType; };
		Register lo = currentProgram.getRegister("R" + reg);
		VariableStorage st = dt.getLength() == 8 ? new VariableStorage(currentProgram, currentProgram.getRegister("R" + (reg + 1)), lo) : new VariableStorage(currentProgram, lo);
		return ret ? new ReturnParameterImpl(dt, st, currentProgram) : new ParameterImpl(n, dt, st, currentProgram);
	}

	void rx64() throws Exception {
		for (String l : RX64) {
			String[] f = l.split(" ");
			for (int k = 1; k < f.length; k++) {
				Parameter[] ps = new Parameter[f[0].length() - 2];
				for (int i = 0, reg = 1; i < ps.length; i++) { char t = f[0].charAt(i + 2); ps[i] = par("a" + (i + 1), t, reg, false); reg += t == 'd' || t == 'l' ? 2 : 1; }
				getFunctionAt(at(f[k])).updateFunction(null, par(null, f[0].charAt(0), 1, true), Function.FunctionUpdateType.CUSTOM_STORAGE, true, SourceType.USER_DEFINED, ps);
			}
		}
	}

	@Override
	protected void run() throws Exception {
		Path d = Path.of(getScriptArgs()[0]);
		// IDA already supplies every entry point; guessing pointer tables in erased 0xFF flash takes forever.
		setAnalysisOption(currentProgram, "Create Address Tables", "false");
		if (currentProgram.getLanguageID().toString().equals("RX:BE:32:SW4"))  // its check expects the module's own byte swapping
			setAnalysisOption(currentProgram, "RX Big-Endian Fetch Check", "false");
		boolean c6 = currentProgram.getLanguageID().toString().startsWith("C6000");
		// The C6000 image holds initialised .bss, so it must stay writable or its zeros get constant-folded.
		for (MemoryBlock b : getMemoryBlocks()) {
			if (!b.contains(currentProgram.getImageBase()) && !b.getName().equals("ram")) currentProgram.getMemory().removeBlock(b, monitor);  // module default blocks clash with ours
			else { b.setExecute(true); b.setWrite(c6); }
		}
		for (String l : Files.readAllLines(d.resolve("blocks.tsv"))) {
			String[] f = l.split("\t");
			MemoryBlock b = currentProgram.getMemory().createUninitializedBlock(f[0], at(f[1]), Long.parseLong(f[2], 16), false);
			b.setRead(true); b.setWrite(true);
			b.setVolatile(f[0].matches(".*(IO|REG|PERIPH|PPB|FLASH).*"));  // hardware: every access counts
		}
		for (String l : Files.readAllLines(d.resolve("names.tsv"))) {
			String[] f = l.split("\t");
			try { createLabel(at(f[0]), f[1], true, SourceType.IMPORTED); } catch (Exception e) { println("label " + l + ": " + e.getMessage()); }
		}
		Register dp = c6 ? currentProgram.getRegister("B14") : null;
		if (dp != null) for (MemoryBlock b : getMemoryBlocks()) if (b.isInitialized())
			currentProgram.getProgramContext().setValue(dp, b.getStart(), b.getEnd(), BigInteger.valueOf(0x1182D508L));
		for (String l : Files.readAllLines(d.resolve("funcs.tsv"))) {
			String[] f = l.split("\t");
			Address a = at(f[0]);
			createLabel(a, f[2], true, SourceType.IMPORTED);
			currentProgram.getSymbolTable().addExternalEntryPoint(a);
			if (!c6) { disassemble(a); createFunction(a, f[2]); }  // C6000 must decode packets during analysis first
		}
		if (currentProgram.getLanguageID().toString().equals("RX:BE:32:SW4") && getFunctionAt(at("FFF7B729")) != null) rx64();
	}
}
