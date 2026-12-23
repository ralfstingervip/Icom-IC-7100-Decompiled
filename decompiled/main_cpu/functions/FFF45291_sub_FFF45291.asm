; ============================================================================
; Function: sub_FFF45291
; Address:  0xFFF45291 - 0xFFF452AB (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF45291:
  FFF45291  FB32E0370000      mov.l   #byte_37E0, r3  ; XREF OUT: 0x000037E0:byte_37E0
  FFF45297  5F11              movu.w  r1, r1
  FFF45299  06C53101          cmp     2[r3].uw, r1
  FFF4529D  200D              beq.b   loc_FFF452AA  ; XREF OUT: 0xFFF452AA:loc_FFF452AA
  FFF4529F  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF452A5  F15101            bset    #1, 1[r5].b
  FFF452A8  9039              mov.w   r1, 2[r3]
loc_FFF452AA:
  ; XREF IN: 0xFFF4529D(Code_Near_Jump)
  FFF452AA  02                rts
