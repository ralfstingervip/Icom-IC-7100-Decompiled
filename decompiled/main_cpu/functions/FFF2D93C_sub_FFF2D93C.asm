; ============================================================================
; Function: sub_FFF2D93C
; Address:  0xFFF2D93C - 0xFFF2D9B5 (size=121 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2DC9D (sub_FFF2DC9D) [Code_Near_Call]
;   -> 0xFFF1565A (sub_FFF1565A) [Code_Near_Call]
; ============================================================================

sub_FFF2D93C:
  ; XREF IN: 0xFFF85B8C(Data_Offset)
  FFF2D93C  6E69              pushm   r6-r9
  FFF2D93E  6040              sub     #4, sp
  FFF2D940  FB9252B10000      mov.l   #byte_B152, r9  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D946  5895              movu.b  [r9], r5
  FFF2D948  599601            movu.b  1[r9], r6
  FFF2D94B  FB72585BF8FF      mov.l   #unk_FFF85B58, r7  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D951  751524            mul     #24h, r5 ; '$'
  FFF2D954  4B57              add     r5, r7
  FFF2D956  FBF2C0C10000      mov.l   #byte_C1C0, r15  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF2D95C  FDC165            shll    #1, r6, r5
  FFF2D95F  FE65F5            mov.l   [r5, r15], r5
  FFF2D962  FB8255B10000      mov.l   #byte_B155, r8  ; XREF OUT: 0x0000B155:byte_B155
  FFF2D968  E305              mov.l   r5, 4+var_4[sp]
  FFF2D96A  EF82              mov.l   r8, r2
  FFF2D96C  EF01              mov.l   sp, r1
  FFF2D96E  6603              mov.l   #0, r3
  FFF2D970  392D03            bsr.w   sub_FFF2DC9D  ; XREF OUT: 0xFFF2DC9D:sub_FFF2DC9D
  FFF2D973  6C16              shll    #1, r6
  FFF2D975  FBF2C4C10000      mov.l   #byte_C1C4, r15  ; XREF OUT: 0x0000C1C4:byte_C1C4
  FFF2D97B  FE66F4            mov.l   [r6, r15], r4
  FFF2D97E  FB225EB10000      mov.l   #byte_B15E, r2  ; XREF OUT: 0x0000B15E:byte_B15E
  FFF2D984  E304              mov.l   r4, 4+var_4[sp]
  FFF2D986  EF01              mov.l   sp, r1
  FFF2D988  6603              mov.l   #0, r3
  FFF2D98A  391303            bsr.w   sub_FFF2DC9D  ; XREF OUT: 0xFFF2DC9D:sub_FFF2DC9D
  FFF2D98D  6040              sub     #4, sp
  FFF2D98F  F80400            mov.b   #0, 8+var_8[sp]
  FFF2D992  F57A07            push.l  1Ch[r7]
  FFF2D995  F57A06            push.l  18h[r7]
  FFF2D998  6040              sub     #4, sp
  FFF2D99A  C5700D01          mov.b   0Dh[r7], 14h+var_13[sp]
  FFF2D99E  B371              movu.b  0Ch[r7], r1
  FFF2D9A0  599201            movu.b  1[r9], r2
  FFF2D9A3  F80409            mov.b   #9, 14h+var_14[sp]
  FFF2D9A6  FB425EB10000      mov.l   #byte_B15E, r4  ; XREF OUT: 0x0000B15E:byte_B15E
  FFF2D9AC  EF83              mov.l   r8, r3
  FFF2D9AE  05AC7CFE          bsr.a   sub_FFF1565A  ; XREF OUT: 0xFFF1565A:sub_FFF1565A
  FFF2D9B2  3F6909            rtsd    #24h, r6-r9
