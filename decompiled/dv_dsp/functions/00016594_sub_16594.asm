; ============================================================================
; Function: sub_16594
; Address:  0x00016594 - 0x000165CE (size=58 bytes, chunks=1)
; ============================================================================

sub_16594:
  00016594  9081              mov     XAR0, AC1
  00016596  2243              mov     T0, AC3
  00016598  3639              not     AC3, AR1
  0001659A  7A00000A          mov     #0 << #16, AC0
  0001659E  180729            and     #7, AR1, AC2
  000165A1  7E52D900          or      #52D9h, AC0, AC0
  000165A5  76FFF893          bfxtr   #0FFF8h, AC3, AR1
  000165A9  2420              add     AC2, AC0
  000165AB  7DFFFF29          and     #0FFFFh, AR1, AC2
  000165AF  2421              add     AC2, AC1
  000165B1  901B              mov     AC1, XAR3
  000165B3  A961              mov     *AR3, AR1
  000165B5  900B              mov     AC0, XAR3
  000165B7  D96199            and     *AR3, AR1, AR1
  000165BA  107701            sftl    AC3, #1, AC1
  000165BD  7DFFFF09          and     #0FFFFh, AR1, AC0
  000165C1  3719              || not AC1, AR1
  000165C3  180E99            and     #0Eh, AR1, AR1
  000165C6  3495              neg     AR1, T1
  000165C8  5C05              sfts    AC0, T1
  000165CA  2204              mov     AC0, T0
  000165CC  4804              ret
