/* 0x1180BEE4-0x1180C010: C above is right here: two pairs of equal loops, chosen by a memory overlap test.
   Dropped blocks 0x1180BF38 and 0x1180BFD4 are only the delay slots of the loop branches (they leave to
   0x1180C014 after the last pass). Simple form of all four loops: */
filter = ((dword_11816010 >> 8 & 0xFF) == 0x0D) ? (void *)0x11817B30    /* 27-tap FIR */
                                               : (void *)0x11817B08;   /* 4 biquads */
float *tmp = (float *)0x11817C18;
for (i = 0; i < 8; i++)
    tmp[i] = filter_process(filter, in[i]);          /* sub_1180082C */

/* 0x1180C014-0x1180C02C: decimation by 2. BDEC with A0 = 3 runs 4 passes, the store is in the delay
   slot of the branch. Interrupts are off. Registers: B5 = tmp, B4 = out.
   Wrong above: the loop is shown empty and only out[0] is stored. */
for (i = 0; i < 4; i++)
    out[i] = tmp[2 * i];
return;
