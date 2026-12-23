/* 0x11815640-0x1181568C: C above is right here. Dropped block 0x11815684 is the return address setup of
   a call "if (hook != 0 && hook != -1)" whose second test compares the constant -1 with itself (a weak
   symbol that was not linked), so the call can never happen. */

/* 0x11815688-0x11815704: C above is right here. The calls go through B3 set in the delay slots:
   (*0x1181CC94)()   = 0x11815FA0, empty lock hook
   if (*0x1181CC8C) (*0x1181CC8C)(status)      exit handlers, 0 at start
   if (*0x1181CC88) (*0x1181CC88)()            0 at start
   (*0x1181CC98)()   = 0x11815FA0, empty unlock hook
   abort()           = 0x11815FC0, then an endless loop. */
