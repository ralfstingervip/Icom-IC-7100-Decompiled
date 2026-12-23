; ============================================================================
; Function: sub_FFF14302
; Address:  0xFFF14302 - 0xFFF14307 (size=5 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3925D (sub_FFF3925D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF13F93 (sub_FFF13F93) [Code_Near_Jump]
; ============================================================================

sub_FFF14302:
  ; XREF IN: 0xFFF3925D(Code_Near_Call)
  FFF14302  6601              mov.l   #0, r1
  FFF14304  388FFC            bra.w   sub_FFF13F93  ; XREF OUT: 0xFFF13F93:sub_FFF13F93
