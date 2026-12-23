; ============================================================================
; Function: sub_FFF45E2F
; Address:  0xFFF45E2F - 0xFFF45E3D (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF45E2F:
  FFF45E2F  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45E35  F451              btst    #1, [r5].b
  FFF45E37  FCDB52            scgeu.l r5
  FFF45E3A  EF51              mov.l   r5, r1
  FFF45E3C  02                rts
