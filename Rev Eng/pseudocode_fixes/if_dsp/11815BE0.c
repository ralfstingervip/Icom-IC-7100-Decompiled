/* 0x11815BE0-0x11815C68: no loop, C above has the right data flow, but the integer operations on float bits are hard
   to read, and the dropped block 0x11815C00 is the estimate (RSQRSP). (int)y - 0x800000 lowers the exponent
   by one: y / 2. 0x3FC00000 = 1.5. The argument is only A4; param_1 above is not an argument. */
if (signbit(x))
    *(uint32_t *)0x1181CCA4 = 1;                /* error flag; also for -0.0. The calculation goes on */
float a = fabsf(x);
if (((*(uint32_t *)&a) >> 23) == 0)             /* 0 or denormal */
    return 0.0f;
float y = rsqrsp(a);                            /* hardware estimate of 1 / sqrt(a), about 8 bits */
y = y * (1.5f - (a * y) * (y * 0.5f));          /* two Newton steps */
y = y * (1.5f - (a * y) * (y * 0.5f));
return y * a;                                   /* sqrt(|x|); infinity gives NaN (0 * inf) */
