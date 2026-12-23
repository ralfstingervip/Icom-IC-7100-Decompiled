/* 0x11814668-0x11814690: C above is right here: pipelined search loop, the load of the next header is
   in the delay slots of the branch. Afterwards hdr = first block at or above the wanted
   header, prev = the block before it (B2, 0 if hdr is the first block).

   0x11814720-0x11814770: C above is right here. The removed blocks 0x11814740, 0x1181475C and 0x11814760
   are delay slots of overlapping branches (jump, then call in its delay slots); their work is
   shown in the branches of the C: 0x11814740 sets next = 0 when prev is free, 0x1181475C/0x11814760
   call heap_list_insert when no neighbour is free. The first argument (A4) of heap_list_unlink is
   the block; the C shows it as the second one. Clean form: */
/* header: word 0 = size, bit 0 = in use; data starts 8 bytes later. heap end = 0x11826F48 + *(int *)0x1181CC9C */
if (p == 0) return;
lock();                                         /* *(0x1181CC94) */
/* ... search ... */
if (hdr == (uint32_t *)((char *)p - 8) && (*hdr & 1)) {
    *hdr &= ~1u;
    uint32_t *next = (uint32_t *)((char *)hdr + *hdr + 8);
    if (next > heap_end)        next = 0;
    if (next && (*next & 1))    next = 0;       /* in use */
    if (prev && (*prev & 1))    prev = 0;

    if (prev && next) {
        heap_list_unlink(prev);
        heap_list_unlink(next);
        *prev = *hdr + *prev + *next + 16;
        heap_list_insert(prev);
    } else if (prev) {
        heap_list_unlink(prev);
        *prev = *hdr + *prev + 8;
        heap_list_insert(prev);
    } else if (next) {
        heap_list_unlink(next);
        *hdr = *hdr + *next + 8;
        heap_list_insert(hdr);
    } else {
        heap_list_insert(hdr);
    }
}
unlock();                                       /* *(0x1181CC98) */
