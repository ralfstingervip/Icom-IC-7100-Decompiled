; ============================================================================
; Function: sub_FFF452DF
; Address:  0xFFF452DF - 0xFFF452F9 (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF452DF:
  FFF452DF  FB32E0370000      mov.l   #byte_37E0, r3  ; XREF OUT: 0x000037E0:byte_37E0
  FFF452E5  5F11              movu.w  r1, r1
  FFF452E7  06C53104          cmp     8[r3].uw, r1
  FFF452EB  200D              beq.b   loc_FFF452F8  ; XREF OUT: 0xFFF452F8:loc_FFF452F8
  FFF452ED  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF452F3  F15101            bset    #1, 1[r5].b
  FFF452F6  9131              mov.w   r1, 8[r3]
loc_FFF452F8:
  ; XREF IN: 0xFFF452EB(Code_Near_Jump)
  FFF452F8  02                rts
