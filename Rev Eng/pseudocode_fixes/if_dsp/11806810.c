/* 0x11806840-0x11806870: SPLOOPD ii = 2, ILC = 9, so 9 + 2 = 11 passes of 8 bytes, then one more word.
   Registers: A3 = 0x118181C0, B7 = 0x11818220, B6 = 0x11818280, A6 = 0x118182E0 (24 words apart).
   Wrong above: only the first pass is shown, and the four last stores have the address of pass 2
   (they go to word 22, for example 0x11818218). */
for (i = 0; i < 23; i++) {
    ((float *)0x118181C0)[i] = 0;
    ((float *)0x11818220)[i] = 0;
    ((float *)0x11818280)[i] = 0;
    ((float *)0x118182E0)[i] = 0;
}                                       /* word 23 of each area is not cleared */

/* 0x11806880-0x1180688C: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes. A3 = 0x11818340. */
for (i = 0; i < 8; i++)
    ((float *)0x11818340)[i] = 0;

/* 0x118068A2-0x118068B0: SPLOOPD ii = 1, ILC = 4, so 8 passes of 16 bytes. B6 = 0x11818360, A3 = B6 + 8. */
for (i = 0; i < 32; i++)
    ((float *)0x11818360)[i] = 0;       /* up to 0x118183DF */

*(uint32_t *)0x1182D77C = 0;
*(uint32_t *)0x1182D780 = 0;
*(int8_t *)0x1182D74A = 2;              /* mode: both filters */
