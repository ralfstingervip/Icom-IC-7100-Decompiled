; ============================================================================
; Function: sub_139B7
; Address:  0x000139B7 - 0x000139DA (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0x00015B81 (sub_15A70) [Code_Near_Call]
; ============================================================================

sub_139B7:
  ; XREF IN: 0x00015B81(Code_Near_Call)
  000139B7  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  000139BD  A961              mov     *AR3, AR1
  000139BF  EC0A92            bclr    @5, AR1
  000139C2  190104            || and #1, T0, AC0
  000139C5  100505            sfts    AC0, #5
  000139C8  2A90              or      AR1, AC0
  000139CA  C061              mov     AC0, *AR3
  000139CC  A96D066E          mov     *AR3(#66Eh), AR1
  000139D0  EC0290            bset    @1, AR1
  000139D3  C931004570        mov     AR1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  000139D8  4804              ret
