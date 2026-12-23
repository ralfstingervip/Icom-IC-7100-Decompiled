; ============================================================================
; Function: sub_FFF45278
; Address:  0xFFF45278 - 0xFFF45291 (size=25 bytes, chunks=1)
; ============================================================================

sub_FFF45278:
  FFF45278  FB32E0370000      mov.l   #byte_37E0, r3  ; XREF OUT: 0x000037E0:byte_37E0
  FFF4527E  5F11              movu.w  r1, r1
  FFF45280  06C431            cmp     [r3].uw, r1
  FFF45283  200D              beq.b   loc_FFF45290  ; XREF OUT: 0xFFF45290:loc_FFF45290
  FFF45285  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF4528B  F15101            bset    #1, 1[r5].b
  FFF4528E  D331              mov.w   r1, [r3]
loc_FFF45290:
  ; XREF IN: 0xFFF45283(Code_Near_Jump)
  FFF45290  02                rts
