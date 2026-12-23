/* 0x118158C0-0x1181595C: no pipelined loop and no old-value read; the C above has the right effect but is hard to read,
   because the calls in delay slots appear under flags. The dropped block 0x11815958 is the NOP 4 of the return;
   the others (0x11815974, 0x11815978, 0x118159C4-0x118159DC) belong to the next functions, 0x11815960 and
   0x118159D4, and are not reached from here.
   0x11815F00 = empty default handler; dword_1182DAB8 = installed new-handler. */
void *operator_new(size_t size)
{
    if (size == 0)
        size = 1;
    void *p = malloc(size);
    while (p == NULL) {
        void (*handler)(void) = dword_1182DAB8 ? dword_1182DAB8 : sub_11815F00;
        handler();
        if (handler == sub_11815F00)
            return NULL;                /* default handler: no second try */
        p = malloc(size);
    }
    return p;
}
