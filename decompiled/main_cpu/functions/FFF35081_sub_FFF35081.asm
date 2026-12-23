; ============================================================================
; Function: sub_FFF35081
; Address:  0xFFF35081 - 0xFFF3508A (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65F0F (sub_FFF65EFC) [Code_Near_Call]
; ============================================================================

sub_FFF35081:
  ; XREF IN: 0xFFF65F0F(Code_Near_Call)
  FFF35081  FB42C2B10000      mov.l   #byte_B1C2, r4  ; XREF OUT: 0x0000B1C2:byte_B1C2
  FFF35087  5841              movu.b  [r4], r1
  FFF35089  02                rts
