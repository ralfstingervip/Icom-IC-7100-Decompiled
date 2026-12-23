/* 0x11800DC8-0x11800EE8: void cw_modulator(?, ?, float *out)      4 samples at 48 kHz, A6 = out
   0x11800DC8-0x11800E84: C above is right apart from names. Listed read at 0x11800E7C (LDW *B6): it uses the
   address in B6, because the load of B6 at 0x11800E78 is executed only for key up. */
if (out == NULL)
    return;
const float carrier[4] = { 1.0f, 0.0f, -1.0f, 0.0f };       /* copy of 0x11822D38 */
if (*(int8_t *)0x1182D981) {                /* restart */
    *(int8_t *)0x1182D981 = 0;
    *(float *)0x1182D984 = 0.0f;
}
float env      = *(float *)0x1182D984;      /* 0 = off .. -0.9999999 = full */
uint32_t phase = *(uint32_t *)0x1182D988;
float gain     = 1.4f * *(float *)0x1182D8AC;               /* drive level */
int key        = (*(uint32_t *)0x11816000 >> 16) & 1;
int sel        = (*(uint32_t *)0x11816010 >> 4) & 3;        /* CW rise time 2, 4, 6, 8 ms */

if (key) {
    static const float down_step[4] = { 0.001822916f, 0.0009114582f, 0.0006076389f, 0.0004557291f };
                                            /* 0x11822E98: 11.4, 22.9, 34.3, 45.7 ms for the full range */
    float step = down_step[sel];
    /* loop at 0x11800EF4: see 11800EEE.c. Repeated here: */
    for (i = 0; i < 4; i++) {
        env = (env < step - 0.9999999f) ? -0.9999999f : env - step;
        out[i] = (env * carrier[phase]) * gain;
        phase = (phase + 1) & 3;
    }
} else {
    static const float up_step[4] = { 1.0f/96, 1.0f/192, 1.0f/288, 1.0f/384 };
                                            /* 0x11822E88: 2, 4, 6, 8 ms for the full range */
    float step = up_step[sel];
    /* 0x11800E88-0x11800EEC: SPLOOPD ii = 6, ILC = 3, so 3 + 1 = 4 passes; body 15 cycles.
       Registers: B4 = env, but for four cycles also the carrier address: the load at 0x11800EA4 uses that address,
       the ADDSP result (env) arrives in B4 later. B6 = step, B9/A3 = phase, B8 = gain, A5 = out.
       0x11800EE2 and 0x11800EEC use the high registers: B20 = A3 (phase), B7 = B16 (env < 0).
       Wrong above: only one of 4 samples is shown and the envelope is replaced by an address. */
    for (i = 0; i < 4; i++) {
        env += step;
        if (env > 0.0f)
            env = 0.0f;
        out[i] = (carrier[phase] * env) * gain;
        phase = (phase + 1) & 3;
    }
}

/* 0x11800F64: common end */
*(float *)0x1182D984 = env;
*(uint32_t *)0x1182D988 = phase;
*(uint8_t *)0x11816079 = (*(uint8_t *)0x11816079 & 0x7F) | ((env < 0.0f) << 7);
