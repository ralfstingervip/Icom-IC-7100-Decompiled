/* void filter_resize(filter *f, int n)
   0x11810BB0-0x11810BE4: SPLOOPD ii = 13, ILC = 2*n - 1, so 2*n passes, two floats per pass.
   Registers: B7 = f, B6 = 0, 2, 4, .. (index), B4 = f->coef, loaded again before each store.
   Wrong above: only the first pass is shown. Afterwards n is read again from f. */
f->n    = n;
f->gain = 0.0f;                     /* +4: a resized filter is silent until a gain is loaded */
for (i = 0; i < 4 * n; i++)
    f->coef[i] = 0.0f;              /* 16 bytes per section */

/* 0x11810BEC-0x11810C34: C above is right here: normal pipelined loop, the first store is before
   the loop and the loads for the next test are in the delay slots of the branch. */
for (i = 0; i < 2 * f->n; i++)
    f->state[i] = 0.0f;             /* 8 bytes per section */
*(int32_t *)((char *)f + 0x20) = 0; /* coefficient format */
