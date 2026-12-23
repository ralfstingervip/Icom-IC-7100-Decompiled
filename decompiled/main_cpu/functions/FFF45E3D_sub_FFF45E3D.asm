; ============================================================================
; Function: sub_FFF45E3D
; Address:  0xFFF45E3D - 0xFFF45E46 (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF45E3D:
  FFF45E3D  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45E43  F059              bclr    #1, [r5].b
  FFF45E45  02                rts
