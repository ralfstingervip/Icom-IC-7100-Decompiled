; ============================================================================
; Function: sub_FFF4D7AF
; Address:  0xFFF4D7AF - 0xFFF4D7B3 (size=4 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF262E9 (sub_FFF261D8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5741D (sub_FFF5741D) [Code_Near_Jump]
; ============================================================================

sub_FFF4D7AF:
  ; XREF IN: 0xFFF262E9(Code_Near_Call)
  FFF4D7AF  046E9C00          bra.a   sub_FFF5741D  ; XREF OUT: 0xFFF5741D:sub_FFF5741D
