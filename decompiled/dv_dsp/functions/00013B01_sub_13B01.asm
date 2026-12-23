; ============================================================================
; Function: sub_13B01
; Address:  0x00013B01 - 0x00013B17 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x00015B75 (sub_15A70) [Code_Near_Call]
; ============================================================================

sub_13B01:
  ; XREF IN: 0x00015B75(Code_Near_Call)
  00013B01  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00013B07  C475              mov     T0, *(AR3-T1)
  00013B09  A96D066E          mov     *AR3(#66Eh), AR1
  00013B0D  EC0690            bset    @3, AR1
  00013B10  C931004570        mov     AR1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013B15  4804              ret
