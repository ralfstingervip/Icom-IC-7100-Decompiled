; ============================================================================
; Function: sub_FFF2D6DF
; Address:  0xFFF2D6DF - 0xFFF2D725 (size=70 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2D6C1 (sub_FFF2D6C1) [Code_Near_Call]
;   -> 0xFFF1565A (sub_FFF1565A) [Code_Near_Call]
; ============================================================================

sub_FFF2D6DF:
  ; XREF IN: 0xFFF85BD4(Data_Offset)
  FFF2D6DF  7EA6              push.l  r6
  FFF2D6E1  6040              sub     #4, sp
  FFF2D6E3  FBF252B10000      mov.l   #byte_B152, r15  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D6E9  58F5              movu.b  [r15], r5
  FFF2D6EB  FB62585BF8FF      mov.l   #unk_FFF85B58, r6  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D6F1  751524            mul     #24h, r5 ; '$'
  FFF2D6F4  EF01              mov.l   sp, r1
  FFF2D6F6  4B56              add     r5, r6
  FFF2D6F8  39C9FF            bsr.w   sub_FFF2D6C1  ; XREF OUT: 0xFFF2D6C1:sub_FFF2D6C1
  FFF2D6FB  6040              sub     #4, sp
  FFF2D6FD  C10004            mov.b   8+var_4[sp], 8+var_8[sp]
  FFF2D700  F56A07            push.l  1Ch[r6]
  FFF2D703  F56A06            push.l  18h[r6]
  FFF2D706  6040              sub     #4, sp
  FFF2D708  C5600D01          mov.b   0Dh[r6], 14h+var_13[sp]
  FFF2D70C  FBF252B10000      mov.l   #byte_B152, r15  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D712  A8E3              mov.l   8[r6], r3
  FFF2D714  B361              movu.b  0Ch[r6], r1
  FFF2D716  59F201            movu.b  1[r15], r2
  FFF2D719  F80404            mov.b   #4, 14h+var_14[sp]
  FFF2D71C  6604              mov.l   #0, r4
  FFF2D71E  053C7FFE          bsr.a   sub_FFF1565A  ; XREF OUT: 0xFFF1565A:sub_FFF1565A
  FFF2D722  3F6606            rtsd    #18h, r6-r6
