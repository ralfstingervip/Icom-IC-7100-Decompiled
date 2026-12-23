; ============================================================================
; Function: sub_FFF5595C
; Address:  0xFFF5595C - 0xFFF55965 (size=9 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF30F12 (sub_FFF30F0D) [Code_Near_Call]
;   <- 0xFFF3113D (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF318F4 (sub_FFF318D0) [Code_Near_Call]
;   <- 0xFFF3190E (sub_FFF318D0) [Code_Near_Call]
;   <- 0xFFF34879 (sub_FFF34866) [Code_Near_Call]
;   <- 0xFFF34881 (sub_FFF34866) [Code_Near_Call]
;   <- 0xFFF3493F (sub_FFF34916) [Code_Near_Call]
;   <- 0xFFF3B291 (sub_FFF3B27E) [Code_Near_Call]
; ============================================================================

sub_FFF5595C:
  ; XREF IN: 0xFFF30F12(Code_Near_Call), 0xFFF3113D(Code_Near_Call), 0xFFF318F4(Code_Near_Call), 0xFFF3190E(Code_Near_Call), 0xFFF34879(Code_Near_Call), 0xFFF34881(Code_Near_Call), 0xFFF3493F(Code_Near_Call), 0xFFF3B291(Code_Near_Call)
  FFF5595C  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55962  B049              movu.b  1[r4], r1
  FFF55964  02                rts
