/* 0x11814C20-0x11814DA0: void *malloc(int size)
   Block header, 8 bytes: +0 size of the data area (bit 0 = 1: in use), +4 next free block.
   free_list = *0x1181CCA0 (start value __sysmem 0x11826F50; .cinit gives this area the header
   { 0x3FF8, 0 }, so it is one free block from the start). lock = *0x1181CC94, unlock = *0x1181CC98
   (both sub_11815FA0).
   Registers: A10 = need, B6 = block, A8 = block->size, A3 = rest, A11 = result.
   Wrong above: the search loop, and in_A8, which is block->size: the load at 0x11814D28 is in a delay
   slot of the call at 0x11814D00, so its result is there long before 0x11814D34 uses it.
   Dropped blocks: 0x11814CC0 is part of the loop, 0x11814D70 are the delay slots of unlock(). */
uint32_t need = (size + 7) & ~7;
if (size == 0)
    return 0;                           /* without lock */

(*lock)();
block = free_list;

/* 0x11814CA4-0x11814CE0: SPLOOPW ii = 12, one pass of 24 cycles; the pass that is started when B1
   becomes 0 does nothing. First block that is large enough. */
if (block != 0 && block->size < need) {
    do {
        block = block->next;
    } while (block != 0 && block->size < need);
}

if (block == 0) {                       /* 0x11814CF8 */
    (*unlock)();
    return 0;
}

free_list_remove(block);                /* sub_11815B40, call at 0x11814D00 */

rest = block->size - need;              /* 0x11814D34 */
if (rest > 15) {                        /* unsigned; split */
    header *tail = (header *)((char *)block + 8 + need);
    tail->size = rest - 8;
    free_list_insert(tail);             /* sub_11815AA0 */
    block->size = need;
}
block->size |= 1;                       /* in use; done in the delay slots of unlock() */
(*unlock)();
return (char *)block + 8;
