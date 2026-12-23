; ============================================================================
; Function: sub_FFF4D234
; Address:  0xFFF4D234 - 0xFFF4D23C (size=8 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF59960 (sub_FFF59960) [Code_Near_Jump]
; ============================================================================

sub_FFF4D234:
  FFF4D234  6632              mov.l   #3, r2
  FFF4D236  5B11              movu.b  r1, r1
  FFF4D238  0428C700          bra.a   sub_FFF59960  ; XREF OUT: 0xFFF59960:sub_FFF59960
