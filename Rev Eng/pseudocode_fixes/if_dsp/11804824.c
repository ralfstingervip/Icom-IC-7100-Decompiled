/* State 3 of the test, after 7 notch positions. m[k] = level in dB at position k,
   float m[7] at 0x11816140 (A5, B8). */

/* 0x11804B5C-0x11804BB8: SPLOOPD ii = 14, ILC = 2, so 3 passes, two values per pass.
   Registers: B8 = minimum, A3 (then A6) = its index, A4 = 1, 3, 5. The load at 0x11804B98 is protected
   (.fphead p), so the compare at 0x11804BA0 sees the new minimum.
   Wrong above: only m[1] and m[2] are compared. */
float min = m[0];
int   idx = 0;
for (k = 1; k < 7; k++)
    if (min > m[k]) {
        min = m[k];
        idx = k;
    }

if (total_db - min < 10.0) {        /* 0x1182D5C8; notch removes less than 10 dB: error, state 6 */
    ...
}

float limit = min + 1.0f;           /* B5; calculated in double */

/* 0x11804C34-0x11804C6C: SPLOOPW ii = 9 on A0, do-while: search down from the minimum. The next pass
   starts before the test is ready, but its load and index copy are conditional on A0.
   Registers: A5/A4 = index, B7 = value. Wrong above: one step only, without the test. */
int lo = idx;
if (idx > 0) {                      /* m[idx] <= limit is always true */
    do {
        lo--;
    } while (lo > 0 && m[lo] <= limit);
}

/* 0x11804C70-0x11804CB8: the same upwards. There is no test of idx < 6 before the first step, so
   m[7] (0x1181615C) can be read; its value has no effect because hi = 7 ends the loop. */
int hi = idx;
do {
    hi++;
} while (hi < 7 && m[hi] <= limit);
/* lo and hi are the first positions above the limit on each side (or 0 and 7) */

/* 0x11804CC0-0x11804D14: C above is right here: centre of the range */
*(int *)0x1182D5B4 = lo;
*(int *)0x1182D5B8 = hi;
notch_pos = ((lo + hi) >> 1) + 297; /* 0x129; stored at 0x1182D5D4 and 0x1182D5BC */
*(float *)0x1182D5C0 = m[(lo + hi) >> 1];
*(uint32_t *)0x1181601C = (*(uint32_t *)0x1181601C & ~0x3FFu) | (notch_pos & 0x3FF);
manual_notch_design();
