/* 0x11815380-0x1181547C: void run_static_dtors(void)
   Record: node[0] = next, node[1] = object, node[2] = destructor. List head at 0x1181CCA8.
   Old value / dropped block 0x11815448: three loads of node[2] (0x118153D0, D4, D8) serve the three call
   paths, one is executed on each path, and each call waits until the load has arrived; the call never uses the
   "next" pointer that A3 held before. 0x11815448-0x11815460 are delay slots of the branch back.
   IDA shows the target of 0x11815442 as 0x118154C4; it is the loop start 0x118153C4.
   Wrong above: one call goes to *node (the next pointer), and "next" is written through the return value
   of the last destructor; A4 is set to the list head again before every pass. */
struct dtor_node { struct dtor_node *next; void *object; void (*dtor)(void *, int); };
struct dtor_node *node;

while ((node = *(struct dtor_node **)0x1181CCA8) != NULL) {
    *(struct dtor_node **)0x1181CCA8 = node->next;      /* unlink before the call */
    if (node->object == NULL || node->object == (void *)0x1181CB00)
        ((void (*)(void))node->dtor)();                 /* plain function, no arguments set */
    else
        node->dtor(node->object, 2);                    /* 2 = delete flags: destroy, do not free */
}
