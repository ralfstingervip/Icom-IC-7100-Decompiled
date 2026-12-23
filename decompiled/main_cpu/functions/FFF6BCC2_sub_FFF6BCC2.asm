; ============================================================================
; Function: sub_FFF6BCC2
; Address:  0xFFF6BCC2 - 0xFFF6BCC6 (size=4 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF69C8B (sub_FFF69C7D) [Code_Near_Call]
;   <- 0xFFF6B20B (sub_FFF6B1BC) [Code_Near_Call]
;   <- 0xFFF6BC2D (sub_FFF6BC1D) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF661B5 (sub_FFF661B5) [Code_Near_Jump]
; ============================================================================

sub_FFF6BCC2:
  ; XREF IN: 0xFFF69C8B(Code_Near_Call), 0xFFF6B20B(Code_Near_Call), 0xFFF6BC2D(Code_Near_Jump)
  FFF6BCC2  04F3A4FF          bra.a   sub_FFF661B5  ; XREF OUT: 0xFFF661B5:sub_FFF661B5
