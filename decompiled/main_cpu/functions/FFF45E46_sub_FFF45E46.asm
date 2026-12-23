; ============================================================================
; Function: sub_FFF45E46
; Address:  0xFFF45E46 - 0xFFF45E52 (size=12 bytes, chunks=1)
; ============================================================================

sub_FFF45E46:
  FFF45E46  FB5260DC0000      mov.l   #byte_DC60, r5  ; XREF OUT: 0x0000DC60:byte_DC60
  FFF45E4C  7C01              btst    #0, r1
  FFF45E4E  FCF052            bmgeu   #4, [r5].b
  FFF45E51  02                rts
