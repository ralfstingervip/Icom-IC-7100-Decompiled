; ============================================================================
; Function: sub_FFF464A7
; Address:  0xFFF464A7 - 0xFFF464B5 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DD36 (sub_FFF4DD34) [Code_Near_Call]
; ============================================================================

sub_FFF464A7:
  ; XREF IN: 0xFFF4DD36(Code_Near_Call)
  FFF464A7  FB52B9DC0000      mov.l   #byte_DCB9, r5  ; XREF OUT: 0x0000DCB9:byte_DCB9
  FFF464AD  F456              btst    #6, [r5].b
  FFF464AF  FCDB52            scgeu.l r5
  FFF464B2  EF51              mov.l   r5, r1
  FFF464B4  02                rts
