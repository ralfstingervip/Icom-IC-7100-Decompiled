/* 0x118056D0-0x11805804: void cmd_62_dtmf(uint32_t word)
   0x118057B4 (CMPEQ 15,A3) reads the OLD A3 = digit: the load of the jump address into A3 at 0x118057AC
   is executed only for digit <= 9, the compare matters only for digit >= 10.
   Wrong above: the column switch. The jump table 0x1182DDDC sends 4, 7 to column 0 and 6, 9 to
   column 2 (the C shows only cases 1 and 3). The enable bit b4 is not tested, nothing is set to zero. */
*(uint32_t *)0x11816CF0 = *(uint32_t *)0x11816058;      /* previous word */
*(uint32_t *)0x11816058 = word;

static const float row_step[4] = { 0.1161667f, 0.1283333f, 0.1420000f, 0.1568333f };
                                        /* 0x11822AE0: 697, 770, 852, 941 Hz (value * 6000) */
static const float col_step[4] = { 0.2015000f, 0.2226667f, 0.2461667f, 0.2721667f };
                                        /* 0x11822AF0: 1209, 1336, 1477, 1633 Hz */
int d = word & 15;                      /* 0-9, 10-13 = A-D, 14 = *, 15 = # */
int row, col;

/* 0x118056F6-0x11805778: row. C above gives the same result. */
if ((d >= 1 && d <= 3) || d == 10)      row = 0;
else if ((d >= 4 && d <= 6) || d == 11) row = 1;
else if ((d >= 7 && d <= 9) || d == 12) row = 2;
else                                    row = 3;    /* 0, 13, 14, 15 */

/* 0x11805780-0x118057E0: column */
if (d <= 9) {
    static const uint8_t col_of[10] = { 1, 0, 1, 2, 0, 1, 2, 0, 1, 2 };     /* jump table */
    col = col_of[d];
}
else if (d <= 13) col = 3;
else if (d == 14) col = 0;
else              col = 2;

((float *)0x118190C0)[0] = row_step[row];
((float *)0x118190C0)[1] = col_step[col];
