; ============================================================================
; Function: sub_FFF3F686
; Address:  0xFFF3F686 - 0xFFF3F694 (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF3F686:
  FFF3F686  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F68C  F457              btst    #7, [r5].b
  FFF3F68E  FCDB52            scgeu.l r5
  FFF3F691  EF51              mov.l   r5, r1
  FFF3F693  02                rts
