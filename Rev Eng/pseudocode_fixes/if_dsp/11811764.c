/* 0x11811764-0x1181184E: uint8_t ima_adpcm_encode(int32_t *st, int32_t sample)
   st[0] = predictor, st[1] = step index 0..88. Dropped block 0x118117F4: the branch "minus delta".

   0x11811798-0x118117B6: SPLOOPD ii = 3, ILC = 1, so 1 + 2 = 3 passes, no overlap.
   Registers: A4 = code, B4 = |difference|, B5 = step (not changed).
   Wrong above: only one pass is shown; subtraction and doubling of the difference are missing. */
if (st == NULL)
    return 0;
int32_t diff = sample - st[0];
uint32_t code = 0;
if (diff < 0) {
    diff = -diff;
    code = 2;                               /* sign, ends in bit 3 */
}
const uint16_t *step_tab = (const uint16_t *)0x11821618;    /* 7, 8, 9 .. 32767, 89 values */
uint32_t step = step_tab[st[1]];
for (i = 0; i < 3; i++) {
    if ((uint32_t)diff > step) {            /* strictly greater; the usual IMA code has >= */
        diff -= step;
        code |= 1;
    }
    code = (code << 1) & 0xFFFF;
    diff <<= 1;                             /* difference is doubled instead of halving the step */
}
code = (code >> 1) & 15;                    /* 0x118117B8 */

/* 0x118117C0-0x11811814: new predictor */
int32_t delta = (int32_t)(step * (2 * (code & 7) + 1) + 1) >> 3;
int32_t p = (code & 8) ? st[0] - delta : st[0] + delta;
if (p < -32768) p = -32768;
if (p >  32767) p =  32767;
st[0] = p;

/* 0x11811818-0x1181184C: step index */
static const int8_t index_tab[16] = { -1,-1,-1,-1, 2,4,6,8, -1,-1,-1,-1, 2,4,6,8 };     /* 0x11822EC8 */
int32_t idx = st[1] + index_tab[code];
if (idx < 0)  idx = 0;
if (idx > 88) idx = 88;
st[1] = idx;
return code;
