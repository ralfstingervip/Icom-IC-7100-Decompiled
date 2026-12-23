; ============================================================================
; Function: sub_FFF5DB71
; Address:  0xFFF5DB71 - 0xFFF5DB77 (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5E920 (sub_FFF5E91A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0068C (sub_FFF0068C) [Code_Near_Jump]
; ============================================================================

sub_FFF5DB71:
  ; XREF IN: 0xFFF5E920(Code_Near_Call)
  FFF5DB71  6671              mov.l   #7, r1
  FFF5DB73  04192BFA          bra.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
