; ============================================================================
; Function: sub_FFF70DDD
; Address:  0xFFF70DDD - 0xFFF70DE3 (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF70BFB (sub_FFF70B3A) [Code_Near_Call]
; ============================================================================

sub_FFF70DDD:
  ; XREF IN: 0xFFF70BFB(Code_Near_Call)
  FFF70DDD  7C61              btst    #6, r1
  FFF70DDF  FCDB11            scne.l  r1
  FFF70DE2  02                rts
