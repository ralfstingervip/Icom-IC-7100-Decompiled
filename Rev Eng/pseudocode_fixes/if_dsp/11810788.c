/* Tail of audio_frame_process (0x1180F498). frame = *(B15 + 0xD0); out[8] = floats at B15 + 0xB0;
   A10 = 2.1260088e9 (0x4EFD70A4), set by the first part. filter 0x11816308 = low-pass 5.4 kHz at 96 kHz.
   Four entries, one per source; the first part selects:
     transmit (flag 23 of command 0x00)      -> 0x11810848
     else flag 11 of command 0x00            -> 0x118107EC
     else mode (command 0x22 byte 1) 11..13  -> 0x118107A0
     else out[] = 0                          -> 0x1181086C */

/* 0x118107A0-0x118107E8: C above is right here: 4 samples, each twice through the filter. The load at
   0x118107E4 (frame) and B4 = 0x160 are for 0x11810874; the branch there is taken when the loop ends. */
float *in = (float *)(frame + 0x2DC);
for (i = 0; i < 4; i++) {
    out[2 * i]     = filter_process((void *)0x11816308, in[i]);
    out[2 * i + 1] = filter_process((void *)0x11816308, in[i]);
}

/* 0x118107EC-0x11810844: block that Ghidra dropped: one sample, 8 times through the filter.
   Old values: A3 at 0x118107F4 is the filter address 0x11816308 (the load at 0x118107E4 is not in this path, the
   one at 0x118107F8 arrives later). 0x1181083C reloads frame[0x2EC] for the next pass and 0x11810840 loads
   frame for 0x11810874; neither has anything to do with A3 at 0x11810854. */
for (i = 0; i < 8; i++)
    out[i] = filter_process((void *)0x11816308, *(float *)(frame + 0x2EC));

/* 0x11810848-0x1181086A: SPLOOPD ii = 2, ILC = 2, so 4 passes of 8 bytes: result of tx_chain.
   A3 is the stack address B15 + 0x90 here. Dropped above. */
for (i = 0; i < 8; i++)
    out[i] = tx_if[i];                  /* floats at B15 + 0x90 */

/* 0x1181086C-0x11810904: common end. SPLOOPD ii = 3, ILC = 6, so 8 passes; body 21 cycles. Constants and
   pointers are set in the first pass only (SPMASK). Registers: A8/B7 = out[] read/write, B9 = output,
   B5/A4 = +0.999, A3/B4 = -0.999, B8/A16 = limited value, A9 = scale.
   Wrong above: only the first value is shown and the limited value is mixed up with registers. */
int32_t *dac = (int32_t *)(frame + 0x160);
for (i = 0; i < 8; i++) {
    float v = out[i];
    if (v > 0.999f)
        v = 0.999f;
    if (v < -0.999f)
        v = -0.999f;
    out[i] = v;
    dac[i] = (int32_t)(v * 2.1260088e9f);   /* truncation */
}
return;                                 /* 0x11810908: restores registers for the whole function */
