; ============================================================================
; Function: sub_FFF6F30A
; Address:  0xFFF6F30A - 0xFFF6F322 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6F2BD (sub_FFF6F2B1) [Code_Near_Call]
;   <- 0xFFF6F2E4 (sub_FFF6F2CF) [Code_Near_Call]
; ============================================================================

sub_FFF6F30A:
  ; XREF IN: 0xFFF6F2BD(Code_Near_Call), 0xFFF6F2E4(Code_Near_Call)
  FFF6F30A  FB4287270100      mov.l   #byte_12787, r4  ; XREF OUT: 0x00012787:byte_12787
  FFF6F310  FB52A4270000      mov.l   #byte_27A4, r5  ; XREF OUT: 0x000027A4:byte_27A4
  FFF6F316  C14504            mov.b   4[r4], [r5]
  FFF6F319  C5450501          mov.b   5[r4], 1[r5]
  FFF6F31D  C5450602          mov.b   6[r4], 2[r5]
  FFF6F321  02                rts
