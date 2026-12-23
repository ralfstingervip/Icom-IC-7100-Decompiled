; ============================================================================
; Function: sub_FFF04A01
; Address:  0xFFF04A01 - 0xFFF04A0A (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF19471 (sub_FFF193E0) [Code_Near_Call]
; ============================================================================

sub_FFF04A01:
  ; XREF IN: 0xFFF19471(Code_Near_Call)
  FFF04A01  FB42FA880000      mov.l   #byte_88FA, r4  ; XREF OUT: 0x000088FA:byte_88FA
  FFF04A07  5841              movu.b  [r4], r1
  FFF04A09  02                rts
