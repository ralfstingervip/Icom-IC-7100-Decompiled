/* 0x11800580-0x118005B8: coefficient copy. C above is right here: the first word is stored before the loop,
   the pointers are reloaded in every pass and the last store sits in the delay slots.
   Object f: f[0] int16 n, +4 gain, +8 coef, +0x20 (cleared), +0x24 state.
   Descriptor d: d[0] source, d[1] gain, +8 int16 n. Simple form: */
if (f->n > 0)
    for (i = 0; i < 4 * d->n; i++)
        f->coef[i] = d->coef[i];

/* 0x118005D8-0x11800622: state clear, only after a new allocation. C above is right here: the ADD at
   0x11800602 reads the old B5 (= 0, the index), not the pointer loaded at 0x118005F8, so the index
   starts at 1; word 0 is cleared before the loop. Simple form: */
if (allocated && f->n > 0)
    for (i = 0; i < 2 * f->n; i++)
        f->state[i] = 0.0f;
