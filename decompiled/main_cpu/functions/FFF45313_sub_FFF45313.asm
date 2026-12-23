; ============================================================================
; Function: sub_FFF45313
; Address:  0xFFF45313 - 0xFFF4532D (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF45313:
  FFF45313  FB32E0370000      mov.l   #byte_37E0, r3  ; XREF OUT: 0x000037E0:byte_37E0
  FFF45319  5F11              movu.w  r1, r1
  FFF4531B  06C53106          cmp     0Ch[r3].uw, r1
  FFF4531F  200D              beq.b   loc_FFF4532C  ; XREF OUT: 0xFFF4532C:loc_FFF4532C
  FFF45321  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45327  F15101            bset    #1, 1[r5].b
  FFF4532A  91B1              mov.w   r1, 0Ch[r3]
loc_FFF4532C:
  ; XREF IN: 0xFFF4531F(Code_Near_Jump)
  FFF4532C  02                rts
