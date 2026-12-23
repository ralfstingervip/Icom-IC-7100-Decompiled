/* 0x11814B6E-0x11814BE4: element loop of vec_ctor, see 11814A60.c. No pipelined loop; C above is right but shows only
   four of the eight zero arguments. The dropped block 0x11814B88 is the middle of the packet
   that clears the argument registers (0x11814B7A-0x11814B88), in the delay slots of the call.
   Registers: A13 = element, A11 = source, A14 = size, B13 = count, B12 = constructor.
   (IDA prints "SUB A13, 1, A2" at 0x11814BA8 and 0x11814BC8; the operand is B13, the count.) */
do {
    if (source != NULL) {
        ctor(element, source);                              /* returns to 0x11814BC8 */
        source += size;
    } else {
        ctor(element, 0, 0, 0, 0, 0, 0, 0, 0);              /* returns to 0x11814BA4 */
    }
    element += size;
} while (--count != 0);
/* continues at 0x11814BE8, the return of vec_ctor */
