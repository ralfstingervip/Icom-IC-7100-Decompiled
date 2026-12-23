import ghidra.app.script.GhidraScript; import ghidra.app.emulator.EmulatorHelper; import java.util.*; import java.math.BigInteger;
public class RxEmu extends GhidraScript {
  EmulatorHelper e; long[] call(long f, long... r) throws Exception {
    e.writeRegister("SP",0x1F000L); e.writeMemoryValue(toAddr(0x1F000L),4,0x100L);
    for (int i=0;i<r.length;i++) e.writeRegister("R"+(i+1), r[i]&0xffffffffL);
    e.writeRegister(e.getPCRegister(),f); int n=0;
    while (e.getExecutionAddress().getOffset()!=0x100L) { if (!e.step(monitor)||++n>200000) throw new Exception(Long.toHexString(f)+" at "+e.getExecutionAddress()+" "+e.getLastError()); }
    return new long[]{e.readRegister("R1").longValue()&0xffffffffL, e.readRegister("R2").longValue()&0xffffffffL}; }
  long D(double a,double b,long f) throws Exception { long x=Double.doubleToRawLongBits(a),y=Double.doubleToRawLongBits(b); long[] q=call(f,x,x>>>32,y,y>>>32); return q[1]<<32|q[0]; }
  public void run() throws Exception { e=new EmulatorHelper(currentProgram); Random g=new Random(5); String[] nm={"div","add","sub","mul","sqrt","int2d"}; int[] ok=new int[6], bad=new int[6]; String[] ex=new String[6];
    for (int i=0;i<400;i++) { double a=(g.nextDouble()-.5)*Math.pow(10,g.nextInt(20)-10), b=(g.nextDouble()-.5)*Math.pow(10,g.nextInt(20)-10); int n=g.nextInt();
      if (i%5==0) b=-a*(1+g.nextInt(5)*Math.ulp(1.0)); if (i%7==0) a=g.nextInt(1000)-500; long nn=n;
      double[] w={a/b,a+b,a-b,a*b,Math.sqrt(Math.abs(a)),n}; long[] h={D(a,b,0xFFF7B729L),D(a,b,0xFFF7B83BL),D(a,b,0xFFF7B834L),D(a,b,0xFFF7BD59L),D(Math.abs(a),0,0xFFF7C385L),0}; long[] q=call(0xFFF7BC64L,nn); h[5]=q[1]<<32|q[0];
      for (int k=0;k<6;k++) if (Double.doubleToRawLongBits(w[k])==h[k]) ok[k]++; else { bad[k]++; if (ex[k]==null) ex[k]=a+" "+b+" want "+w[k]+" got "+Double.longBitsToDouble(h[k]); } }
    for (int k=0;k<6;k++) println("EMU "+nm[k]+" ok "+ok[k]+" bad "+bad[k]+" "+ex[k]);
    e.dispose(); } }
