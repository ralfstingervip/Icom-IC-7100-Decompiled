; ============================================================================
; Function: sub_FFF7A9C4
; Address:  0xFFF7A9C4 - 0xFFF7A9D7 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF7A9AC (sub_FFF7A9AC) [Code_Near_Jump]
; ============================================================================

sub_FFF7A9C4:
  FFF7A9C4  FB52002C0000      mov.l   #byte_2C00, r5  ; XREF OUT: 0x00002C00:byte_2C00
  FFF7A9CA  FB42042C0000      mov.l   #byte_2C04, r4  ; XREF OUT: 0x00002C04:byte_2C04
  FFF7A9D0  E351              mov.l   r1, [r5]
  FFF7A9D2  F846FF            mov.l   #-1, [r4]
  FFF7A9D5  2ED7              bra.b   sub_FFF7A9AC  ; XREF OUT: 0xFFF7A9AC:sub_FFF7A9AC
