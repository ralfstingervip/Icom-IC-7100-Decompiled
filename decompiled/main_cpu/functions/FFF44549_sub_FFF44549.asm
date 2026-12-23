; ============================================================================
; Function: sub_FFF44549
; Address:  0xFFF44549 - 0xFFF44557 (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF44549:
  FFF44549  FB5283DB0000      mov.l   #byte_DB83, r5  ; XREF OUT: 0x0000DB83:byte_DB83
  FFF4454F  F453              btst    #3, [r5].b
  FFF44551  FCDB52            scgeu.l r5
  FFF44554  EF51              mov.l   r5, r1
  FFF44556  02                rts
