; ============================================================================
; Function: sub_FFF452C5
; Address:  0xFFF452C5 - 0xFFF452DF (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF452C5:
  FFF452C5  FB32E0370000      mov.l   #byte_37E0, r3  ; XREF OUT: 0x000037E0:byte_37E0
  FFF452CB  5F11              movu.w  r1, r1
  FFF452CD  06C53103          cmp     6[r3].uw, r1
  FFF452D1  200D              beq.b   loc_FFF452DE  ; XREF OUT: 0xFFF452DE:loc_FFF452DE
  FFF452D3  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF452D9  F15101            bset    #1, 1[r5].b
  FFF452DC  90B9              mov.w   r1, 6[r3]
loc_FFF452DE:
  ; XREF IN: 0xFFF452D1(Code_Near_Jump)
  FFF452DE  02                rts
