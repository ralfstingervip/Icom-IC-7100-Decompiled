; ============================================================================
; Function: sub_FFF53106
; Address:  0xFFF53106 - 0xFFF5310F (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF530AC (sub_FFF37B54) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF53198 (sub_FFF53198) [Code_Near_Call]
; ============================================================================

sub_FFF53106:
  ; XREF IN: 0xFFF530AC(Code_Near_Call)
  FFF53106  399200            bsr.w   sub_FFF53198  ; XREF OUT: 0xFFF53198:sub_FFF53198
  FFF53109  6101              cmp     #0, r1
  FFF5310B  FCDB11            scne.l  r1
  FFF5310E  02                rts
