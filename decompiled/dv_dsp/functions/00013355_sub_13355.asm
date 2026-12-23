; ============================================================================
; Function: sub_13355
; Address:  0x00013355 - 0x0001336D (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0x00013538 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_13355:
  ; XREF IN: 0x00013538(Code_Near_Call)
  00013355  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  0001335B  F5610040          or      #40h, *AR3
  0001335F  A96D066E          mov     *AR3(#66Eh), AR1
  00013363  EC0290            bset    @1, AR1
  00013366  C931004570        mov     AR1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  0001336B  4804              ret
