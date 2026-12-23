; ============================================================================
; Function: sub_FFF2C2CD
; Address:  0xFFF2C2CD - 0xFFF2C2D2 (size=5 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2C1DF (sub_FFF2C1DF) [Code_Near_Jump]
; ============================================================================

sub_FFF2C2CD:
  FFF2C2CD  5B11              movu.b  r1, r1
  FFF2C2CF  3810FF            bra.w   sub_FFF2C1DF  ; XREF OUT: 0xFFF2C1DF:sub_FFF2C1DF
