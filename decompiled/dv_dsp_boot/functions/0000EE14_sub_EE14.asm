; ============================================================================
; Function: sub_EE14
; Address:  0x0000EE14 - 0x0000EE2A (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x0000EA2F (sub_EA2B) [Code_Near_Call]
; ============================================================================

sub_EE14:
  ; XREF IN: 0x0000EA2F(Code_Near_Call)
  0000EE14  A931002803        mov     *(#word_5006), AR1  ; XREF OUT: 0x00005006:word_5006
  0000EE19  AA31002802        mov     *(#word_5004), AR2  ; XREF OUT: 0x00005004:word_5004
  0000EE1E  3C04              mov     #0, T0
  0000EE20  12A094            cmpu    AR2 == AR1, TC1
  0000EE23  21                || nop
  0000EE24  3C14              mov     #1, T0
  0000EE26  9EF4              xccpart !TC1
  0000EE28  4804              ret
