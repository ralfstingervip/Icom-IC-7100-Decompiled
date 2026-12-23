/* 0x11805B2C-0x11805C74: void cmd_4C_nr_level(uint32_t word)
   Listed reads at 0x11805B94 and 0x11805BA0: C above is right here. The load of the jump address into B4
   (0x11805B8C) is executed only for level <= 8, the subtraction of 14 and the compare only for
   level >= 12, so they never meet. Clean form: */
uint32_t old = *(uint32_t *)0x11816044;
*(uint32_t *)0x11816CDC = old;
*(uint32_t *)0x11816044 = word;
uint32_t level = word & 15;
if ((old & 15) == level)
    return;

static const float mix_tab[9] = { 1.0f, 0.75f, 0.625f, 0.5f, 0.375f, 0.25f, 0.1875f, 0.125f, 0.0625f };
float step = *(float *)0x1182D76C;          /* start value 0.16 */
float mix;                                  /* share of the unprocessed signal */
if (level <= 8) {                           /* jump table 0x1182DE28 */
    mix = mix_tab[level];
} else {
    mix = 0.0f;
    if (level >= 14)      step = 0.35f;     /* 0x3EB33333 */
    else if (level >= 12) step = 0.25f;
}
*(float *)0x1182D764 = mix;
*(float *)0x1182D768 = step;
