; ============================================================================
; Function: sub_FFF2D64C
; Address:  0xFFF2D64C - 0xFFF2D68E (size=66 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2D617 (sub_FFF2D617) [Code_Near_Call]
;   -> 0xFFF1565A (sub_FFF1565A) [Code_Near_Call]
; ============================================================================

sub_FFF2D64C:
  ; XREF IN: 0xFFF85BB0(Data_Offset)
  FFF2D64C  7EA6              push.l  r6
  FFF2D64E  FBF252B10000      mov.l   #byte_B152, r15  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D654  58F5              movu.b  [r15], r5
  FFF2D656  FB62585BF8FF      mov.l   #unk_FFF85B58, r6  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D65C  751524            mul     #24h, r5 ; '$'
  FFF2D65F  4B56              add     r5, r6
  FFF2D661  39B6FF            bsr.w   sub_FFF2D617  ; XREF OUT: 0xFFF2D617:sub_FFF2D617
  FFF2D664  6040              sub     #4, sp
  FFF2D666  F80400            mov.b   #0, 4+var_4[sp]
  FFF2D669  F56A07            push.l  1Ch[r6]
  FFF2D66C  F56A06            push.l  18h[r6]
  FFF2D66F  6040              sub     #4, sp
  FFF2D671  C5600D01          mov.b   0Dh[r6], 10h+var_F[sp]
  FFF2D675  FBF252B10000      mov.l   #byte_B152, r15  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D67B  A8E3              mov.l   8[r6], r3
  FFF2D67D  B361              movu.b  0Ch[r6], r1
  FFF2D67F  59F201            movu.b  1[r15], r2
  FFF2D682  F80405            mov.b   #5, 10h+var_10[sp]
  FFF2D685  6604              mov.l   #0, r4
  FFF2D687  05D37FFE          bsr.a   sub_FFF1565A  ; XREF OUT: 0xFFF1565A:sub_FFF1565A
  FFF2D68B  3F6605            rtsd    #14h, r6-r6
