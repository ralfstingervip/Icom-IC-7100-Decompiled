; ============================================================================
; Function: sub_FFF2D13E
; Address:  0xFFF2D13E - 0xFFF2D184 (size=70 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2B094 (sub_FFF2B094) [Code_Near_Call]
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF2D13E:
  ; XREF IN: 0xFFF85BF8(Data_Offset)
  FFF2D13E  7EA6              push.l  r6
  FFF2D140  FB3252B10000      mov.l   #byte_B152, r3  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D146  5835              movu.b  [r3], r5
  FFF2D148  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2D14E  59414C            movu.b  4Ch[r4], r1
  FFF2D151  B03A              movu.b  1[r3], r2
  FFF2D153  FB62585BF8FF      mov.l   #unk_FFF85B58, r6  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D159  751524            mul     #24h, r5 ; '$'
  FFF2D15C  4B56              add     r5, r6
  FFF2D15E  80B1              mov.b   r1, 2[r3]
  FFF2D160  755264            cmp     #64h, r2 ; 'd'
  FFF2D163  2906              blt.b   loc_FFF2D169  ; XREF OUT: 0xFFF2D169:loc_FFF2D169
  FFF2D165  6601              mov.l   #0, r1
  FFF2D167  80B1              mov.b   r1, 2[r3]
loc_FFF2D169:
  ; XREF IN: 0xFFF2D163(Code_Near_Jump)
  FFF2D169  052BDFFF          bsr.a   sub_FFF2B094  ; XREF OUT: 0xFFF2B094:sub_FFF2B094
  FFF2D16D  F56A05            push.l  14h[r6]
  FFF2D170  6040              sub     #4, sp
  FFF2D172  C1600D            mov.b   0Dh[r6], 8+var_8[sp]
  FFF2D175  B164              movu.b  4[r6], r4
  FFF2D177  A8E3              mov.l   8[r6], r3
  FFF2D179  B361              movu.b  0Ch[r6], r1
  FFF2D17B  6602              mov.l   #0, r2
  FFF2D17D  059A84FE          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF2D181  3F6603            rtsd    #0Ch, r6-r6
