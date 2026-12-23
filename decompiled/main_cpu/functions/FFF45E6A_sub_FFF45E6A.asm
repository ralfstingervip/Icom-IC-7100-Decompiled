; ============================================================================
; Function: sub_FFF45E6A
; Address:  0xFFF45E6A - 0xFFF45E76 (size=12 bytes, chunks=1)
; ============================================================================

sub_FFF45E6A:
  FFF45E6A  FB5260DC0000      mov.l   #byte_DC60, r5  ; XREF OUT: 0x0000DC60:byte_DC60
  FFF45E70  7C01              btst    #0, r1
  FFF45E72  FCE452            bmgeu   #1, [r5].b
  FFF45E75  02                rts
