/* 0x11800EEE is not an entry: cw_modulator (sub_11800DC8) jumps to 0x11800EF4. 0x11800EEE-0x11800EF0 load the
   step into B17 (IDA prints B1: high register set) and are never reached; 0x11800E7C does the same load.

   0x11800EF4-0x11800F62: key down. SPLOOPD ii = 5, ILC = 3, so 3 + 1 = 4 passes; body 15 cycles, so three
   passes overlap.
   Registers: B9 = env, B17 = step, B16 = limit, B18 = -0.9999999, B8 = phase, B6 = gain, B5 = out.
   Wrong above: only one of 4 samples is shown and the env / carrier values are mixed up. The envelope is
   negative: 0 = off, -0.9999999 = full. */
const float FULL = -0.9999999f;             /* 0xBF7FFFFE */
float limit = step + FULL;
for (i = 0; i < 4; i++) {
    if (env < limit)
        env = FULL;
    else
        env -= step;
    out[i] = (env * carrier[phase]) * gain;     /* gain = 1.4 * drive, carrier = 1, 0, -1, 0 */
    phase = (phase + 1) & 3;
}

/* 0x11800F64-0x11800F98: common end of both key states. C above is right here with env and phase from
   after the 4th pass: */
*(float *)0x1182D984 = env;
*(uint32_t *)0x1182D988 = phase;
*(uint8_t *)0x11816079 = (*(uint8_t *)0x11816079 & 0x7F) | ((env < 0.0f) << 7);
