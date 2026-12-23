; ============================================================================
; Function: sub_FFF45252
; Address:  0xFFF45252 - 0xFFF45278 (size=38 bytes, chunks=1)
; ============================================================================

sub_FFF45252:
  FFF45252  FB229FDC0000      mov.l   #byte_DC9F, r2  ; XREF OUT: 0x0000DC9F:byte_DC9F
  FFF45258  B02B              movu.b  1[r2], r3
  FFF4525A  5B11              movu.b  r1, r1
  FFF4525C  EF34              mov.l   r3, r4
  FFF4525E  6434              and     #3, r4
  FFF45260  4714              cmp     r1, r4
  FFF45262  2015              beq.b   loc_FFF45277  ; XREF OUT: 0xFFF45277:loc_FFF45277
  FFF45264  7623FC00          and     #0FCh, r3
  FFF45268  6431              and     #3, r1
  FFF4526A  5713              or      r1, r3
  FFF4526C  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45272  802B              mov.b   r3, 1[r2]
  FFF45274  F15501            bset    #5, 1[r5].b
loc_FFF45277:
  ; XREF IN: 0xFFF45262(Code_Near_Jump)
  FFF45277  02                rts
