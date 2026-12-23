; ============================================================================
; Function: sub_FFF45170
; Address:  0xFFF45170 - 0xFFF45192 (size=34 bytes, chunks=1)
; ============================================================================

sub_FFF45170:
  FFF45170  FB42B7CCF9FF      mov.l   #unk_FFF9CCB7, r4  ; XREF OUT: 0xFFF9CCB7:unk_FFF9CCB7
  FFF45176  5B11              movu.b  r1, r1
  FFF45178  FEC145            movu.b  [r1, r4], r5
  FFF4517B  FB329DDC0000      mov.l   #byte_DC9D, r3  ; XREF OUT: 0x0000DC9D:byte_DC9D
  FFF45181  453501            cmp     1[r3], r5
  FFF45184  200D              beq.b   loc_FFF45191  ; XREF OUT: 0xFFF45191:loc_FFF45191
  FFF45186  803D              mov.b   r5, 1[r3]
  FFF45188  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF4518E  F15601            bset    #6, 1[r5].b
loc_FFF45191:
  ; XREF IN: 0xFFF45184(Code_Near_Jump)
  FFF45191  02                rts
