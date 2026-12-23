; ============================================================================
; Function: sub_FFF45192
; Address:  0xFFF45192 - 0xFFF451BD (size=43 bytes, chunks=1)
; ============================================================================

sub_FFF45192:
  FFF45192  FB229FDC0000      mov.l   #byte_DC9F, r2  ; XREF OUT: 0x0000DC9F:byte_DC9F
  FFF45198  5823              movu.b  [r2], r3
  FFF4519A  5B11              movu.b  r1, r1
  FFF4519C  FDDC35            shll    #1Ch, r3, r5
  FFF4519F  69E5              shlr    #1Eh, r5
  FFF451A1  5B54              movu.b  r5, r4
  FFF451A3  4714              cmp     r1, r4
  FFF451A5  2017              beq.b   loc_FFF451BC  ; XREF OUT: 0xFFF451BC:loc_FFF451BC
  FFF451A7  6431              and     #3, r1
  FFF451A9  7623F300          and     #0F3h, r3
  FFF451AD  6C21              shll    #2, r1
  FFF451AF  5713              or      r1, r3
  FFF451B1  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF451B7  C323              mov.b   r3, [r2]
  FFF451B9  F15501            bset    #5, 1[r5].b
loc_FFF451BC:
  ; XREF IN: 0xFFF451A5(Code_Near_Jump)
  FFF451BC  02                rts
