/* 0x11815720-0x1181579C: C above is right here: pattern, up to 7 single stores until dst is aligned to 8 (only if
   len is larger than that head). The conditional stores read A0 before it is overwritten. */
uint8_t *p = dst;
uint32_t v4 = 0x01010101u * (uint8_t)value;
uint32_t head = -(uint32_t)dst & 7;
uint32_t rest = len;
if (len > head) {
    if (head & 1) { *p = (uint8_t)value;         p += 1; }
    if (head & 2) { *(uint16_t *)p = (uint16_t)v4; p += 2; }
    if (head & 4) { *(uint32_t *)p = v4;         p += 4; }
    rest = len - head;
}

/* 0x118157A0-0x118157AC: SPLOOP ii = 1, ILC = rest >> 4, so rest / 16 passes of 16 bytes.
   Registers: B6 = p (first doubleword), A3 = p + 8 (second), B5:B4 = A5:A4 = pattern.
   After it: A9 = B6 = p after the block, B7 = rest & 15.
   Wrong above: only one pass of 16 bytes is shown. */
for (i = 0; i < rest >> 4; i++) {               /* skipped if rest < 16 */
    ((uint32_t *)p)[0] = v4;
    ((uint32_t *)p)[1] = v4;
    ((uint32_t *)p)[2] = v4;
    ((uint32_t *)p)[3] = v4;
    p += 16;
}

/* 0x118157B4-0x118157EC: C above is right here: the last 0-15 bytes, stores without alignment, in the
   delay slots of the return. */
if (rest & 8) { store_u32(p, v4); store_u32(p + 4, v4); p += 8; }
if (rest & 4) { store_u32(p, v4); p += 4; }
if (rest & 2) { p[0] = (uint8_t)value; p[1] = (uint8_t)value; p += 2; }
if (rest & 1) p[0] = (uint8_t)value;
return dst;
