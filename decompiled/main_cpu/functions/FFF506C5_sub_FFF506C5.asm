; ============================================================================
; Function: sub_FFF506C5
; Address:  0xFFF506C5 - 0xFFF506CC (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BBA2 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF58C34 (sub_FFF58C34) [Code_Near_Call]
;   -> 0xFFF5097B (sub_FFF5097B) [Code_Near_Jump]
; ============================================================================

sub_FFF506C5:
  ; XREF IN: 0xFFF1BBA2(Code_Near_Call)
  FFF506C5  056F8500          bsr.a   sub_FFF58C34  ; XREF OUT: 0xFFF58C34:sub_FFF58C34
  FFF506C9  38B202            bra.w   sub_FFF5097B  ; XREF OUT: 0xFFF5097B:sub_FFF5097B
