; ============================================================================
; Function: sub_FFF450E9
; Address:  0xFFF450E9 - 0xFFF450FE (size=21 bytes, chunks=1)
; ============================================================================

sub_FFF450E9:
  FFF450E9  EF12              mov.l   r1, r2
  FFF450EB  FB1295DC0000      mov.l   #byte_DC95, r1  ; XREF OUT: 0x0000DC95:byte_DC95
  FFF450F1  6663              mov.l   #6, r3
  FFF450F3  7F8F              smovf
  FFF450F5  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF450FB  F050              bset    #0, [r5].b
  FFF450FD  02                rts
