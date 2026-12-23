/* 0x11806080-0x1180609A: SPLOOPW ii = 1, runs while A0 != 0. The flag is loaded once, before the loop, and
   the body only compares the register copy (B4) with 1; the body has no load and no store. It is a wait loop
   on a variable that was not declared volatile:
   flag 0: skipped; flag other than 0 and 1: left after the first test; flag 1: would never end.
   Flag 1 is not seen here in practice: audio_frame_process clears it in every frame (0x1180F7A0), and commands
   run after the frame in the same thread. Wrong above: the condition of the loop is missing. */
int8_t busy = *((int8_t *)player + 6);
while (busy == 1)
    ;

/* 0x118060A0-0x11806146: C above is right here. In plain form: */
if (phrase == 0 || phrase >= 0xBE)
    return;
*((int8_t *)player + 6) = 1;
flash_read(0x40000 + ((phrase - 1) * 4 + (language & 3)) * 8, entry, 8);   /* sub_11813D00 */
/* player: +0 = entry[0], +4 = (int16)(entry[1] * 4), +0x10 = 0, +0x28 = -2, +8 = +0xC = 0,
   8-byte caches +0x18 and +0x20 = 0; ADPCM state 0x11818A58 and 0x11818A5C = 0 */
