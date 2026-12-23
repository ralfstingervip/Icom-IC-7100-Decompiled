/* Input of all loops (word at 0x1181601C, 0x11803F30-0x11803FB4, C above is right here):
   p = 1020 + (bit 23 ? -1 : +1) * min(word & 0x3FF, 1020);  B8 = p, B5 = p*p, B21 = p*p*p
   width = (word >> 16) & 3;  gain = {0.94083, 0.90784, 0.87141}[width] (0x11822F18)
   coef = *(float **)0x11817C0C (B28), 3 sections of 4 floats.
   ROM tables, 3 rows {a3, a2, a1, a0} each:
     width 0:  T1 = 0x11822608, T2 = 0x11822698, T3 = 0x11822728
     width 1:  T1 = 0x118225D8, T2 = 0x11822668, T3 = 0x118226F8
     width 2:  T1 = 0x11822638, T2 = 0x118226C8, T3 = 0x11822758
   All polynomials are cubic; the products of 6th order above do not exist.

   Each width has two versions of the same loop. The SPLOOPD version is used when coef overlaps none
   of the three tables; the other one is for overlapping memory. */

/* 0x11804078-0x11804148 (width 2), 0x118042E8-0x118043B8 (width 1), 0x1180454E-0x11804618 (width 0):
   version for overlapping memory, one section per pass (49 cycles, passes do not overlap),
   B0 = 2 for BDEC, so 3 passes. Registers: A16 = p^3, A9 = p^2, B9 or B16 = p.
   Wrong above: T1/T2 values mixed, the last two coefficients only stored after the loop, dst[0]
   lost (T2 polynomial not shown).

   0x1180414C-0x11804234 (width 2), 0x118043C0-0x118044A8 (width 1), 0x11804620-0x11804704 (width 0):
   SPLOOPD ii = 6, ILC = 2, so 3 passes; body of 30 cycles. Registers: A19 = p^3, B5 = p^2, B7 or B8 = p
   (and A3), A17/A16 = T1, A18/A17 = T2, B19 = T3.
   Wrong above: only one pass is shown, some factors belong to another table row.
   In this version the disassembler prints B5 for B21 (p^3) in "MV B5, A19" at 0x11804172, 0x118043E6
   and 0x11804646 (compact code with the high register set).

   All six loops do this: */
float p2 = p * p;
float p3 = p * p2;
for (i = 0; i < 3; i++) {
    float c1 = ((p3 * T1[0] + p2 * T1[1]) + p * T1[2]) + T1[3];
    float c0 = ((p3 * T2[0] + p2 * T2[1]) + p * T2[2]) + T2[3];
    float n1 = ((p3 * T3[0] + p2 * T3[1]) + p * T3[2]) + T3[3];
    coef[0] = -c0;                  /* w[n-2], feedback: minus pole radius squared */
    coef[1] = -c1;                  /* w[n-1], feedback */
    coef[2] = 1.0f;                 /* w[n-2], numerator */
    coef[3] = n1;                   /* w[n-1], numerator: -2*cos(notch frequency) */
    coef += 4;
    T1 += 4;
    T2 += 4;
    T3 += 4;
}
/* Check with the ROM tables: for p = 1020 the zeros are at fs/4 (centre) with the outer sections
   some Hz on each side; the pole radius is 0.955..0.992 (width 0) and 0.90..0.98 (width 2).
   width == 3: no loop, the old coefficients stay and only the gain (0.0) changes. */
