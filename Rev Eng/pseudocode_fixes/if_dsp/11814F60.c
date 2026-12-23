/* 0x11814F60-0x11814F7C: float log2f(float x)
   The removed block 0x11814F64 is the branch to 0x11814FB4 (in sub_11814FA0) with its delay slots. They
   are executed: x to double, RCPDP estimate of 1/x cut to 3 mantissa bits, and the scale
   B1:B0 = 0x3FF71547652B82FE = 1.4426950408889634 (1/ln 2). C above is right here, also for the kernel,
   which Ghidra has inlined. For the clean kernel and its special cases see 11814FA0.c: */
return logf_kernel(x, 1.4426950408889634);
/* x = 0 or negative: -3.4028235e38 and errno = 2 or 1; denormal x: -126.0 */
