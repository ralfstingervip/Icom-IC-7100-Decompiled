/* 0x11815E80-0x11815EB0: int _args_main(void)
   0x11815E96 is the jump to main (0x118145E0); the instructions behind it are its delay slots and
   are executed. They set the arguments. __c_args__ is the link-time constant -1 (no arguments), so
   the loads never happen. C above has the right result, with the body of main inlined. */
ARGS *args = (ARGS *)-1;
int argc = 0;
char **argv = 0;
if (args != (ARGS *)-1) {               /* never true in this image */
    argc = args->argc;
    argv = args->argv;                  /* address args + 4 */
}
return main(argc, argv);                /* dsp_init(); dsp_main_loop(); return 0; */
