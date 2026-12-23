; ============================================================================
; Function: sub_FFF591FD
; Address:  0xFFF591FD - 0xFFF59206 (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF50937 (sub_FFF50928) [Code_Near_Call]
;   <- 0xFFF5157F (sub_FFF5154E) [Code_Near_Call]
;   <- 0xFFF524BD (sub_FFF52433) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF591D5 (sub_FFF591D5) [Code_Near_Call]
; ============================================================================

sub_FFF591FD:
  ; XREF IN: 0xFFF50937(Code_Near_Call), 0xFFF5157F(Code_Near_Call), 0xFFF524BD(Code_Near_Call)
  FFF591FD  39D8FF            bsr.w   sub_FFF591D5  ; XREF OUT: 0xFFF591D5:sub_FFF591D5
  FFF59200  6151              cmp     #5, r1
  FFF59202  FCDB11            scne.l  r1
  FFF59205  02                rts
