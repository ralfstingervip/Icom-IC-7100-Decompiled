; ============================================================================
; Function: sub_FFF45360
; Address:  0xFFF45360 - 0xFFF4537A (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF45360:
  FFF45360  FB32F0370000      mov.l   #byte_37F0, r3  ; XREF OUT: 0x000037F0:byte_37F0
  FFF45366  5F11              movu.w  r1, r1
  FFF45368  06C53101          cmp     2[r3].uw, r1
  FFF4536C  200D              beq.b   loc_FFF45379  ; XREF OUT: 0xFFF45379:loc_FFF45379
  FFF4536E  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45374  F15001            bset    #0, 1[r5].b
  FFF45377  9039              mov.w   r1, 2[r3]
loc_FFF45379:
  ; XREF IN: 0xFFF4536C(Code_Near_Jump)
  FFF45379  02                rts
