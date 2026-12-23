; ============================================================================
; Function: sub_FFF4D80E
; Address:  0xFFF4D80E - 0xFFF4D812 (size=4 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CC5C (sub_FFF4CC5A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5726A (sub_FFF5726A) [Code_Near_Jump]
; ============================================================================

sub_FFF4D80E:
  ; XREF IN: 0xFFF4CC5C(Code_Near_Call)
  FFF4D80E  045C9A00          bra.a   sub_FFF5726A  ; XREF OUT: 0xFFF5726A:sub_FFF5726A
