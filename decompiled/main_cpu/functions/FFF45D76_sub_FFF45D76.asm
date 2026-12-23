; ============================================================================
; Function: sub_FFF45D76
; Address:  0xFFF45D76 - 0xFFF45D84 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF50585 (sub_FFF50579) [Code_Near_Call]
; ============================================================================

sub_FFF45D76:
  ; XREF IN: 0xFFF50585(Code_Near_Call)
  FFF45D76  FB5265DC0000      mov.l   #byte_DC65, r5  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF45D7C  F450              btst    #0, [r5].b
  FFF45D7E  FCDB52            scgeu.l r5
  FFF45D81  EF51              mov.l   r5, r1
  FFF45D83  02                rts
