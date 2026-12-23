; ============================================================================
; Function: sub_FFF4D0D3
; Address:  0xFFF4D0D3 - 0xFFF4D0D7 (size=4 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B7BB (sub_FFF3B7AF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF571D3 (sub_FFF571D3) [Code_Near_Jump]
; ============================================================================

sub_FFF4D0D3:
  ; XREF IN: 0xFFF3B7BB(Code_Near_Call)
  FFF4D0D3  0400A100          bra.a   sub_FFF571D3  ; XREF OUT: 0xFFF571D3:sub_FFF571D3
