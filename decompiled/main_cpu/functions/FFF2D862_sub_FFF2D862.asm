; ============================================================================
; Function: sub_FFF2D862
; Address:  0xFFF2D862 - 0xFFF2D8AE (size=76 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2D54C (sub_FFF2D54C) [Code_Near_Call]
;   -> 0xFFF1565A (sub_FFF1565A) [Code_Near_Call]
; ============================================================================

sub_FFF2D862:
  ; XREF IN: 0xFFF85D3C(Data_Offset)
  FFF2D862  7EA6              push.l  r6
  FFF2D864  6040              sub     #4, sp
  FFF2D866  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D86C  5855              movu.b  [r5], r5
  FFF2D86E  FB62585BF8FF      mov.l   #unk_FFF85B58, r6  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D874  751524            mul     #24h, r5 ; '$'
  FFF2D877  4B56              add     r5, r6
  FFF2D879  A8E2              mov.l   8[r6], r2
  FFF2D87B  EC61              mov.l   [r6], r1
  FFF2D87D  EF03              mov.l   sp, r3
  FFF2D87F  6604              mov.l   #0, r4
  FFF2D881  39CBFC            bsr.w   sub_FFF2D54C  ; XREF OUT: 0xFFF2D54C:sub_FFF2D54C
  FFF2D884  6040              sub     #4, sp
  FFF2D886  C10004            mov.b   8+var_4[sp], 8+var_8[sp]
  FFF2D889  F56A07            push.l  1Ch[r6]
  FFF2D88C  F56A06            push.l  18h[r6]
  FFF2D88F  6040              sub     #4, sp
  FFF2D891  C5600D01          mov.b   0Dh[r6], 14h+var_13[sp]
  FFF2D895  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2D89B  A8E3              mov.l   8[r6], r3
  FFF2D89D  B361              movu.b  0Ch[r6], r1
  FFF2D89F  59529B            movu.b  9Bh[r5], r2
  FFF2D8A2  F80405            mov.b   #5, 14h+var_14[sp]
  FFF2D8A5  6604              mov.l   #0, r4
  FFF2D8A7  05B37DFE          bsr.a   sub_FFF1565A  ; XREF OUT: 0xFFF1565A:sub_FFF1565A
  FFF2D8AB  3F6606            rtsd    #18h, r6-r6
