; ============================================================================
; Function: sub_FFF17B29
; Address:  0xFFF17B29 - 0xFFF17B3D (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF17BFE (sub_FFF17B95) [Code_Near_Call]
; ============================================================================

sub_FFF17B29:
  ; XREF IN: 0xFFF17BFE(Code_Near_Call)
  FFF17B29  FB32FAC30000      mov.l   #byte_C3FA, r3  ; XREF OUT: 0x0000C3FA:byte_C3FA
  FFF17B2F  5C34              movu.w  [r3], r4
  FFF17B31  6214              add     #1, r4
  FFF17B33  5F45              movu.w  r4, r5
  FFF17B35  FD78550F27        min     #270Fh, r5
  FFF17B3A  D335              mov.w   r5, [r3]
  FFF17B3C  02                rts
