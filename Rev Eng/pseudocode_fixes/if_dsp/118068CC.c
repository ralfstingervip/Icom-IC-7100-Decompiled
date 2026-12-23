/* A5:A4 and B5:B4 are 0 in all loops. Mode bits: *flags & 1 = noise reduction, & 2 = auto notch.
   SPLOOPW loops: B0 is cleared when the count is reached, the stores of the passes that started
   too early are conditional on B0 and do nothing. */

/* 0x118068F8-0x11806938 (NR only) and 0x11806B48-0x11806B88 (notch only): SPLOOPW ii = 1, 16 passes
   with a store. Registers: A7 = 0x11818040, B6 = 0x118180C0, A6 = 2, 4, .. 32 (counter).
   Wrong above: only the first pass is shown. Blocks 0x1180692A and 0x11806B72 are "if (count reached)
   B0 = 0", the end of the loop. */
for (i = 0; i < 32; i++) {
    ((float *)0x11818040)[i] = 0.0f;            /* weights */
    ((float *)0x118180C0)[i] = 0.0f;            /* history */
}

/* 0x11806940-0x11806974 (NR only) and 0x11806B8C-0x11806BC4 (notch only): SPLOOPW ii = 2, 8 passes of
   16 bytes. Registers: A7 = even, B4 = odd doublewords, A6 = 4, 8, .. 32.
   Blocks 0x1180696A and 0x11806BB6: end of the loop, as above. */
for (i = 0; i < 32; i++)
    ((float *)0x11818140)[i] = 0.0f;            /* delay line, up to 0x118181BF */

/* 0x11806C00-0x11806C28 (both filters): SPLOOPD ii = 2, ILC = 9, so 9 + 2 = 11 passes of 8 bytes, then
   one more word. Registers: A6 = 0x118181C0, B6 = 0x11818220, B7 = 0x11818280, A3 = 0x118182E0.
   Wrong above: only the first pass is shown and the last word has the address of pass 2. */
for (i = 0; i < 23; i++) {
    ((float *)0x118181C0)[i] = 0.0f;
    ((float *)0x11818220)[i] = 0.0f;
    ((float *)0x11818280)[i] = 0.0f;
    ((float *)0x118182E0)[i] = 0.0f;
}                                               /* word 23 of each area is not cleared */

/* 0x11806C2A-0x11806C40: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes */
for (i = 0; i < 8; i++)
    ((float *)0x11818340)[i] = 0.0f;

/* 0x11806C44-0x11806C78: SPLOOPW ii = 2, 8 passes of 16 bytes, same code as 0x11806940.
   Block 0x11806C6E: end of the loop. */
for (i = 0; i < 32; i++)
    ((float *)0x11818360)[i] = 0.0f;            /* up to 0x118183DF */

/* 0x118069DA-0x11806A64 (NR only) and 0x11806CA4-0x11806D30 (both): NR level. C above is right here:
   the load of the jump address is executed only for level <= 8, the subtraction of 14 and the compare
   only for level >= 12, so they never meet. Clean form: */
int level = *(uint32_t *)0x11816044 & 15;
static const float mix_tab[9] = { 1.0f, 0.75f, 0.625f, 0.5f, 0.375f, 0.25f, 0.1875f, 0.125f, 0.0625f };
mix  = (level <= 8) ? mix_tab[level] : 0.0f;    /* 0x1182D764 */
step = 0.16f;                                   /* 0x1182D768, set before */
if (level >= 14)      step = 0.35f;
else if (level >= 12) step = 0.25f;
