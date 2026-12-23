; ============================================================================
; Function: sub_FFF4512D
; Address:  0xFFF4512D - 0xFFF4514F (size=34 bytes, chunks=1)
; ============================================================================

sub_FFF4512D:
  FFF4512D  FB42ADCCF9FF      mov.l   #unk_FFF9CCAD, r4  ; XREF OUT: 0xFFF9CCAD:unk_FFF9CCAD
  FFF45133  5B11              movu.b  r1, r1
  FFF45135  FEC145            movu.b  [r1, r4], r5
  FFF45138  FB329BDC0000      mov.l   #byte_DC9B, r3  ; XREF OUT: 0x0000DC9B:byte_DC9B
  FFF4513E  453501            cmp     1[r3], r5
  FFF45141  200D              beq.b   loc_FFF4514E  ; XREF OUT: 0xFFF4514E:loc_FFF4514E
  FFF45143  803D              mov.b   r5, 1[r3]
  FFF45145  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF4514B  F15701            bset    #7, 1[r5].b
loc_FFF4514E:
  ; XREF IN: 0xFFF45141(Code_Near_Jump)
  FFF4514E  02                rts
