; ============================================================================
; Function: sub_FFF4C9C2
; Address:  0xFFF4C9C2 - 0xFFF4C9CA (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF56FE3 (sub_FFF56FD5) [Code_Near_Call]
; ============================================================================

sub_FFF4C9C2:
  ; XREF IN: 0xFFF56FE3(Code_Near_Call)
  FFF4C9C2  F8190002          mov.w   #200h, [r1]
  FFF4C9C6  3C1200            mov.b   #0, 2[r1]
  FFF4C9C9  02                rts
