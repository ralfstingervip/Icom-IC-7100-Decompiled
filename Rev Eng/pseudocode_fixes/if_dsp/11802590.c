/* 0x11802804-0x11802810: C above is right here: the ADDSP at 0x11802804 is in the same cycle as the
   call of sqrtf (CALLP waits 5 cycles), so A4 holds I*I + Q*Q before sqrtf starts, and the MPYSP at
   0x11802810 reads the result of sqrtf. sqrtf has only one argument: */
float mag = sqrtf(i_filt * i_filt + q_filt * q_filt);
float y   = filter_process((void *)0x11818528, 0.9f * mag);

/* 0x118025A8-0x118025E2: missing above: the two mixer tables are copied to the stack
   (local_40[-8..-5] and local_40[-4..-1] in the C above). */
static const float cos_tab[4] = { 1.0f, 0.0f, -1.0f, 0.0f };    /* 0x11822DF8 -> SP+0x08 */
static const float sin_tab[4] = { 0.0f, 1.0f, 0.0f, -1.0f };    /* 0x11822E28 -> SP+0x18 */
/* I = cos_tab[phase] * x * 0.25, Q = sin_tab[phase] * x * 0.25, phase = 0x1182D7C4;
   the four outputs go to SP+0x28 and only the first one goes to the high-pass filter. */
