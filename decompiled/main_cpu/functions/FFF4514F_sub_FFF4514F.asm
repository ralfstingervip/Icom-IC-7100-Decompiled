; ============================================================================
; Function: sub_FFF4514F
; Address:  0xFFF4514F - 0xFFF45170 (size=33 bytes, chunks=1)
; ============================================================================

sub_FFF4514F:
  FFF4514F  FB42B7CCF9FF      mov.l   #unk_FFF9CCB7, r4  ; XREF OUT: 0xFFF9CCB7:unk_FFF9CCB7
  FFF45155  5B11              movu.b  r1, r1
  FFF45157  FEC145            movu.b  [r1, r4], r5
  FFF4515A  FB329DDC0000      mov.l   #byte_DC9D, r3  ; XREF OUT: 0x0000DC9D:byte_DC9D
  FFF45160  4435              cmp     [r3], r5
  FFF45162  200D              beq.b   loc_FFF4516F  ; XREF OUT: 0xFFF4516F:loc_FFF4516F
  FFF45164  C335              mov.b   r5, [r3]
  FFF45166  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF4516C  F15601            bset    #6, 1[r5].b
loc_FFF4516F:
  ; XREF IN: 0xFFF45162(Code_Near_Jump)
  FFF4516F  02                rts
