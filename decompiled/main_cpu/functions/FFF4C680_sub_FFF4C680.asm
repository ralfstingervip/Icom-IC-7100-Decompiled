; ============================================================================
; Function: sub_FFF4C680
; Address:  0xFFF4C680 - 0xFFF4C682 (size=2 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4C684 (sub_FFF4C682) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4C69E (sub_FFF4C69E) [Code_Near_Jump]
; ============================================================================

sub_FFF4C680:
  ; XREF IN: 0xFFF4C684(Code_Near_Call)
  FFF4C680  2E1E              bra.b   sub_FFF4C69E  ; XREF OUT: 0xFFF4C69E:sub_FFF4C69E
