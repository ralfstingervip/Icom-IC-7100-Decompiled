; ============================================================================
; Function: sub_FFF4D220
; Address:  0xFFF4D220 - 0xFFF4D226 (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CC93 (sub_FFF4CC86) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57429 (sub_FFF57429) [Code_Near_Jump]
; ============================================================================

sub_FFF4D220:
  ; XREF IN: 0xFFF4CC93(Code_Near_Call)
  FFF4D220  5B11              movu.b  r1, r1
  FFF4D222  0407A200          bra.a   sub_FFF57429  ; XREF OUT: 0xFFF57429:sub_FFF57429
