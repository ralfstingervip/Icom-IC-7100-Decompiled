; ============================================================================
; Function: sub_FFF559A9
; Address:  0xFFF559A9 - 0xFFF559B2 (size=9 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF30F18 (sub_FFF30F0D) [Code_Near_Call]
;   <- 0xFFF31143 (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF34887 (sub_FFF34866) [Code_Near_Call]
;   <- 0xFFF34945 (sub_FFF34916) [Code_Near_Call]
;   <- 0xFFF3B2E8 (sub_FFF3B2CC) [Code_Near_Call]
; ============================================================================

sub_FFF559A9:
  ; XREF IN: 0xFFF30F18(Code_Near_Call), 0xFFF31143(Code_Near_Call), 0xFFF34887(Code_Near_Call), 0xFFF34945(Code_Near_Call), 0xFFF3B2E8(Code_Near_Call)
  FFF559A9  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF559AF  B0C1              movu.b  2[r4], r1
  FFF559B1  02                rts
