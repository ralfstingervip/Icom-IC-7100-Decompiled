; ============================================================================
; Function: sub_1339B
; Address:  0x0001339B - 0x000133B3 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0x000136AF (sub_133B3) [Code_Near_Call]
;   <- 0x00014E4A (sub_14CF8) [Code_Near_Call]
; ============================================================================

sub_1339B:
  ; XREF IN: 0x000136AF(Code_Near_Call), 0x00014E4A(Code_Near_Call)
  0001339B  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  000133A1  F461FFBF          and     #0FFBFh, *AR3
  000133A5  A96D066E          mov     *AR3(#66Eh), AR1
  000133A9  EC0290            bset    @1, AR1
  000133AC  C931004570        mov     AR1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  000133B1  4804              ret
