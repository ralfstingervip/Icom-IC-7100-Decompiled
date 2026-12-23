/* 0x11802492-0x118024A4: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes: clears the level history
   (only when byte_1182D8A0 asks for the initialisation). Wrong above: one pass is shown. */
for (i = 0; i < 8; i++)
    level[i] = 0.0f;                    /* float level[8] at 0x11818C70 */
byte_1182D8A0 = 0;

/* 0x118024A8-0x118024E0: C above is right here (one ring entry, magnitude of the integer part of x). */
level[idx] = (float)abs((int)x);        /* idx = dword_1182D89C; saturating */
idx = (idx + 1) % 8;

/* 0x118024E4-0x11802514: SPLOOPD ii = 2, ILC = 6, so 8 passes: peak of the 8 levels with a floor. The start
   value is set in the first pass only (SPMASK). Registers: A4 = pointer, A5 = peak, A3 = level.
   Wrong above: only level[0] is compared. */
float peak = 0.0125f;
for (i = 0; i < 8; i++)
    if (peak < level[i])
        peak = level[i];

/* 0x11802516-0x1180258C: C above is right here: */
float v = x * (0.0125f / peak) * 32.0f;
float y = (filter_process(mark, v) + filter_process(space, v)) * 0.0085f;   /* 0x11818C20, 0x11818C48 */
if ((*(uint32_t *)0x11816028 & 0x80) == 0)
    y = x * 0.275f;                     /* filters off; they were still run */
return y;
