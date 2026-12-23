/* 0x11815800-0x11815874 and the dropped block 0x11815878-0x118158B8: int32_t remi(int32_t num, int32_t den)
   A4 = num, B4 = den. Shift-and-subtract remainder with the SUBC instruction.
   Loop 0x11815868: one cycle long. Five branches are already on their way when it is entered, so it
   runs max(k, 6) times; SUBC works only while B0 (= k) counts down, so k steps are real. One more SUBC is
   done before the loop at 0x1181585C: k + 1 steps in total.
   Wrong above: the loop has no visible start values (B0, B2 and the shifted divisor are missing) and
   the test uses the wrong counter. The end is the separate function sub_11815878. */
uint32_t abs_num = num < 0 ? -(uint32_t)num : num;
uint32_t abs_den = den < 0 ? -(uint32_t)den : den;
int32_t r;

if (abs_num < abs_den) {                    /* A1; the loop runs too, its result is not used */
    r = num;
} else {
    int k = NORM(abs_den) - NORM(abs_num);  /* NORM = number of redundant sign bits; 0..30 for den != 0 */
    uint32_t d = abs_den << k;
    uint32_t acc = abs_num;
    for (int i = 0; i < k + 1; i++)
        acc = (acc >= d) ? ((acc - d) << 1) + 1 : acc << 1;
    r = (int32_t)(acc >> (k + 1));          /* upper bits = remainder, lower k + 1 bits = quotient */
    if (num < 0)
        r = -r;                             /* sign of the dividend */
}

/* 0x11815888-0x118158B8: |INT32_MIN| does not fit the scheme when den is a power of two.
   A10 (num == 0x80000000) is read at 0x118158B4 before the caller's A10 comes back from the stack. */
uint32_t low_bit = (uint32_t)den & -(uint32_t)den;
if (num == INT32_MIN && ((uint32_t)den == low_bit || -(uint32_t)den == low_bit))
    r = 0;
return r;
