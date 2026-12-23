; ============================================================================
; Function: sub_FFF4510C
; Address:  0xFFF4510C - 0xFFF4512D (size=33 bytes, chunks=1)
; ============================================================================

sub_FFF4510C:
  FFF4510C  FB42ADCCF9FF      mov.l   #unk_FFF9CCAD, r4  ; XREF OUT: 0xFFF9CCAD:unk_FFF9CCAD
  FFF45112  5B11              movu.b  r1, r1
  FFF45114  FEC145            movu.b  [r1, r4], r5
  FFF45117  FB329BDC0000      mov.l   #byte_DC9B, r3  ; XREF OUT: 0x0000DC9B:byte_DC9B
  FFF4511D  4435              cmp     [r3], r5
  FFF4511F  200D              beq.b   loc_FFF4512C  ; XREF OUT: 0xFFF4512C:loc_FFF4512C
  FFF45121  C335              mov.b   r5, [r3]
  FFF45123  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45129  F15701            bset    #7, 1[r5].b
loc_FFF4512C:
  ; XREF IN: 0xFFF4511F(Code_Near_Jump)
  FFF4512C  02                rts
