; ============================================================================
; Function: sub_FFF1AAE9
; Address:  0xFFF1AAE9 - 0xFFF1AAED (size=4 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1AAFA (sub_FFF1AAED) [Code_Near_Call]
;   <- 0xFFF28885 (sub_FFF28862) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Jump]
; ============================================================================

sub_FFF1AAE9:
  ; XREF IN: 0xFFF1AAFA(Code_Near_Call), 0xFFF28885(Code_Near_Call)
  FFF1AAE9  5B22              movu.b  r2, r2
  FFF1AAEB  2E9E              bra.b   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
