/* 0x11815A00-0x11815A94: void *memcpy(void *dst, const void *src, size_t n)
   Registers: A4 = dst (returned), A5 = write pointer, B4 = read pointer, A6 = n.
   Loop 0x11815A78-0x11815A90: SPLOOP ii = 2, ILC = n/8 - 2.
   Wrong above: "if (uVar5 < 3) return" comes too early. The return jump at 0x11815A44 has its
   delay slots, and all stores up to the second doubleword (0x11815A7C) are done in them.
   Also the loop is missing. */
const uint8_t *s = src;
uint8_t *d = dst;
uint32_t dw = n >> 3;

/* head: at most 1 + 2 + 4 + 8 + 8 bytes; all of them are loaded before the first store */
if (n & 1) *d++ = *s++;
if (n & 2) { d[0] = s[0]; d[1] = s[1]; d += 2; s += 2; }
if (n & 4) { *(unaligned uint32_t *)d = *(unaligned uint32_t *)s; d += 4; s += 4; }
if (dw >= 1) { *(unaligned uint64_t *)d = *(unaligned uint64_t *)s; d += 8; s += 8; }
if (dw >= 2) { *(unaligned uint64_t *)d = *(unaligned uint64_t *)s; d += 8; s += 8; }

for (i = 2; i < dw; i++) {              /* not entered for dw < 3 */
    *(unaligned uint64_t *)d = *(unaligned uint64_t *)s;
    d += 8;
    s += 8;
}
return dst;
