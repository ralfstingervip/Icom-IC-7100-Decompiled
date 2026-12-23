; ============================================================================
; Function: sub_FFF45394
; Address:  0xFFF45394 - 0xFFF453AE (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF45394:
  FFF45394  FB32F0370000      mov.l   #byte_37F0, r3  ; XREF OUT: 0x000037F0:byte_37F0
  FFF4539A  5F11              movu.w  r1, r1
  FFF4539C  06C53103          cmp     6[r3].uw, r1
  FFF453A0  200D              beq.b   loc_FFF453AD  ; XREF OUT: 0xFFF453AD:loc_FFF453AD
  FFF453A2  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF453A8  F15001            bset    #0, 1[r5].b
  FFF453AB  90B9              mov.w   r1, 6[r3]
loc_FFF453AD:
  ; XREF IN: 0xFFF453A0(Code_Near_Jump)
  FFF453AD  02                rts
