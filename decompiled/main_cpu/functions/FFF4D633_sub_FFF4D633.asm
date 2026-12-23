; ============================================================================
; Function: sub_FFF4D633
; Address:  0xFFF4D633 - 0xFFF4D63D (size=10 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF1BB9A (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF21B2D (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF21BB1 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF39DB8 (sub_FFF39D9D) [Code_Near_Call]
;   <- 0xFFF41BCC (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF4D671 (sub_FFF4D63D) [Code_Near_Call]
;   <- 0xFFF4D680 (sub_FFF4D63D) [Code_Near_Jump]
; ============================================================================

sub_FFF4D633:
  ; XREF IN: 0xFFF1BB9A(Code_Near_Call), 0xFFF21B2D(Code_Near_Call), 0xFFF21BB1(Code_Near_Call), 0xFFF39DB8(Code_Near_Call), 0xFFF41BCC(Code_Near_Call), 0xFFF4D671(Code_Near_Call), 0xFFF4D680(Code_Near_Jump)
  FFF4D633  FB42D6E60000      mov.l   #byte_E6D6, r4  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4D639  F84500            mov.w   #0, [r4]
  FFF4D63C  02                rts
