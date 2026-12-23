import ghidra.app.script.GhidraScript; import ghidra.app.emulator.EmulatorHelper; import java.util.*;
public class RxStr extends GhidraScript { EmulatorHelper e; int ok,bad; String ex="";
  long[] run1(long pc,long r1,long r2,long r3) throws Exception { e.writeRegister("R1",r1); e.writeRegister("R2",r2); e.writeRegister("R3",r3); e.writeRegister("CF",0); e.writeRegister("ZF",0); e.writeRegister(e.getPCRegister(),pc); int n=0; do { if(!e.step(monitor)) throw new Exception(e.getLastError()); } while(e.getExecutionAddress().getOffset()==pc && ++n<100);
    return new long[]{e.readRegister("R1").longValue(),e.readRegister("R3").longValue(),e.readRegister("CF").longValue()&1,e.readRegister("ZF").longValue()&1}; }
  void chk(String t,long[] g,long... w){ if(Arrays.equals(g,w)) ok++; else { bad++; if(ex.length()<300) ex+=t+Arrays.toString(g)+" want "+Arrays.toString(w)+"; "; } }
  public void run() throws Exception { e=new EmulatorHelper(currentProgram); Random g=new Random(3); long[] p=new long[2]; int k=0;
    for (long a=0xFFF04000L;a<0xFFF7C000L&&k<2;a++) { var i=getInstructionAt(toAddr(a)); if(i==null) continue; String m=i.getMnemonicString(); if(p[0]==0&&m.startsWith("SCMPU")){p[0]=a;k++;} if(p[1]==0&&m.startsWith("SUNTIL")){p[1]=a;k++;} }
    for (int t=0;t<300;t++) { int n=1+g.nextInt(8); byte[] a=new byte[9],b=new byte[9]; for(int i=0;i<n-1;i++){a[i]=(byte)(1+g.nextInt(3)*90);b[i]=g.nextInt(6)==0?(byte)(1+g.nextInt(3)*90):a[i];} e.writeMemory(toAddr(0x18000L),a); e.writeMemory(toAddr(0x18100L),b); int R3=1+g.nextInt(9), i=0,x=0,y=0,c=R3; do {x=a[i]&255;y=b[i]&255;i++;c--;} while(c>0&&x==y&&x!=0);
      chk("scmpu",run1(p[0],0x18000L,0x18100L,R3),0x18000L+i,c,x>=y?1:0,x==y?1:0);
      int key=a[g.nextInt(9)]&255; i=0;c=R3; do {x=a[i]&255;i++;c--;} while(c>0&&x!=key); chk("suntil",run1(p[1],0x18000L,key,R3),0x18000L+i,c,x>=key?1:0,x==key?1:0); }
    println("EMU strings ok "+ok+" bad "+bad+" "+ex); e.dispose(); } }
