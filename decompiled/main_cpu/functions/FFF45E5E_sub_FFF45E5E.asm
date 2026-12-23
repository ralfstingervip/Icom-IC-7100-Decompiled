; ============================================================================
; Function: sub_FFF45E5E
; Address:  0xFFF45E5E - 0xFFF45E6A (size=12 bytes, chunks=1)
; ============================================================================

sub_FFF45E5E:
  FFF45E5E  FB5260DC0000      mov.l   #byte_DC60, r5  ; XREF OUT: 0x0000DC60:byte_DC60
  FFF45E64  7C01              btst    #0, r1
  FFF45E66  FCE852            bmgeu   #2, [r5].b
  FFF45E69  02                rts
