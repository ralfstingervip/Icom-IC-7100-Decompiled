; ============================================================================
; Function: sub_FFF559A0
; Address:  0xFFF559A0 - 0xFFF559A9 (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2B733 (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B998 (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF3B2DD (sub_FFF3B2CC) [Code_Near_Call]
; ============================================================================

sub_FFF559A0:
  ; XREF IN: 0xFFF2B733(Code_Near_Call), 0xFFF2B998(Code_Near_Call), 0xFFF3B2DD(Code_Near_Call)
  FFF559A0  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF559A6  B141              movu.b  4[r4], r1
  FFF559A8  02                rts
