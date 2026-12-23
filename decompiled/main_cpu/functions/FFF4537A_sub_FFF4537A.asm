; ============================================================================
; Function: sub_FFF4537A
; Address:  0xFFF4537A - 0xFFF45394 (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF4537A:
  FFF4537A  FB32F0370000      mov.l   #byte_37F0, r3  ; XREF OUT: 0x000037F0:byte_37F0
  FFF45380  5F11              movu.w  r1, r1
  FFF45382  06C53102          cmp     4[r3].uw, r1
  FFF45386  200D              beq.b   loc_FFF45393  ; XREF OUT: 0xFFF45393:loc_FFF45393
  FFF45388  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF4538E  F15001            bset    #0, 1[r5].b
  FFF45391  90B1              mov.w   r1, 4[r3]
loc_FFF45393:
  ; XREF IN: 0xFFF45386(Code_Near_Jump)
  FFF45393  02                rts
