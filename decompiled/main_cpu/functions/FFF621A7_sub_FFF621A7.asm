; ============================================================================
; Function: sub_FFF621A7
; Address:  0xFFF621A7 - 0xFFF621B1 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65E60 (sub_FFF65DE6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF61E86 (sub_FFF61E86) [Code_Near_Jump]
; ============================================================================

sub_FFF621A7:
  ; XREF IN: 0xFFF65E60(Code_Near_Call)
  FFF621A7  EF23              mov.l   r2, r3
  FFF621A9  6602              mov.l   #0, r2
  FFF621AB  711115            add     #15h, r1, r1
  FFF621AE  38D8FC            bra.w   sub_FFF61E86  ; XREF OUT: 0xFFF61E86:sub_FFF61E86
