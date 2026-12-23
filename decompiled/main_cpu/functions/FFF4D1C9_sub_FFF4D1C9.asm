; ============================================================================
; Function: sub_FFF4D1C9
; Address:  0xFFF4D1C9 - 0xFFF4D1CF (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4C7D9 (sub_FFF4C771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58E5C (sub_FFF58E4E) [Code_Near_Jump]
; ============================================================================

sub_FFF4D1C9:
  ; XREF IN: 0xFFF4C7D9(Code_Near_Call)
  FFF4D1C9  5F22              movu.w  r2, r2
  FFF4D1CB  0491BC00          bra.a   loc_FFF58E5C  ; XREF OUT: 0xFFF58E5C:loc_FFF58E5C
