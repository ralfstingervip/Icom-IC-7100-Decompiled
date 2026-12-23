/* 0x11815F80-0x11815F84: only a jump to operator_new (sub_118158C0); the body above is that function.
   Dropped blocks 0x11815958-0x118159DC: 0x11815958 is the last delay slot of its return, the others
   belong to the following unsigned division (0x11815960). Nothing is missing.
   C above is right here, but unrolled in a confusing way. Simple form of 0x118158C0-0x1181595C: */
void *operator_new_array(uint32_t size)
{
    void *p;
    if (size == 0)
        size = 1;
    p = malloc(size);                                    /* sub_11814C20 */
    while (p == 0) {
        void (*h)(void) = new_handler ? new_handler      /* dword_1182DAB8, 0 at start */
                                      : default_new_handler;   /* sub_11815F00, empty */
        h();
        if (h == default_new_handler)
            return 0;                                    /* no handler installed: give up */
        p = malloc(size);
    }
    return p;
}
