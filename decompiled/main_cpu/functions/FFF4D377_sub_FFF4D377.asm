; ============================================================================
; Function: sub_FFF4D377
; Address:  0xFFF4D377 - 0xFFF4D37B (size=4 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4CFC9 (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4D022 (sub_FFF4CFF7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF571A2 (sub_FFF571A2) [Code_Near_Jump]
; ============================================================================

sub_FFF4D377:
  ; XREF IN: 0xFFF4CFC9(Code_Near_Call), 0xFFF4D022(Code_Near_Call)
  FFF4D377  042B9E00          bra.a   sub_FFF571A2  ; XREF OUT: 0xFFF571A2:sub_FFF571A2
