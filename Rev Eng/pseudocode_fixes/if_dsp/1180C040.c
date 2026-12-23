/* 0x1180C040-0x1180C0F6: no pipelined loop, C above is right here. The two filter loops (0x1180C0A4 blocks overlap,
   0x1180C0C8 no overlap) are the same. The dropped block 0x1180C0E4 is only the exit branch of the
   second loop. The copy at 0x1180C0EA is in a protected fetch packet: each load is complete before its store. */
uint32_t flags = *(uint32_t *)0x11816000;
if (((flags >> 6) & 1) && !((flags >> 12) & 1)) {           /* manual notch on, auto notch off */
    for (i = 0; i < 4; i++)
        out[i] = filter_process((void *)0x11817AE0, in[i]); /* 0x1180082C */
} else {
    for (i = 0; i < 4; i++)                                 /* two doublewords */
        out[i] = in[i];
}
return;
