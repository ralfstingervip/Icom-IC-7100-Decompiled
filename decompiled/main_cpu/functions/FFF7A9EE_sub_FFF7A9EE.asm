; ============================================================================
; Function: sub_FFF7A9EE
; Address:  0xFFF7A9EE - 0xFFF7A9FF (size=17 bytes, chunks=1)
; ============================================================================

sub_FFF7A9EE:
  FFF7A9EE  FB42002C0000      mov.l   #byte_2C00, r4  ; XREF OUT: 0x00002C00:byte_2C00
  FFF7A9F4  E041              mov.l   [r4], [r1]
  FFF7A9F6  FB42082C0000      mov.l   #byte_2C08, r4  ; XREF OUT: 0x00002C08:byte_2C08
  FFF7A9FC  E042              mov.l   [r4], [r2]
  FFF7A9FE  02                rts
