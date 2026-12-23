; ============================================================================
; Function: sub_FFF6D896
; Address:  0xFFF6D896 - 0xFFF6D89D (size=7 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5ECE7 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F234 (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF63618 (sub_FFF6357E) [Code_Near_Call]
; ============================================================================

sub_FFF6D896:
  ; XREF IN: 0xFFF5ECE7(Code_Near_Call), 0xFFF5F234(Code_Near_Call), 0xFFF63618(Code_Near_Call)
  FFF6D896  FB121C260000      mov.l   #byte_261C, r1  ; XREF OUT: 0x0000261C:byte_261C
  FFF6D89C  02                rts
