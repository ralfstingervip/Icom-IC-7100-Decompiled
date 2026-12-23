; ============================================================================
; Function: sub_FFF45E52
; Address:  0xFFF45E52 - 0xFFF45E5E (size=12 bytes, chunks=1)
; ============================================================================

sub_FFF45E52:
  FFF45E52  FB5260DC0000      mov.l   #byte_DC60, r5  ; XREF OUT: 0x0000DC60:byte_DC60
  FFF45E58  7C01              btst    #0, r1
  FFF45E5A  FCEC52            bmgeu   #3, [r5].b
  FFF45E5D  02                rts
