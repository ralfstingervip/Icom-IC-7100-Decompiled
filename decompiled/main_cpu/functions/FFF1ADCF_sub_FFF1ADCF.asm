; ============================================================================
; Function: sub_FFF1ADCF
; Address:  0xFFF1ADCF - 0xFFF1AE0B (size=60 bytes, chunks=1)
; ============================================================================

sub_FFF1ADCF:
  FFF1ADCF  ED0F01            mov.l   arg_0[sp], r15
  FFF1ADD2  5B11              movu.b  r1, r1
  FFF1ADD4  5B22              movu.b  r2, r2
  FFF1ADD6  5B33              movu.b  r3, r3
  FFF1ADD8  5B44              movu.b  r4, r4
  FFF1ADDA  EF15              mov.l   r1, r5
  FFF1ADDC  610F              cmp     #0, r15
  FFF1ADDE  2017              beq.b   loc_FFF1ADF5  ; XREF OUT: 0xFFF1ADF5:loc_FFF1ADF5
  FFF1ADE0  4B41              add     r4, r1
  FFF1ADE2  DF11              mov.w   r1, r1
  FFF1ADE4  4751              cmp     r5, r1
  FFF1ADE6  2906              blt.b   loc_FFF1ADEC  ; XREF OUT: 0xFFF1ADEC:loc_FFF1ADEC
  FFF1ADE8  4731              cmp     r3, r1
  FFF1ADEA  2B04              ble.b   loc_FFF1ADEE  ; XREF OUT: 0xFFF1ADEE:loc_FFF1ADEE
loc_FFF1ADEC:
  ; XREF IN: 0xFFF1ADE6(Code_Near_Jump)
  FFF1ADEC  EF31              mov.l   r3, r1
loc_FFF1ADEE:
  ; XREF IN: 0xFFF1ADEA(Code_Near_Jump)
  FFF1ADEE  DF11              mov.w   r1, r1
  FFF1ADF0  FC1321            max     r2, r1
  FFF1ADF3  2E15              bra.b   loc_FFF1AE08  ; XREF OUT: 0xFFF1AE08:loc_FFF1AE08
loc_FFF1ADF5:
  ; XREF IN: 0xFFF1ADDE(Code_Near_Jump)
  FFF1ADF5  4341              sub     r4, r1
  FFF1ADF7  DF11              mov.w   r1, r1
  FFF1ADF9  4751              cmp     r5, r1
  FFF1ADFB  2A06              bgt.b   loc_FFF1AE01  ; XREF OUT: 0xFFF1AE01:loc_FFF1AE01
  FFF1ADFD  4721              cmp     r2, r1
  FFF1ADFF  2804              bge.b   loc_FFF1AE03  ; XREF OUT: 0xFFF1AE03:loc_FFF1AE03
loc_FFF1AE01:
  ; XREF IN: 0xFFF1ADFB(Code_Near_Jump)
  FFF1AE01  EF21              mov.l   r2, r1
loc_FFF1AE03:
  ; XREF IN: 0xFFF1ADFF(Code_Near_Jump)
  FFF1AE03  DF11              mov.w   r1, r1
  FFF1AE05  FC1731            min     r3, r1
loc_FFF1AE08:
  ; XREF IN: 0xFFF1ADF3(Code_Near_Jump)
  FFF1AE08  5B11              movu.b  r1, r1
  FFF1AE0A  02                rts
