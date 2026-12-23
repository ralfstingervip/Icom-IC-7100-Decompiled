; ============================================================================
; Function: sub_FFF45227
; Address:  0xFFF45227 - 0xFFF45252 (size=43 bytes, chunks=1)
; ============================================================================

sub_FFF45227:
  FFF45227  FB229FDC0000      mov.l   #byte_DC9F, r2  ; XREF OUT: 0x0000DC9F:byte_DC9F
  FFF4522D  B02B              movu.b  1[r2], r3
  FFF4522F  5B11              movu.b  r1, r1
  FFF45231  FDDC35            shll    #1Ch, r3, r5
  FFF45234  69E5              shlr    #1Eh, r5
  FFF45236  5B54              movu.b  r5, r4
  FFF45238  4714              cmp     r1, r4
  FFF4523A  2017              beq.b   loc_FFF45251  ; XREF OUT: 0xFFF45251:loc_FFF45251
  FFF4523C  6431              and     #3, r1
  FFF4523E  7623F300          and     #0F3h, r3
  FFF45242  6C21              shll    #2, r1
  FFF45244  5713              or      r1, r3
  FFF45246  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF4524C  802B              mov.b   r3, 1[r2]
  FFF4524E  F15501            bset    #5, 1[r5].b
loc_FFF45251:
  ; XREF IN: 0xFFF4523A(Code_Near_Jump)
  FFF45251  02                rts
