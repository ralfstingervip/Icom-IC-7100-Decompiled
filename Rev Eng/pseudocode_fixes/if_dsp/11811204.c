/* 0x11811204-0x1181127C: C above is right here: clears the EDMA flags (ICR = 0x66), returns if byte_1182DAB0 != 1. */
*(uint32_t *)(pEDMA3CC_REGS + 0x1070) = 0x66;
if (*(int8_t *)0x1182DAB0 != 1)
    return;

/* 0x11811280-0x11811328: SPLOOPD ii = 10, ILC = 7, so 8 passes; body 27 cycles, no overlap with the call after it.
   Registers: B6 / B17 = receive buffer, B23:B22 and B5:B4 = its data (IDA prints B6 for B22 at 0x1181129A and
   A1 for A17 at 0x11811298, high register set), B7, B20, B19, B18 = the four inputs of the frame,
   A16 = output arrays (pre-increment), A8, A9, B16, B9, B8, A7 = transmit buffer.
   Old-value reads: A3 is first the pointer &out3[i] (0x118112EC), used by the loads 0x118112F0-0x11811300, and after that the
   value of out1[i] loaded at 0x118112E8, stored at 0x11811308.
   Wrong above: only the first of the 8 passes is shown. */
uint32_t *rx  = (uint32_t *)(0x1181C4F0 + buffer * 0x80);
uint32_t *tx  = (uint32_t *)(0x1181C5F0 + ((buffer & 0xFFFF) ? 0xC0 : 0));
uint32_t *in  = (uint32_t *)0x11817348;         /* frame + 0 */
uint32_t *out = (uint32_t *)0x11817468;         /* frame + 0x120 */
for (i = 0; i < 8; i++) {
    in[i]      = rx[2 * i];                     /* +0x00: serializer A left */
    in[i + 8]  = rx[2 * i + 16];                /* +0x20: serializer B left */
    in[i + 16] = rx[2 * i + 17];                /* +0x40: serializer B right */
    in[i + 24] = rx[2 * i + 1];                 /* +0x60: serializer A right */

    tx[3 * i]      = out[i];                    /* +0x120 */
    tx[3 * i + 1]  = out[i + 16];               /* +0x160 */
    tx[3 * i + 2]  = out[i + 32];               /* +0x1A0 */
    tx[3 * i + 24] = out[i + 8];                /* +0x140 */
    tx[3 * i + 25] = out[i + 24];               /* +0x180 */
    tx[3 * i + 26] = out[i + 40];               /* +0x1C0 */
}
audio_frame_process((void *)0x11817348);        /* 0x1180F498; A4 is the only argument */
return;
