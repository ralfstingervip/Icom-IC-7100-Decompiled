; ============================================================================
; Function: sub_FFF4532D
; Address:  0xFFF4532D - 0xFFF45347 (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF4532D:
  FFF4532D  FB32E0370000      mov.l   #byte_37E0, r3  ; XREF OUT: 0x000037E0:byte_37E0
  FFF45333  5F11              movu.w  r1, r1
  FFF45335  06C53107          cmp     0Eh[r3].uw, r1
  FFF45339  200D              beq.b   loc_FFF45346  ; XREF OUT: 0xFFF45346:loc_FFF45346
  FFF4533B  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45341  F15101            bset    #1, 1[r5].b
  FFF45344  91B9              mov.w   r1, 0Eh[r3]
loc_FFF45346:
  ; XREF IN: 0xFFF45339(Code_Near_Jump)
  FFF45346  02                rts
