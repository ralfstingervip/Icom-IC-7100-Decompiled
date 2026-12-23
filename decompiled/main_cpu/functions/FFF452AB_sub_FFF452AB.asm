; ============================================================================
; Function: sub_FFF452AB
; Address:  0xFFF452AB - 0xFFF452C5 (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF452AB:
  FFF452AB  FB32E0370000      mov.l   #byte_37E0, r3  ; XREF OUT: 0x000037E0:byte_37E0
  FFF452B1  5F11              movu.w  r1, r1
  FFF452B3  06C53102          cmp     4[r3].uw, r1
  FFF452B7  200D              beq.b   loc_FFF452C4  ; XREF OUT: 0xFFF452C4:loc_FFF452C4
  FFF452B9  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF452BF  F15101            bset    #1, 1[r5].b
  FFF452C2  90B1              mov.w   r1, 4[r3]
loc_FFF452C4:
  ; XREF IN: 0xFFF452B7(Code_Near_Jump)
  FFF452C4  02                rts
