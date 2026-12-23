/* 0x11805944-0x11805978: Golay (23,12) code word of the DTCS code. SPLOOPD ii = 3, ILC = 12 - 2 = 10,
   so 12 passes. Registers: B4 = r, B5 = generator 0xC75, B6 = 0x800, B7 = data.
   The body runs when code or polarity changed. Wrong above: only one of the 12 division steps is shown,
   and it is applied without its condition. */
uint32_t data = (param & 0x1FF) | 0x800;     /* 9 code bits, then the fixed bits 001 (bit 11 set) */
uint32_t r = data;
for (i = 0; i < 12; i++) {                   /* polynomial division, 11 bits remain */
    if (r & 0x800)
        r ^= 0xC75;
    r <<= 1;
}
uint32_t word = (r << 11) | data;            /* bits 0-11 data, 12-22 parity */
dword_1182D8B8 = 0;
dword_1182D8BC = 0;
dword_1182D8B4 = (param >> 9 & 1) ? ~word : word;   /* bit 9: inverted polarity */
