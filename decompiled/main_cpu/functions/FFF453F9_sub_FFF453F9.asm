; ============================================================================
; Function: sub_FFF453F9
; Address:  0xFFF453F9 - 0xFFF45411 (size=24 bytes, chunks=1)
; ============================================================================

sub_FFF453F9:
  FFF453F9  FB32B6DC0000      mov.l   #byte_DCB6, r3  ; XREF OUT: 0x0000DCB6:byte_DCB6
  FFF453FF  5B11              movu.b  r1, r1
  FFF45401  4431              cmp     [r3], r1
  FFF45403  200D              beq.b   loc_FFF45410  ; XREF OUT: 0xFFF45410:loc_FFF45410
  FFF45405  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF4540B  F15602            bset    #6, 2[r5].b
  FFF4540E  C331              mov.b   r1, [r3]
loc_FFF45410:
  ; XREF IN: 0xFFF45403(Code_Near_Jump)
  FFF45410  02                rts
