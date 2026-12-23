; ============================================================================
; Function: sub_FFF452F9
; Address:  0xFFF452F9 - 0xFFF45313 (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF452F9:
  FFF452F9  FB32E0370000      mov.l   #byte_37E0, r3  ; XREF OUT: 0x000037E0:byte_37E0
  FFF452FF  5F11              movu.w  r1, r1
  FFF45301  06C53105          cmp     0Ah[r3].uw, r1
  FFF45305  200D              beq.b   loc_FFF45312  ; XREF OUT: 0xFFF45312:loc_FFF45312
  FFF45307  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF4530D  F15101            bset    #1, 1[r5].b
  FFF45310  9139              mov.w   r1, 0Ah[r3]
loc_FFF45312:
  ; XREF IN: 0xFFF45305(Code_Near_Jump)
  FFF45312  02                rts
