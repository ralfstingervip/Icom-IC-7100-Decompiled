/* Names. frame = A4 = *(B15 + 0xD0). Stack arrays of 8 floats: mix[] B15 + 8, rx[] B15 + 0x28, sum[] B15 + 0x50,
   hold[] B15 + 0x70, tx_if[] B15 + 0x90, out[] B15 + 0xB0; quiet = byte B15 + 0x48.
   cmd00 = word 0x11816000, cmd22 = word 0x11816010, cmd40 = word 0x11816040. B11 = 0 in the whole function.
   filter_process(object, x) = 0x1180082C. The ordinary loops contain calls; one pass ends before the next. */

/* 0x1180F6F6-0x1180F70C: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes. Wrong above: one pass is shown. */
for (i = 0; i < 8; i++)
    mix[i] = 0.0f;                          /* at the first call only */

/* 0x1180F7C8-0x1180F918: C above is right here, apart from invented 64-bit variables. In plain form: */
for (i = 0; i < 8; i++) {                   /* gain = 1182D6A0, wait = 1182D6A4 */
    if (cmd00 & 0x400) {                    /* audio open */
        if (wait < 60) { wait++; gain = 0.0f; }
        else           { wait = 60; gain = gain * 0.979382181319673 + 0.020617818214665684; }
    } else {
        gain = gain * 0.825404185268018;
        if (gain < 1e-4) { gain = 0.0f; wait = 0; }
    }
    float a = 0.45f * ((*(float *)(frame + 0x300 + 4 * i) + filter_process(0x11816330, rx_out)) * gain);
    rx[i] = a;                              /* rx_out = result of rx_chain, the same for all 8 */
    *(float *)(frame + 0x294 + 4 * i) = a;
    *(float *)(frame + 0x300 + 4 * i) = 0.0f;
}
quiet = 1;

/* 0x1180F924-0x1180FB8C: 8 kHz tones and voice, no loop. C above has the right effect, but joins unrelated registers
   to 64-bit values. tick = 1182D660 (0, 1, 2); v = voice player *(0x1182DA9C); pred = 11818A58, index = 11818A5C. */
if (tick < 2) {
    float tone = sidetone_and_beep((float *)0x11816400 + tick) * 0.25f;
    int sample = 0;
    if (v->remaining == 0) {                                /* uint16 +4 */
        pred = 0;
        index = 0;
    } else if (v->pos < 0) {                                /* int32 +0x28 */
        v->pos++;
    } else {
        uint32_t block = v->start + (v->pos & ~7);          /* +0 */
        if (block != v->addr_a && block == v->addr_b) {     /* +8, +0x14 */
            v->cache_a = v->cache_b;                        /* 8 bytes: +0x18 = +0x20 */
            v->addr_a = v->addr_b;
        }
        uint32_t code = 0;
        if (block == v->addr_a) {
            code = v->cache_a[v->pos & 7];
            if (v->remaining > 14)
                v->request = v->addr_a + 8;                 /* +0x10 */
        } else {
            v->request = block;
        }
        if (v->remaining & 1) {                             /* odd: high nibble, byte finished */
            code >>= 4;
            v->pos++;
        }
        code &= 15;
        v->remaining--;
        int step = ((uint16_t *)0x11821618)[index];
        int diff = (uint32_t)(step * (2 * (code & 7) + 1) + 1) >> 3;
        pred = (code & 8) ? pred - diff : pred + diff;
        if (pred < -32768) pred = -32768;
        if (pred >  32767) pred =  32767;
        index += ((int8_t *)0x11822EC8)[code];
        if (index < 0)  index = 0;
        if (index > 88) index = 88;
        sample = (int16_t)pred;
    }
    uint8_t *status = (uint8_t *)0x11816079;                /* bit 0 = voice active */
    *status = (*status & ~1) | (((int8_t)v->byte_2C | v->remaining) != 0);
    ((float *)0x118163F8)[tick] =
        tone + *(float *)0x1181627C * ((float)sample * 3.0517578e-05f * 0.053282f);
}

/* 0x1180FB90-0x11810120: loop over the 8 samples of the frame; everything down to the end of the block exchange is
   inside it. play_raw = 1182D664, play = 1182D668, play_volume = 1182D64C. */
for (i = 0; i < 8; i++) {
    /* C above is right in this part */
    float *to_speaker = (float *)(frame + 0x2B8) + i;
    float *to_tx = (float *)(frame + 0x2D8);                /* one value: the last pass remains */
    if (cmd40 & 0x800000) {
        *to_tx = filter_process(0x11816380, play_raw) * play_volume * 0.494482f;
        *to_speaker = 0.0f;
    } else {
        float p = filter_process(0x11816380, play);
        *to_tx = 0.0f;
        p *= play_volume;
        *to_speaker = p * 0.653488f;
        if (p != 0.0f)
            quiet = 0;
    }
    float rec = filter_process(0x118163A8,
          (float)((cmd40 >> 21) & 1) * *(float *)(frame + 0x294 + 4 * i) * 3.24894f     /* receive audio */
        + (float)((cmd40 >> 22) & 1) * *(float *)(frame + 0x2B4) * 12.62f);             /* transmit audio */

    /* 0x1180FCB8-0x1180FCE0: C above is right here: the A4 stored at 0x1180FCD4 is the result of the call; the load
       at 0x1180FCCC ends during the call and is its argument. */
    div12 = (div12 + 1) % 12;                               /* 1182D650; 96 kHz -> 8 kHz */
    if (div12 != 0)
        continue;

    float s = (float)((int16_t *)(frame + 0x80))[n80] * 3.0517578e-05f;     /* n80 = 1182D654 */
    play_raw = s;

    /* 0x1180FD20-0x1180FDC0: SPLOOPD ii = 4, ILC = 15, so 16 passes of 32 bytes in each of the two arrays (8 stores
       per pass). Wrong above: one pass is shown, and the values in registers after it are not constants. */
    float *rec_level  = (float *)0x11816410;                /* 128 floats */
    float *play_level = (float *)0x11816610;                /* 128 floats */
    if (byte_1182D66C != 0) {
        byte_1182D66C = 0;
        for (k = 0; k < 128; k++) {
            play_level[k] = 0.0f;
            rec_level[k] = 0.0f;
        }
    }

    /* 0x1180FDC4-0x1180FE34: playback limiter. Peak search: SPLOOPD ii = 2, ILC = 126, so 128 passes.
       Wrong above: only play_level[0] is compared. The index advances by 2, so only the 64 even entries are used:
       the window is 64 samples (8 ms). */
    play_level[ip] = (s < 0.0f) ? -s : s;                   /* ip = 1182D670 */
    ip = (ip + 2) & 0x7F;
    float peak = 0.0f;
    for (k = 0; k < 128; k++)
        if (peak < play_level[k])
            peak = play_level[k];
    play = (peak > 0.14137f) ? s * float_div(0.14137f, peak) : s;

    /* 0x1180FE38-0x1180FF08: recording. Same peak search (ii = 2, ILC = 126, 128 passes), index step 1: the window is
       128 samples (16 ms). Wrong above: only rec_level[0] is compared. */
    if (cmd40 & 0x400000)
        rec += ((float *)0x11816400)[(int8_t)tone_slot] * 1.0869f;          /* tone_slot = 1182D674 */
    tone_slot = ~tone_slot & 1;
    rec_level[ir] = (rec < 0.0f) ? -rec : rec;              /* ir = 1182D678 */
    ir = (ir + 1) & 0x7F;
    peak = 0.0f;
    for (k = 0; k < 128; k++)
        if (peak < rec_level[k])
            peak = rec_level[k];
    if (peak > 1.0f)
        rec *= float_div(1.0f, peak);
    ((int16_t *)(frame + 0x1E0))[n80] = (int16_t)(int)(rec * 32767.0f);
    n80 = (n80 + 1) % 80;
    if (n80 != 0)
        continue;

    /* 0x1180FF72-0x11810014: exchange of the blocks, every 10 ms. SPLOOPD ii = 5, ILC = 39, so 40 passes of 2 + 2
       samples; body 16 cycles; the pointers B5, A3, A4, A6, A7 are set in the first pass only.
       Old values: two loads each go to the same register: the STH at 0x1180FFEA stores the word loaded at
       0x1180FFD4 (not 0x1180FFE4), the STH at 0x1180FFFA the one of 0x1180FFE4; the STH at 0x1181000E stores
       the word loaded at 0x1180FFF8 (not 0x11810000), the STH at 0x11810014 the one of 0x11810000.
       Wrong above: one pass is shown, with the values mixed up. */
    int16_t *i2c_rx = (int16_t *)0x1181C770;                /* DMA buffers of 0x140 bytes; 160 bytes are used */
    int16_t *i2c_tx = (int16_t *)0x1181C8B0;
    for (k = 0; k < 80; k++) {
        ((int16_t *)(frame + 0x80))[k] = i2c_rx[k];
        i2c_tx[k] = ((int16_t *)(frame + 0x1E0))[k];
        i2c_rx[k] = 0;                                      /* cleared after reading, as 32-bit words */
    }

    /* 0x11810018-0x118100F8: first byte by hand, then the DMA is armed again; no loop */
    I2C1[0x20 / 4] = i2c_tx[0] & 0xFF;                      /* ICDXR */
    EDMA[0x4364 / 4] = 0x1181C8B1;                          /* source = second byte */
    EDMA[0x4368 / 4] = (EDMA[0x4368 / 4] & 0xFFFF) | 0x01400000;    /* BCNT = 0x140 */
    EDMA[0x430C / 4] = 0x1181C770;                          /* destination */
    EDMA[0x4308 / 4] = (EDMA[0x4308 / 4] & 0xFFFF) | 0x01400000;
    GPIO[0x8C / 4] = (GPIO[0x8C / 4] & 0xFFBFFFFF) | (gp7_6 << 22);         /* gp7_6 = byte 1182D65C */
    gp7_6 = (gp7_6 + 1) & 1;
}

/* 0x11810124-0x1181019A: C above is right here: */
for (i = 0; i < 8; i++)
    sum[i] = rx[i] + *(float *)(frame + 0x2B8 + 4 * i) + filter_process(0x118163D0, *(float *)(frame + 0x280));

/* 0x118101A0-0x118101D8: SPLOOPD ii = 3, ILC = 2, so 4 passes; body 12 cycles. B8 and B6 both run over
   frame + 0x284. Old value: the ADDSP at 0x118101C8 reads the B4 loaded at 0x118101B0, the ADDSP at 0x118101CC the one
   of 0x118101C4 (the same address, so the same value). Wrong above: one pass is shown. */
for (i = 0; i < 4; i++) {
    float t = *(float *)(frame + 0x284 + 4 * i);
    sum[2 * i]     += t;
    sum[2 * i + 1] += t;
}

/* 0x118101E0-0x11810274: 8 kHz to 96 kHz by holding: 2 values (mix8 = 0x118163F8) for 3 frames of 8 samples, 12 each.
   The two fills at 0x11810224 and 0x11810264 are SPLOOPD ii = 1, ILC = 0: 4 passes of 8 bytes.
   Wrong above: one pass is shown for each. */
for (i = 0; i < 8; i++) {
    if (tick == 0)      hold[i] = mix8[0];
    else if (tick == 1) hold[i] = (i < 4) ? mix8[0] : mix8[1];
    else                hold[i] = mix8[1];
}
tick = (tick == 0 || tick == 1) ? tick + 1 : tick - 2;      /* 0, 1, 2, 0 */

/* 0x11810278-0x118102CC: C above is right here: */
for (i = 0; i < 8; i++)
    mix[i] = 0.707f * filter_process(0x11816358, hold[i]) + 0.25f * sum[i];

/* 0x118102D0-0x11810450: C above is right here. silent = A1. When nothing else sounds, the mute gain is updated
   once more per frame. */
bool silent = false;
if ((*(uint8_t *)0x1181607B & 2) == 0 && (*(uint8_t *)0x11816078 & 0x40) == 0 &&
    (*(uint8_t *)0x11816079 & 1) == 0 && quiet && (*(uint32_t *)0x11816048 & 0xFF) == 0) {
    mute_gain_step();                       /* same rules as at 0x1180F7E0, one step of gain and wait */
    silent = !(fabs((double)gain) > 1e-6);
}

/* 0x11810460-0x11810678: speaker output, 8 passes. fade = 1182D680, flushed = byte 1182D684,
   vol_code = 1182D694, vol = 1182D69C, vol_smooth = 1182D698.
   Clearing the filter state at 0x1181050C-0x11810538: SPLOOP ii = 1, ILC = n, so n passes of 8 bytes.
   Wrong above: one pass is shown, and the test for it is lost: it runs only if fade < 0.001 and
   flushed != 1 (B0 at 0x11810500), i.e. once per silent period. */
for (i = 0; i < 8; i++) {
    float y = filter_process(0x118162B8, mix[i]);
    float g;
    if (silent) {
        g = (float)(fade * 0.99);
        if (g < 0.001) {
            g = 0.0f;
            fade = g;
            if (flushed != 1) {
                filter *f = (filter *)0x118162B8;
                for (k = 0; k < f->n; k++) {
                    f->state[2 * k]     = 0.0f;
                    f->state[2 * k + 1] = 0.0f;
                }
                flushed = 1;
            }
        } else {
            fade = g;
        }
    } else {
        g = 0.99999f;
        fade = g;
        flushed = 0;
    }
    y *= g;
    int code = *(uint32_t *)0x1181602C & 0xFF;
    if (code != vol_code) {
        float x = (float)(code < 2 ? 0 : code) * 0.00390625f;       /* 1/256 */
        float t = (float)(x * 1.8 * x * x + x * 0.03);
        vol = (x > t) ? t : x;
        vol_code = code;
    }
    vol_smooth = (float)(vol * 0.01 + vol_smooth * 0.99);
    last = vol_smooth * y;
    if (last > 0.00833f)
        last = 0.00833f;
    if (last < -0.00833f)
        last = -0.00833f;
    ((int32_t *)(frame + 0x180))[i] = (int32_t)(last * 120.0f * 2.1260088e9f);
}
tx_chain(frame, last * 86.4f, tx_if);       /* 0x11809720; result in tx_if[] */

/* 0x118106D4-0x118106E0 and 0x11810728-0x11810730: SPLOOPD ii = 1, ILC = 4, so 8 passes of one word each.
   Wrong above: one pass is shown for each. */
int mode = (cmd22 >> 8) & 0xFF;
bool transmit = (cmd00 >> 23) & 1;
if (!transmit || ((cmd22 >> 16) & 0xFF) != 0x10)
    for (i = 0; i < 8; i++)
        ((int32_t *)(frame + 0x1C0))[i] = 0;                /* microphone audio to the DV DSP */
if (((cmd00 >> 22) & 1) == 0 || (mode != 11 && mode != 12 && mode != 16))
    for (i = 0; i < 8; i++)
        ((int32_t *)(frame + 0x1A0))[i] = 0;                /* discriminator output to the DV DSP */

/* 0x11810734-0x11810786: source of the output at frame + 0x160. The zero fill at 0x11810770 is SPLOOPD ii = 1, ILC = 0:
   4 passes of 8 bytes. Wrong above: one pass is shown, and its value looks undefined; A5:A4 = B11 = 0. */
if (transmit) {
    for (i = 0; i < 8; i++)                                 /* 0x11810848, SPLOOPD ii = 2, 4 passes of 8 bytes */
        out[i] = tx_if[i];
} else if (cmd00 & 0x800) {
    for (i = 0; i < 8; i++)                                 /* 0x118107EC */
        out[i] = filter_process(0x11816308, *(float *)(frame + 0x2EC));
} else if (mode >= 11 && mode <= 13) {
    for (i = 0; i < 8; i++)                                 /* 0x118107A0 */
        out[i] = filter_process(0x11816308, *(float *)(frame + 0x2DC + 4 * (i / 2)));
} else {
    for (i = 0; i < 8; i++)
        out[i] = 0.0f;
}

/* 0x11810874-0x11810904: limiter and conversion, 8 passes (SPLOOPD ii = 3, ILC = 6); details in 11810788.c.
   Wrong above: only the first value is shown. */
for (i = 0; i < 8; i++) {
    float o = out[i];
    if (o > 0.999f)
        o = 0.999f;
    if (o < -0.999f)
        o = -0.999f;
    out[i] = o;
    ((int32_t *)(frame + 0x160))[i] = (int32_t)(o * 2.1260088e9f);
}
return;
