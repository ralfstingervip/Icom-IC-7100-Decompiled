; ============================================================================
; Function: sub_FFF3EFF7
; Address:  0xFFF3EFF7 - 0xFFF3EFFB (size=4 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EA98 (sub_FFF3EA31) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4CAAB (sub_FFF4CAAB) [Code_Near_Jump]
; ============================================================================

sub_FFF3EFF7:
  ; XREF IN: 0xFFF3EA98(Code_Near_Call)
  FFF3EFF7  04B4DA00          bra.a   sub_FFF4CAAB  ; XREF OUT: 0xFFF4CAAB:sub_FFF4CAAB
