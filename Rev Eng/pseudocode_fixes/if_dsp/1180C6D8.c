/* 0x1180C6D8-0x1180C754: C above is right here (static filter object 0x11816E78). */

/* 0x1180C76C-0x1180C778: SPLOOPD ii = 1, ILC = 8, so 8 + 4 = 12 passes of 8 bytes. A3 = 0x11816EA0, A5:A4 = 0.
   Wrong above: only the first pass is shown. */
float *delay = (float *)0x11816EA0;             /* 24 samples, ends at 0x11816EFF */
for (i = 0; i < 24; i++)
    delay[i] = 0.0f;

/* 0x1180C780-0x1180C85A: C above is right here. if_gain (0x1182D6C8) = level byte * 7.058824 (1800 / 255). */

/* 0x1180C860-0x1180C948: gain and delay line, 4 samples. BDEC loop with a kernel of 17 cycles, 3 passes (A0 = 2, 1, 0); the
   fourth sample is the straight copy 0x1180C900-0x1180C948. Interrupts are off (DINT 0x1180C898, RINT 0x1180C940).
   Registers: B18 = in, B9 = out, B17 = 0x11816F00, B5 = delay line, B7 = index, B6 = gain, B8 = step,
   B16 = 0.9447619 (0x3F71DBEA). B19 carries three values in turn, always read in the cycle in which
   the older result arrives:
     in[i] (loaded in the pass before)      -> 0x1180C8C4 MPYSP -> stored at 0x1180C8D0 (level buffer)
     delay[index] (0x1180C8B8)              -> 0x1180C8CC MPYSP -> 0x1180C8E0 MPYSP -> stored at 0x1180C8F4 (out)
     in[i] (loaded again at 0x1180C8D4)     -> stored at 0x1180C8EC (delay line)
   Wrong above: gain squared, the delayed sample goes to the level buffer, the new sample to the output. */
float target = flt_1182D6DC, gain = flt_1182D6E0;
float step   = (float)((double)(target - gain) * 0.25);
float *level = (float *)0x11816F00;
int   index  = dword_1182D6D8;
for (i = 0; i < 4; i++) {
    level[i] = gain * in[i];                            /* not delayed, for the detector */
    out[i]   = 0.9447619f * (delay[index] * gain);      /* sample from 24 samples ago */
    delay[index] = in[i];
    gain += step;
    if (++index >= 24)
        index = 0;
}
flt_1182D6E0   = gain;                                  /* = target, apart from rounding */
dword_1182D6D8 = index;

/* 0x1180C950-0x1180C960: C above is right here */
flt_1182D6DC = if_gain * digital_agc_loop(level);       /* 0x1180C230, gain for the end of the next block */
return;

/* 0x1180C964-0x1180CAA4: C above is right here (flag 5): 4 x filter_process(0x11816E78, |in[i]|), out[i] = 0, and
   every 9th call the S-meter value from log10f of the last filter result. dword_1182D6E8 is an integer counter. */
