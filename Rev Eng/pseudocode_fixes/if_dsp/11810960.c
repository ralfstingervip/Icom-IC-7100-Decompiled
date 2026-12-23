/* 0x11810960-0x11810A2C: SPLOOPW ii = 11, body 22 cycles, B0 = "go on". The flag of pass i is ready at cycle 18,
   just in time for the stage boundary at cycle 22. By then the next pass has only done its first stage (it
   prepares the constant and starts a multiplication whose result is not used), and SPLOOPW ends without an
   epilogue. So it is a do-while loop.
   Registers: A3 = m, B5 = passes left (32), B8 = count (starts at -1), B1 = "m was still >= 1", B2 = negative,
   A5:A4 = 0.5, B7:B6 = 1.0.
   Wrong above: the loop is missing, and the return value is not always 0. */
if (p == NULL)
    return 0;
float m = *p;
bool negative = (double)m < 0.0;
if (negative)
    m = -m;
int left = 32, count = -1;
bool big;
do {
    big = !((double)m < 1.0);           /* also true for NaN */
    left--;
    if (big)
        m = (float)((double)m * 0.5);
    count++;
} while (big && left != 0);
if (big) {                              /* 32 passes without m < 1: |*p| >= 2^31 or NaN */
    *p = 0.0f;
    return 0;
}
*p = negative ? -m : m;                 /* at most 31 halvings */
return (int16_t)count;                  /* number of halvings */
