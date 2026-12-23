; ============================================================================
; Function: sub_FFF4D5B8
; Address:  0xFFF4D5B8 - 0xFFF4D5BC (size=4 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4CDB3 (sub_FFF4CD86) [Code_Near_Call]
;   <- 0xFFF4CE8F (sub_FFF4CE38) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F76A (sub_FFF4F76A) [Code_Near_Jump]
; ============================================================================

sub_FFF4D5B8:
  ; XREF IN: 0xFFF4CDB3(Code_Near_Call), 0xFFF4CE8F(Code_Near_Call)
  FFF4D5B8  04B22100          bra.a   sub_FFF4F76A  ; XREF OUT: 0xFFF4F76A:sub_FFF4F76A
