; ============================================================================
; Function: sub_FFF45347
; Address:  0xFFF45347 - 0xFFF45360 (size=25 bytes, chunks=1)
; ============================================================================

sub_FFF45347:
  FFF45347  FB32F0370000      mov.l   #byte_37F0, r3  ; XREF OUT: 0x000037F0:byte_37F0
  FFF4534D  5F11              movu.w  r1, r1
  FFF4534F  06C431            cmp     [r3].uw, r1
  FFF45352  200D              beq.b   loc_FFF4535F  ; XREF OUT: 0xFFF4535F:loc_FFF4535F
  FFF45354  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF4535A  F15001            bset    #0, 1[r5].b
  FFF4535D  D331              mov.w   r1, [r3]
loc_FFF4535F:
  ; XREF IN: 0xFFF45352(Code_Near_Jump)
  FFF4535F  02                rts
