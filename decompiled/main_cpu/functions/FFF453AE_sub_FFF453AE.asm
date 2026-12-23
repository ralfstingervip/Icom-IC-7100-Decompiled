; ============================================================================
; Function: sub_FFF453AE
; Address:  0xFFF453AE - 0xFFF453C8 (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF453AE:
  FFF453AE  FB32F0370000      mov.l   #byte_37F0, r3  ; XREF OUT: 0x000037F0:byte_37F0
  FFF453B4  5F11              movu.w  r1, r1
  FFF453B6  06C53104          cmp     8[r3].uw, r1
  FFF453BA  200D              beq.b   loc_FFF453C7  ; XREF OUT: 0xFFF453C7:loc_FFF453C7
  FFF453BC  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF453C2  F15001            bset    #0, 1[r5].b
  FFF453C5  9131              mov.w   r1, 8[r3]
loc_FFF453C7:
  ; XREF IN: 0xFFF453BA(Code_Near_Jump)
  FFF453C7  02                rts
