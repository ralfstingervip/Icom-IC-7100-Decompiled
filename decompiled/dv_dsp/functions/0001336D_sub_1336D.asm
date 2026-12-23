; ============================================================================
; Function: sub_1336D
; Address:  0x0001336D - 0x00013392 (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0x00013585 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_1336D:
  ; XREF IN: 0x00013585(Code_Near_Call)
  0001336D  2240              mov     T0, AC0
  0001336F  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00013375  76FF0090          bfxtr   #0FF00h, AC0, AR1
  00013379  C96D0060          mov     AR1, *AR3(#60h)
  0001337D  18FF00            and     #0FFh, AC0, AC0
  00013380  C06D0061          mov     AC0, *AR3(#61h)
  00013384  A96D066E          mov     *AR3(#66Eh), AR1
  00013388  EC1C90            bset    @0Eh, AR1
  0001338B  C931004570        mov     AR1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013390  4804              ret
