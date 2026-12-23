/* void filter_clear_state(filter *f)
   f->n = int16 at +0 (sections), f->state = float* at +0x24.
   0x11800498-0x118004D0: C above is right here. 0x118004AE reads B5 while the load of f->state
   (0x118004A8) is in flight, so B4 = old B5 + 1 = 0 + 1: the index starts at 1, as shown above.
   In the loop the pointer and n are read again for every word. Interrupts are off
   from DINT 0x11800494 to RINT 0x118004D0. */
if (f->n > 0) {
    f->state[0] = 0;
    for (i = 1; i < 2 * f->n; i++)
        f->state[i] = 0;
}
