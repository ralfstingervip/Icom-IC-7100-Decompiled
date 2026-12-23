/* 0x11815878-0x118158B8: end of remi (0x11815800), in the delay slots of the return.
   On entry: A5 = num, B10 = den, A4 = remainder in the upper bits, B2 = shift, A1 = (|num| < |den|),
   A6 = (num < 0), A10 = (num == 0x80000000) set at 0x11815854.
   Old value: 0x118158B4 reads that A10, not the caller's A10 that the load at 0x11815884 brings back one cycle later;
   0x1181587C and 0x1181588C likewise use den in B10 before it is restored.
   Wrong above: for |num| < |den| the result is num itself; it is not negated (A1 is cleared at
   0x1181589C before 0x118158A8 tests it). */
int32_t r;
if (abs_num < abs_den) {
    r = num;
} else {
    r = (int32_t)(acc >> shift);        /* unsigned shift; |num| % |den| */
    if (num < 0)
        r = -r;                         /* sign of the dividend */
}
uint32_t low_bit = -(uint32_t)den & (uint32_t)den;
if (num == INT32_MIN && ((uint32_t)den == low_bit || -(uint32_t)den == low_bit))
    r = 0;                              /* den is a power of two, positive or negative (or 0) */
return r;
