/* 0x11815480-0x1181555C: whole function. The listed reads of A0 are no hazard in fact: the load at 0x11815494 runs
   only when cinit != -1 ([!A0]), but then 0x11815508 is reached much later; when cinit == -1 the branch to
   0x11815508 is taken and the load is not executed, A0 is the result of the compare at 0x118154A4. The load
   of A0 at 0x1181550C is read 5 cycles later (0x11815518, 0x11815520); the branch and the MV beside it use
   the old A0 = (table == -1).
   Wrong above: the calls in delay slots appear twice under flags, the arguments of memcpy are mixed up. */
void _auto_init(uint32_t *cinit)
{
    if (cinit != (uint32_t *)-1) {
        /* 0x11815494-0x118154F8: records {uint32 size, uint32 dest, data[size], pad to 8}, size 0 = end */
        while (cinit[0] != 0) {
            uint32_t size = cinit[0];
            memcpy((void *)cinit[1], &cinit[2], size);
            cinit = (uint32_t *)(((uint32_t)&cinit[2] + size + 7) & ~7u);
        }
    }
    void (**table)(void) = (void (**)(void))0x1182DB58;     /* .pinit */
    if (table != (void *)-1)                                /* always true here */
        while (*table != NULL) {
            (*table)();
            table++;
        }
}
