; ============================================================================
; Function: sub_FFF45426
; Address:  0xFFF45426 - 0xFFF45434 (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF45426:
  FFF45426  FB52E0DB0000      mov.l   #byte_DBE0, r5  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF4542C  F456              btst    #6, [r5].b
  FFF4542E  FCDB52            scgeu.l r5
  FFF45431  EF51              mov.l   r5, r1
  FFF45433  02                rts
