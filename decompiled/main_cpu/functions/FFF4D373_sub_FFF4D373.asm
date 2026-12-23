; ============================================================================
; Function: sub_FFF4D373
; Address:  0xFFF4D373 - 0xFFF4D377 (size=4 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF565BC (sub_FFF565B0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59FB1 (sub_FFF59FB1) [Code_Near_Jump]
; ============================================================================

sub_FFF4D373:
  ; XREF IN: 0xFFF565BC(Code_Near_Call)
  FFF4D373  043ECC00          bra.a   sub_FFF59FB1  ; XREF OUT: 0xFFF59FB1:sub_FFF59FB1
