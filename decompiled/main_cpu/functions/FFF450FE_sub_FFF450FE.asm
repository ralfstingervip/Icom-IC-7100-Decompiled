; ============================================================================
; Function: sub_FFF450FE
; Address:  0xFFF450FE - 0xFFF4510C (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF450FE:
  FFF450FE  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45104  F450              btst    #0, [r5].b
  FFF45106  FCDB52            scgeu.l r5
  FFF45109  EF51              mov.l   r5, r1
  FFF4510B  02                rts
