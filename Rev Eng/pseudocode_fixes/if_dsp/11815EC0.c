/* 0x11815ED0-0x11815EE8: void copy_words(uint32_t *dst, const uint32_t *src, int bytes)
   SPLOOPD ii = 1, body 7 cycles, ILC = bytes/4 - 4, so bytes/4 passes.
   Registers: A30 = dst, B30 = src, A6 = byte count (third argument, missing above).
   Wrong above: only one word is copied, without the loop.
   The count must be at least 4 words: below that ILC becomes negative and the loop runs away.
   The only caller (0x1180B72C) copies 13 words. */
n = bytes >> 2;
for (i = 0; i < n; i++)
    dst[i] = src[i];
return;
