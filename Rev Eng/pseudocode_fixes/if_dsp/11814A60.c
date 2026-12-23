/* 0x11814A60-0x11814C18 (with the parts 0x11814B6E and 0x11814BE8): no pipelined loop and no old-value read,
   but the C above is hard to use: the branches in delay slots are shown as flags and double calls, the epilogue is
   shown as plain returns. Block 0x11814B88 that Ghidra dropped is in the middle of one execute packet
   (0x11814B7A-0x11814B88) that clears the argument registers of the constructor call.
   Arguments: A4 array, B4 count, A6 size, B6 cookie size, A8 source array, B8 constructor, A10 not used,
   B10 allocation function, A12 and B12 not used, stack: zero-fill flag. */
void *vec_ctor(char *array, int count, int size, int cookie, char *source, void (*ctor)(),
               void *unused1, void *(*alloc)(int), void *unused2, void *unused3, int zero_fill)
{
    int total = size * count;
    if (cookie != 0 || array == NULL) {
        if (array == NULL) {
            array = alloc ? alloc(total + cookie) : operator_new_array(total + cookie);   /* 0x11815F80 */
            if (array != NULL)
                array += cookie;
            if (array == NULL)
                return NULL;
        }
        if (cookie != 0)
            *(int *)(array - dword_1182DABC) = count;
    }
    if (zero_fill)
        memset(array, 0, total);        /* through 0x11815F60 */
    if (ctor == NULL || count == 0)
        return array;

    /* 0x11814B6E-0x11814BE4: count is counted down and tested after the call */
    char *element = array;
    do {
        if (source != NULL) {
            ctor(element, source);      /* copy constructor */
            source += size;
        } else {
            ctor(element, 0, 0, 0, 0, 0, 0, 0, 0);   /* all further argument registers are 0 */
        }
        element += size;
    } while (--count != 0);
    return array;
}
