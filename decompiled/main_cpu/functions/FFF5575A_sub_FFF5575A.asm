; ============================================================================
; Function: sub_FFF5575A
; Address:  0xFFF5575A - 0xFFF5575D (size=3 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B337 (sub_FFF3B325) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF55D02 (sub_FFF55D02) [Code_Near_Jump]
; ============================================================================

sub_FFF5575A:
  ; XREF IN: 0xFFF3B337(Code_Near_Call)
  FFF5575A  38A805            bra.w   sub_FFF55D02  ; XREF OUT: 0xFFF55D02:sub_FFF55D02
