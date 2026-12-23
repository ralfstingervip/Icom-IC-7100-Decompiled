; ============================================================================
; Function: sub_FFF58C80
; Address:  0xFFF58C80 - 0xFFF58C82 (size=2 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3A788 (sub_FFF3A786) [Code_Near_Call]
;   <- 0xFFF4CB62 (sub_FFF4CB5E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Jump]
; ============================================================================

sub_FFF58C80:
  ; XREF IN: 0xFFF3A788(Code_Near_Call), 0xFFF4CB62(Code_Near_Call)
  FFF58C80  2ED3              bra.b   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
