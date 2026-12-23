/* 0x11805200-0x118052AC: no pipelined loop, C above gives the right result. The two calls of
   sub_11813D00 with bVar1 / bVar2 are the first call (0x11805244) and the call in the loop (0x11805278, in the
   delay slots of the loop branch): exactly one of them runs per page. The dropped block 0x11805290 is the
   normal exit of the page loop: next block, test, and the branch 0x11805298. The target of that branch is
   0x1180522C (IDA prints 0x1180532C, a wrong decode of the 16-bit instruction). */
uint8_t *page = (uint8_t *)0x11816D68;                      /* 256-byte page buffer */
for (block = 0; block < 2; block++) {
    uint32_t dst = block << 16;                             /* 0x00000, 0x10000 */
    flash_erase_64k(dst, 0x10000);                          /* 0x118140C4 */
    for (i = 0; i < 256; i++) {
        flash_read(dst + 0x20000, page, 0x100);             /* 0x11813D00, staging area */
        flash_program(page, dst, 0x100);                    /* 0x11813EA4 */
        dst += 0x100;
    }
}
return;
