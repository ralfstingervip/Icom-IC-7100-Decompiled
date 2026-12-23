/* 0x11805840-0x118058AC: void dtcs_encode(void)
   Loop 0x1180586C-0x11805882: SPLOOPD ii = 3, ILC = 12 - 2, so 12 passes: polynomial division of the
   12-bit word by g(x) = 0xC75 = x^11+x^10+x^6+x^5+x^4+x^2+1.
   Registers: B4 = remainder, B7 = 12-bit word, B5 = 0xC75.
   Wrong above: the loop is shown as one line without test and shift. */
uint32_t cmd  = *(uint32_t *)0x11816054;
uint32_t word = (cmd & 0x1FF) | 0x800;      /* 9-bit code + fixed bits 100 */
uint32_t r = word;
for (i = 0; i < 12; i++) {
    if (r & 0x800)
        r ^= 0xC75;
    r <<= 1;
}
/* r = 2 * parity (parity = word * x^11 mod g, 11 bits) */
word |= r << 11;                            /* parity in bits 12-22; code 023 gives 0x763813 */

*(uint32_t *)0x1182D8B8 = 0;
*(uint32_t *)0x1182D8BC = 0;
*(uint32_t *)0x1182D8B4 = (cmd & 0x200) ? ~word : word;     /* ~ changes all 32 bits */
