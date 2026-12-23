; ============================================================================
; Function: sub_FFF451BD
; Address:  0xFFF451BD - 0xFFF451E3 (size=38 bytes, chunks=1)
; ============================================================================

sub_FFF451BD:
  FFF451BD  FB229FDC0000      mov.l   #byte_DC9F, r2  ; XREF OUT: 0x0000DC9F:byte_DC9F
  FFF451C3  5823              movu.b  [r2], r3
  FFF451C5  5B11              movu.b  r1, r1
  FFF451C7  EF34              mov.l   r3, r4
  FFF451C9  6434              and     #3, r4
  FFF451CB  4714              cmp     r1, r4
  FFF451CD  2015              beq.b   loc_FFF451E2  ; XREF OUT: 0xFFF451E2:loc_FFF451E2
  FFF451CF  7623FC00          and     #0FCh, r3
  FFF451D3  6431              and     #3, r1
  FFF451D5  5713              or      r1, r3
  FFF451D7  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF451DD  C323              mov.b   r3, [r2]
  FFF451DF  F15501            bset    #5, 1[r5].b
loc_FFF451E2:
  ; XREF IN: 0xFFF451CD(Code_Near_Jump)
  FFF451E2  02                rts
