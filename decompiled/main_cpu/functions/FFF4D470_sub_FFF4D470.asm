; ============================================================================
; Function: sub_FFF4D470
; Address:  0xFFF4D470 - 0xFFF4D474 (size=4 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5318B (sub_FFF53180) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5A84E (sub_FFF5A84E) [Code_Near_Jump]
; ============================================================================

sub_FFF4D470:
  ; XREF IN: 0xFFF5318B(Code_Near_Call)
  FFF4D470  04DED300          bra.a   sub_FFF5A84E  ; XREF OUT: 0xFFF5A84E:sub_FFF5A84E
