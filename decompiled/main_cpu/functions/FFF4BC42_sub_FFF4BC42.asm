; ============================================================================
; Function: sub_FFF4BC42
; Address:  0xFFF4BC42 - 0xFFF4BC48 (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B400 (sub_FFF3B3EA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4C9CA (sub_FFF4C9CA) [Code_Near_Jump]
; ============================================================================

sub_FFF4BC42:
  ; XREF IN: 0xFFF3B400(Code_Near_Call)
  FFF4BC42  6601              mov.l   #0, r1
  FFF4BC44  04860D00          bra.a   sub_FFF4C9CA  ; XREF OUT: 0xFFF4C9CA:sub_FFF4C9CA
