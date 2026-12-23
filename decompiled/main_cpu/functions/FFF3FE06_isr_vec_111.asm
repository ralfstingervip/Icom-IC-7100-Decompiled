; ============================================================================
; Function: isr_vec_111
; Address:  0xFFF3FE06 - 0xFFF40421 (size=1563 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF001BC (non-func) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF407DE (sub_FFF407DE) [Code_Near_Call]
;   -> 0xFFF13E1D (sub_FFF13E1D) [Code_Near_Call]
;   -> 0xFFF52675 (sub_FFF52675) [Code_Near_Call]
; ============================================================================

isr_vec_111:
  ; XREF IN: 0xFFF001BC(Code_Near_Jump)
  FFF3FE06  7EA6              push.l  r6
  FFF3FE08  6040              sub     #4, sp
  FFF3FE0A  FB4E208108        mov.l   #byte_88120, r4  ; XREF OUT: 0x00088120:byte_88120
  FFF3FE0F  B945              movu.w  8[r4], r5
  FFF3FE11  FB2278DA0000      mov.l   #byte_DA78, r2  ; XREF OUT: 0x0000DA78:byte_DA78
  FFF3FE17  72550006          add     #600h, r5, r5
  FFF3FE1B  9145              mov.w   r5, 8[r4]
  FFF3FE1D  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3FE22  FB42FCD90000      mov.l   #byte_D9FC, r4  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF3FE28  F1586F            bclr    #0, 6Fh[r5].b
  FFF3FE2B  D040              mov.w   [r4], 4+var_4[sp]
  FFF3FE2D  5805              movu.b  4+var_4[sp], r5
  FFF3FE2F  6215              add     #1, r5
  FFF3FE31  C305              mov.b   r5, 4+var_4[sp]
  FFF3FE33  B00D              movu.b  4+var_3[sp], r5
  FFF3FE35  6215              add     #1, r5
  FFF3FE37  800D              mov.b   r5, 4+var_3[sp]
  FFF3FE39  D004              mov.w   4+var_4[sp], [r4]
  FFF3FE3B  D14001            mov.w   2[r4], 4+var_4[sp]
  FFF3FE3E  5803              movu.b  4+var_4[sp], r3
  FFF3FE40  6213              add     #1, r3
  FFF3FE42  C303              mov.b   r3, 4+var_4[sp]
  FFF3FE44  B00B              movu.b  4+var_3[sp], r3
  FFF3FE46  6213              add     #1, r3
  FFF3FE48  800B              mov.b   r3, 4+var_3[sp]
  FFF3FE4A  D40401            mov.w   4+var_4[sp], 2[r4]
  FFF3FE4D  B145              movu.b  4[r4], r5
  FFF3FE4F  6215              add     #1, r5
  FFF3FE51  8145              mov.b   r5, 4[r4]
  FFF3FE53  5825              movu.b  [r2], r5
  FFF3FE55  6215              add     #1, r5
  FFF3FE57  5B56              movu.b  r5, r6
  FFF3FE59  C326              mov.b   r6, [r2]
  FFF3FE5B  7C06              btst    #0, r6
  FFF3FE5D  3BB605            bne.w   loc_FFF40413  ; XREF OUT: 0xFFF40413:loc_FFF40413
  FFF3FE60  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF3FE66  D040              mov.w   [r4], 4+var_4[sp]
  FFF3FE68  5805              movu.b  4+var_4[sp], r5
  FFF3FE6A  6215              add     #1, r5
  FFF3FE6C  C305              mov.b   r5, 4+var_4[sp]
  FFF3FE6E  B00D              movu.b  4+var_3[sp], r5
  FFF3FE70  6215              add     #1, r5
  FFF3FE72  800D              mov.b   r5, 4+var_3[sp]
  FFF3FE74  D004              mov.w   4+var_4[sp], [r4]
  FFF3FE76  D14001            mov.w   2[r4], 4+var_4[sp]
  FFF3FE79  5803              movu.b  4+var_4[sp], r3
  FFF3FE7B  6213              add     #1, r3
  FFF3FE7D  C303              mov.b   r3, 4+var_4[sp]
  FFF3FE7F  B00B              movu.b  4+var_3[sp], r3
  FFF3FE81  6213              add     #1, r3
  FFF3FE83  800B              mov.b   r3, 4+var_3[sp]
  FFF3FE85  D40401            mov.w   4+var_4[sp], 2[r4]
  FFF3FE88  D14002            mov.w   4[r4], 4+var_4[sp]
  FFF3FE8B  5803              movu.b  4+var_4[sp], r3
  FFF3FE8D  6213              add     #1, r3
  FFF3FE8F  C303              mov.b   r3, 4+var_4[sp]
  FFF3FE91  B00B              movu.b  4+var_3[sp], r3
  FFF3FE93  6213              add     #1, r3
  FFF3FE95  800B              mov.b   r3, 4+var_3[sp]
  FFF3FE97  D40402            mov.w   4+var_4[sp], 4[r4]
  FFF3FE9A  D14003            mov.w   6[r4], 4+var_4[sp]
  FFF3FE9D  5803              movu.b  4+var_4[sp], r3
  FFF3FE9F  6213              add     #1, r3
  FFF3FEA1  C303              mov.b   r3, 4+var_4[sp]
  FFF3FEA3  B00B              movu.b  4+var_3[sp], r3
  FFF3FEA5  6213              add     #1, r3
  FFF3FEA7  800B              mov.b   r3, 4+var_3[sp]
  FFF3FEA9  D40403            mov.w   4+var_4[sp], 6[r4]
  FFF3FEAC  D14004            mov.w   8[r4], 4+var_4[sp]
  FFF3FEAF  5803              movu.b  4+var_4[sp], r3
  FFF3FEB1  6213              add     #1, r3
  FFF3FEB3  C303              mov.b   r3, 4+var_4[sp]
  FFF3FEB5  B00B              movu.b  4+var_3[sp], r3
  FFF3FEB7  6213              add     #1, r3
  FFF3FEB9  800B              mov.b   r3, 4+var_3[sp]
  FFF3FEBB  D40404            mov.w   4+var_4[sp], 8[r4]
  FFF3FEBE  D14005            mov.w   0Ah[r4], 4+var_4[sp]
  FFF3FEC1  5803              movu.b  4+var_4[sp], r3
  FFF3FEC3  6213              add     #1, r3
  FFF3FEC5  C303              mov.b   r3, 4+var_4[sp]
  FFF3FEC7  B00B              movu.b  4+var_3[sp], r3
  FFF3FEC9  6213              add     #1, r3
  FFF3FECB  800B              mov.b   r3, 4+var_3[sp]
  FFF3FECD  D40405            mov.w   4+var_4[sp], 0Ah[r4]
  FFF3FED0  D14006            mov.w   0Ch[r4], 4+var_4[sp]
  FFF3FED3  5803              movu.b  4+var_4[sp], r3
  FFF3FED5  6213              add     #1, r3
  FFF3FED7  C303              mov.b   r3, 4+var_4[sp]
  FFF3FED9  B00B              movu.b  4+var_3[sp], r3
  FFF3FEDB  6213              add     #1, r3
  FFF3FEDD  800B              mov.b   r3, 4+var_3[sp]
  FFF3FEDF  D40406            mov.w   4+var_4[sp], 0Ch[r4]
  FFF3FEE2  B3C5              movu.b  0Eh[r4], r5
  FFF3FEE4  FB3212DA0000      mov.l   #byte_DA12, r3  ; XREF OUT: 0x0000DA12:byte_DA12
  FFF3FEEA  6215              add     #1, r5
  FFF3FEEC  83C5              mov.b   r5, 0Eh[r4]
  FFF3FEEE  5835              movu.b  [r3], r5
  FFF3FEF0  6105              cmp     #0, r5
  FFF3FEF2  17                beq.s   loc_FFF3FEF9  ; XREF OUT: 0xFFF3FEF9:loc_FFF3FEF9
  FFF3FEF3  5834              movu.b  [r3], r4
  FFF3FEF5  6014              sub     #1, r4
  FFF3FEF7  C334              mov.b   r4, [r3]
loc_FFF3FEF9:
  ; XREF IN: 0xFFF3FEF2(Code_Near_Jump)
  FFF3FEF9  FB3213DA0000      mov.l   #byte_DA13, r3  ; XREF OUT: 0x0000DA13:byte_DA13
  FFF3FEFF  5835              movu.b  [r3], r5
  FFF3FF01  6105              cmp     #0, r5
  FFF3FF03  17                beq.s   loc_FFF3FF0A  ; XREF OUT: 0xFFF3FF0A:loc_FFF3FF0A
  FFF3FF04  5834              movu.b  [r3], r4
  FFF3FF06  6014              sub     #1, r4
  FFF3FF08  C334              mov.b   r4, [r3]
loc_FFF3FF0A:
  ; XREF IN: 0xFFF3FF03(Code_Near_Jump)
  FFF3FF0A  FB3214DA0000      mov.l   #byte_DA14, r3  ; XREF OUT: 0x0000DA14:byte_DA14
  FFF3FF10  5835              movu.b  [r3], r5
  FFF3FF12  6105              cmp     #0, r5
  FFF3FF14  17                beq.s   loc_FFF3FF1B  ; XREF OUT: 0xFFF3FF1B:loc_FFF3FF1B
  FFF3FF15  5835              movu.b  [r3], r5
  FFF3FF17  6015              sub     #1, r5
  FFF3FF19  C335              mov.b   r5, [r3]
loc_FFF3FF1B:
  ; XREF IN: 0xFFF3FF14(Code_Near_Jump)
  FFF3FF1B  FB3215DA0000      mov.l   #byte_DA15, r3  ; XREF OUT: 0x0000DA15:byte_DA15
  FFF3FF21  5835              movu.b  [r3], r5
  FFF3FF23  6105              cmp     #0, r5
  FFF3FF25  17                beq.s   loc_FFF3FF2C  ; XREF OUT: 0xFFF3FF2C:loc_FFF3FF2C
  FFF3FF26  5834              movu.b  [r3], r4
  FFF3FF28  6014              sub     #1, r4
  FFF3FF2A  C334              mov.b   r4, [r3]
loc_FFF3FF2C:
  ; XREF IN: 0xFFF3FF25(Code_Near_Jump)
  FFF3FF2C  FB42EA360000      mov.l   #byte_36EA, r4  ; XREF OUT: 0x000036EA:byte_36EA
  FFF3FF32  5C45              movu.w  [r4], r5
  FFF3FF34  6215              add     #1, r5
  FFF3FF36  D345              mov.w   r5, [r4]
  FFF3FF38  B84D              movu.w  2[r4], r5
  FFF3FF3A  6215              add     #1, r5
  FFF3FF3C  904D              mov.w   r5, 2[r4]
  FFF3FF3E  B8C5              movu.w  4[r4], r5
  FFF3FF40  6215              add     #1, r5
  FFF3FF42  90C5              mov.w   r5, 4[r4]
  FFF3FF44  B8CD              movu.w  6[r4], r5
  FFF3FF46  6105              cmp     #0, r5
  FFF3FF48  17                beq.s   loc_FFF3FF4F  ; XREF OUT: 0xFFF3FF4F:loc_FFF3FF4F
  FFF3FF49  B8CD              movu.w  6[r4], r5
  FFF3FF4B  6015              sub     #1, r5
  FFF3FF4D  90CD              mov.w   r5, 6[r4]
loc_FFF3FF4F:
  ; XREF IN: 0xFFF3FF48(Code_Near_Jump)
  FFF3FF4F  FB32F4360000      mov.l   #byte_36F4, r3  ; XREF OUT: 0x000036F4:byte_36F4
  FFF3FF55  5C34              movu.w  [r3], r4
  FFF3FF57  6214              add     #1, r4
  FFF3FF59  D334              mov.w   r4, [r3]
  FFF3FF5B  FB32F6360000      mov.l   #byte_36F6, r3  ; XREF OUT: 0x000036F6:byte_36F6
  FFF3FF61  5C35              movu.w  [r3], r5
  FFF3FF63  6105              cmp     #0, r5
  FFF3FF65  17                beq.s   loc_FFF3FF6C  ; XREF OUT: 0xFFF3FF6C:loc_FFF3FF6C
  FFF3FF66  5C34              movu.w  [r3], r4
  FFF3FF68  6014              sub     #1, r4
  FFF3FF6A  D334              mov.w   r4, [r3]
loc_FFF3FF6C:
  ; XREF IN: 0xFFF3FF65(Code_Near_Jump)
  FFF3FF6C  7C16              btst    #1, r6
  FFF3FF6E  3BAC04            bne.w   loc_FFF4041A  ; XREF OUT: 0xFFF4041A:loc_FFF4041A
  FFF3FF71  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF3FF77  D040              mov.w   [r4], 4+var_4[sp]
  FFF3FF79  5805              movu.b  4+var_4[sp], r5
  FFF3FF7B  6215              add     #1, r5
  FFF3FF7D  C305              mov.b   r5, 4+var_4[sp]
  FFF3FF7F  B00D              movu.b  4+var_3[sp], r5
  FFF3FF81  6215              add     #1, r5
  FFF3FF83  800D              mov.b   r5, 4+var_3[sp]
  FFF3FF85  D004              mov.w   4+var_4[sp], [r4]
  FFF3FF87  D14001            mov.w   2[r4], 4+var_4[sp]
  FFF3FF8A  5803              movu.b  4+var_4[sp], r3
  FFF3FF8C  6213              add     #1, r3
  FFF3FF8E  C303              mov.b   r3, 4+var_4[sp]
  FFF3FF90  B00B              movu.b  4+var_3[sp], r3
  FFF3FF92  6213              add     #1, r3
  FFF3FF94  800B              mov.b   r3, 4+var_3[sp]
  FFF3FF96  D40401            mov.w   4+var_4[sp], 2[r4]
  FFF3FF99  D14002            mov.w   4[r4], 4+var_4[sp]
  FFF3FF9C  5803              movu.b  4+var_4[sp], r3
  FFF3FF9E  6213              add     #1, r3
  FFF3FFA0  C303              mov.b   r3, 4+var_4[sp]
  FFF3FFA2  B00B              movu.b  4+var_3[sp], r3
  FFF3FFA4  6213              add     #1, r3
  FFF3FFA6  800B              mov.b   r3, 4+var_3[sp]
  FFF3FFA8  D40402            mov.w   4+var_4[sp], 4[r4]
  FFF3FFAB  D14003            mov.w   6[r4], 4+var_4[sp]
  FFF3FFAE  5803              movu.b  4+var_4[sp], r3
  FFF3FFB0  6213              add     #1, r3
  FFF3FFB2  C303              mov.b   r3, 4+var_4[sp]
  FFF3FFB4  B00B              movu.b  4+var_3[sp], r3
  FFF3FFB6  6213              add     #1, r3
  FFF3FFB8  800B              mov.b   r3, 4+var_3[sp]
  FFF3FFBA  D40403            mov.w   4+var_4[sp], 6[r4]
  FFF3FFBD  D14004            mov.w   8[r4], 4+var_4[sp]
  FFF3FFC0  5803              movu.b  4+var_4[sp], r3
  FFF3FFC2  6213              add     #1, r3
  FFF3FFC4  C303              mov.b   r3, 4+var_4[sp]
  FFF3FFC6  B00B              movu.b  4+var_3[sp], r3
  FFF3FFC8  6213              add     #1, r3
  FFF3FFCA  800B              mov.b   r3, 4+var_3[sp]
  FFF3FFCC  D40404            mov.w   4+var_4[sp], 8[r4]
  FFF3FFCF  D14005            mov.w   0Ah[r4], 4+var_4[sp]
  FFF3FFD2  5803              movu.b  4+var_4[sp], r3
  FFF3FFD4  6213              add     #1, r3
  FFF3FFD6  C303              mov.b   r3, 4+var_4[sp]
  FFF3FFD8  B00B              movu.b  4+var_3[sp], r3
  FFF3FFDA  6213              add     #1, r3
  FFF3FFDC  800B              mov.b   r3, 4+var_3[sp]
  FFF3FFDE  D40405            mov.w   4+var_4[sp], 0Ah[r4]
  FFF3FFE1  B345              movu.b  0Ch[r4], r5
  FFF3FFE3  6215              add     #1, r5
  FFF3FFE5  8345              mov.b   r5, 0Ch[r4]
  FFF3FFE7  FB4224DA0000      mov.l   #byte_DA24, r4  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF3FFED  5845              movu.b  [r4], r5
  FFF3FFEF  7555FF            cmp     #-1, r5
  FFF3FFF2  2808              bge.b   loc_FFF3FFFA  ; XREF OUT: 0xFFF3FFFA:loc_FFF3FFFA
  FFF3FFF4  5845              movu.b  [r4], r5
  FFF3FFF6  6215              add     #1, r5
  FFF3FFF8  C345              mov.b   r5, [r4]
loc_FFF3FFFA:
  ; XREF IN: 0xFFF3FFF2(Code_Near_Jump)
  FFF3FFFA  B04D              movu.b  1[r4], r5
  FFF3FFFC  7555FF            cmp     #-1, r5
  FFF3FFFF  2808              bge.b   loc_FFF40007  ; XREF OUT: 0xFFF40007:loc_FFF40007
  FFF40001  B04D              movu.b  1[r4], r5
  FFF40003  6215              add     #1, r5
  FFF40005  804D              mov.b   r5, 1[r4]
loc_FFF40007:
  ; XREF IN: 0xFFF3FFFF(Code_Near_Jump)
  FFF40007  B0C5              movu.b  2[r4], r5
  FFF40009  7555FF            cmp     #-1, r5
  FFF4000C  2808              bge.b   loc_FFF40014  ; XREF OUT: 0xFFF40014:loc_FFF40014
  FFF4000E  B0C5              movu.b  2[r4], r5
  FFF40010  6215              add     #1, r5
  FFF40012  80C5              mov.b   r5, 2[r4]
loc_FFF40014:
  ; XREF IN: 0xFFF4000C(Code_Near_Jump)
  FFF40014  FB4228DA0000      mov.l   #byte_DA28, r4  ; XREF OUT: 0x0000DA28:byte_DA28
  FFF4001A  5845              movu.b  [r4], r5
  FFF4001C  6105              cmp     #0, r5
  FFF4001E  15                beq.s   loc_FFF40023  ; XREF OUT: 0xFFF40023:loc_FFF40023
  FFF4001F  6015              sub     #1, r5
  FFF40021  C345              mov.b   r5, [r4]
loc_FFF40023:
  ; XREF IN: 0xFFF4001E(Code_Near_Jump)
  FFF40023  FB322ADA0000      mov.l   #byte_DA2A, r3  ; XREF OUT: 0x0000DA2A:byte_DA2A
  FFF40029  5835              movu.b  [r3], r5
  FFF4002B  6105              cmp     #0, r5
  FFF4002D  17                beq.s   loc_FFF40034  ; XREF OUT: 0xFFF40034:loc_FFF40034
  FFF4002E  5834              movu.b  [r3], r4
  FFF40030  6014              sub     #1, r4
  FFF40032  C334              mov.b   r4, [r3]
loc_FFF40034:
  ; XREF IN: 0xFFF4002D(Code_Near_Jump)
  FFF40034  FB3279DA0000      mov.l   #byte_DA79, r3  ; XREF OUT: 0x0000DA79:byte_DA79
  FFF4003A  5835              movu.b  [r3], r5
  FFF4003C  6215              add     #1, r5
  FFF4003E  C335              mov.b   r5, [r3]
  FFF40040  5B55              movu.b  r5, r5
  FFF40042  6155              cmp     #5, r5
  FFF40044  3B3701            bne.w   loc_FFF4017B  ; XREF OUT: 0xFFF4017B:loc_FFF4017B
  FFF40047  FB4243DA0000      mov.l   #byte_DA43, r4  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF4004D  D040              mov.w   [r4], 4+var_4[sp]
  FFF4004F  5805              movu.b  4+var_4[sp], r5
  FFF40051  F83400            mov.b   #0, [r3]
  FFF40054  6215              add     #1, r5
  FFF40056  C305              mov.b   r5, 4+var_4[sp]
  FFF40058  B00D              movu.b  4+var_3[sp], r5
  FFF4005A  6215              add     #1, r5
  FFF4005C  800D              mov.b   r5, 4+var_3[sp]
  FFF4005E  D004              mov.w   4+var_4[sp], [r4]
  FFF40060  D14001            mov.w   2[r4], 4+var_4[sp]
  FFF40063  5803              movu.b  4+var_4[sp], r3
  FFF40065  6213              add     #1, r3
  FFF40067  C303              mov.b   r3, 4+var_4[sp]
  FFF40069  B00B              movu.b  4+var_3[sp], r3
  FFF4006B  6213              add     #1, r3
  FFF4006D  800B              mov.b   r3, 4+var_3[sp]
  FFF4006F  D40401            mov.w   4+var_4[sp], 2[r4]
  FFF40072  D14002            mov.w   4[r4], 4+var_4[sp]
  FFF40075  5803              movu.b  4+var_4[sp], r3
  FFF40077  6213              add     #1, r3
  FFF40079  C303              mov.b   r3, 4+var_4[sp]
  FFF4007B  B00B              movu.b  4+var_3[sp], r3
  FFF4007D  6213              add     #1, r3
  FFF4007F  800B              mov.b   r3, 4+var_3[sp]
  FFF40081  D40402            mov.w   4+var_4[sp], 4[r4]
  FFF40084  D14003            mov.w   6[r4], 4+var_4[sp]
  FFF40087  5803              movu.b  4+var_4[sp], r3
  FFF40089  6213              add     #1, r3
  FFF4008B  C303              mov.b   r3, 4+var_4[sp]
  FFF4008D  B00B              movu.b  4+var_3[sp], r3
  FFF4008F  6213              add     #1, r3
  FFF40091  800B              mov.b   r3, 4+var_3[sp]
  FFF40093  D40403            mov.w   4+var_4[sp], 6[r4]
  FFF40096  D14004            mov.w   8[r4], 4+var_4[sp]
  FFF40099  5803              movu.b  4+var_4[sp], r3
  FFF4009B  6213              add     #1, r3
  FFF4009D  C303              mov.b   r3, 4+var_4[sp]
  FFF4009F  B00B              movu.b  4+var_3[sp], r3
  FFF400A1  6213              add     #1, r3
  FFF400A3  800B              mov.b   r3, 4+var_3[sp]
  FFF400A5  D40404            mov.w   4+var_4[sp], 8[r4]
  FFF400A8  D14005            mov.w   0Ah[r4], 4+var_4[sp]
  FFF400AB  5803              movu.b  4+var_4[sp], r3
  FFF400AD  6213              add     #1, r3
  FFF400AF  C303              mov.b   r3, 4+var_4[sp]
  FFF400B1  B00B              movu.b  4+var_3[sp], r3
  FFF400B3  6213              add     #1, r3
  FFF400B5  800B              mov.b   r3, 4+var_3[sp]
  FFF400B7  D40405            mov.w   4+var_4[sp], 0Ah[r4]
  FFF400BA  D14006            mov.w   0Ch[r4], 4+var_4[sp]
  FFF400BD  5803              movu.b  4+var_4[sp], r3
  FFF400BF  6213              add     #1, r3
  FFF400C1  C303              mov.b   r3, 4+var_4[sp]
  FFF400C3  B00B              movu.b  4+var_3[sp], r3
  FFF400C5  6213              add     #1, r3
  FFF400C7  800B              mov.b   r3, 4+var_3[sp]
  FFF400C9  D40406            mov.w   4+var_4[sp], 0Ch[r4]
  FFF400CC  D14007            mov.w   0Eh[r4], 4+var_4[sp]
  FFF400CF  5803              movu.b  4+var_4[sp], r3
  FFF400D1  6213              add     #1, r3
  FFF400D3  C303              mov.b   r3, 4+var_4[sp]
  FFF400D5  B00B              movu.b  4+var_3[sp], r3
  FFF400D7  6213              add     #1, r3
  FFF400D9  800B              mov.b   r3, 4+var_3[sp]
  FFF400DB  D40407            mov.w   4+var_4[sp], 0Eh[r4]
  FFF400DE  D14008            mov.w   10h[r4], 4+var_4[sp]
  FFF400E1  5803              movu.b  4+var_4[sp], r3
  FFF400E3  6213              add     #1, r3
  FFF400E5  C303              mov.b   r3, 4+var_4[sp]
  FFF400E7  B00B              movu.b  4+var_3[sp], r3
  FFF400E9  6213              add     #1, r3
  FFF400EB  800B              mov.b   r3, 4+var_3[sp]
  FFF400ED  D40408            mov.w   4+var_4[sp], 10h[r4]
  FFF400F0  D14009            mov.w   12h[r4], 4+var_4[sp]
  FFF400F3  5803              movu.b  4+var_4[sp], r3
  FFF400F5  6213              add     #1, r3
  FFF400F7  C303              mov.b   r3, 4+var_4[sp]
  FFF400F9  B00B              movu.b  4+var_3[sp], r3
  FFF400FB  6213              add     #1, r3
  FFF400FD  800B              mov.b   r3, 4+var_3[sp]
  FFF400FF  D40409            mov.w   4+var_4[sp], 12h[r4]
  FFF40102  D1400A            mov.w   14h[r4], 4+var_4[sp]
  FFF40105  5803              movu.b  4+var_4[sp], r3
  FFF40107  6213              add     #1, r3
  FFF40109  C303              mov.b   r3, 4+var_4[sp]
  FFF4010B  B00B              movu.b  4+var_3[sp], r3
  FFF4010D  6213              add     #1, r3
  FFF4010F  800B              mov.b   r3, 4+var_3[sp]
  FFF40111  D4040A            mov.w   4+var_4[sp], 14h[r4]
  FFF40114  D1400B            mov.w   16h[r4], 4+var_4[sp]
  FFF40117  5803              movu.b  4+var_4[sp], r3
  FFF40119  6213              add     #1, r3
  FFF4011B  C303              mov.b   r3, 4+var_4[sp]
  FFF4011D  B00B              movu.b  4+var_3[sp], r3
  FFF4011F  6213              add     #1, r3
  FFF40121  800B              mov.b   r3, 4+var_3[sp]
  FFF40123  D4040B            mov.w   4+var_4[sp], 16h[r4]
  FFF40126  D1400C            mov.w   18h[r4], 4+var_4[sp]
  FFF40129  5805              movu.b  4+var_4[sp], r5
  FFF4012B  6215              add     #1, r5
  FFF4012D  C305              mov.b   r5, 4+var_4[sp]
  FFF4012F  B00D              movu.b  4+var_3[sp], r5
  FFF40131  6215              add     #1, r5
  FFF40133  800D              mov.b   r5, 4+var_3[sp]
  FFF40135  D4040C            mov.w   4+var_4[sp], 18h[r4]
  FFF40138  FB425DDA0000      mov.l   #byte_DA5D, r4  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF4013E  5845              movu.b  [r4], r5
  FFF40140  7555FF            cmp     #-1, r5
  FFF40143  2808              bge.b   loc_FFF4014B  ; XREF OUT: 0xFFF4014B:loc_FFF4014B
  FFF40145  5845              movu.b  [r4], r5
  FFF40147  6215              add     #1, r5
  FFF40149  C345              mov.b   r5, [r4]
loc_FFF4014B:
  ; XREF IN: 0xFFF40143(Code_Near_Jump)
  FFF4014B  B04D              movu.b  1[r4], r5
  FFF4014D  7555FF            cmp     #-1, r5
  FFF40150  2808              bge.b   loc_FFF40158  ; XREF OUT: 0xFFF40158:loc_FFF40158
  FFF40152  B04D              movu.b  1[r4], r5
  FFF40154  6215              add     #1, r5
  FFF40156  804D              mov.b   r5, 1[r4]
loc_FFF40158:
  ; XREF IN: 0xFFF40150(Code_Near_Jump)
  FFF40158  B0C5              movu.b  2[r4], r5
  FFF4015A  7555FF            cmp     #-1, r5
  FFF4015D  2808              bge.b   loc_FFF40165  ; XREF OUT: 0xFFF40165:loc_FFF40165
  FFF4015F  B0C5              movu.b  2[r4], r5
  FFF40161  6215              add     #1, r5
  FFF40163  80C5              mov.b   r5, 2[r4]
loc_FFF40165:
  ; XREF IN: 0xFFF4015D(Code_Near_Jump)
  FFF40165  05790600          bsr.a   sub_FFF407DE  ; XREF OUT: 0xFFF407DE:sub_FFF407DE
  FFF40169  FB4204370000      mov.l   #byte_3704, r4  ; XREF OUT: 0x00003704:byte_3704
  FFF4016F  5C45              movu.w  [r4], r5
  FFF40171  6215              add     #1, r5
  FFF40173  D345              mov.w   r5, [r4]
  FFF40175  B84D              movu.w  2[r4], r5
  FFF40177  6215              add     #1, r5
  FFF40179  904D              mov.w   r5, 2[r4]
loc_FFF4017B:
  ; XREF IN: 0xFFF40044(Code_Near_Jump)
  FFF4017B  7C26              btst    #2, r6
  FFF4017D  3B9D02            bne.w   loc_FFF4041A  ; XREF OUT: 0xFFF4041A:loc_FFF4041A
  FFF40180  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF40186  D040              mov.w   [r4], 4+var_4[sp]
  FFF40188  5805              movu.b  4+var_4[sp], r5
  FFF4018A  6215              add     #1, r5
  FFF4018C  C305              mov.b   r5, 4+var_4[sp]
  FFF4018E  B00D              movu.b  4+var_3[sp], r5
  FFF40190  6215              add     #1, r5
  FFF40192  800D              mov.b   r5, 4+var_3[sp]
  FFF40194  D004              mov.w   4+var_4[sp], [r4]
  FFF40196  D14001            mov.w   2[r4], 4+var_4[sp]
  FFF40199  5803              movu.b  4+var_4[sp], r3
  FFF4019B  6213              add     #1, r3
  FFF4019D  C303              mov.b   r3, 4+var_4[sp]
  FFF4019F  B00B              movu.b  4+var_3[sp], r3
  FFF401A1  6213              add     #1, r3
  FFF401A3  800B              mov.b   r3, 4+var_3[sp]
  FFF401A5  D40401            mov.w   4+var_4[sp], 2[r4]
  FFF401A8  D14002            mov.w   4[r4], 4+var_4[sp]
  FFF401AB  5803              movu.b  4+var_4[sp], r3
  FFF401AD  6213              add     #1, r3
  FFF401AF  C303              mov.b   r3, 4+var_4[sp]
  FFF401B1  B00B              movu.b  4+var_3[sp], r3
  FFF401B3  6213              add     #1, r3
  FFF401B5  800B              mov.b   r3, 4+var_3[sp]
  FFF401B7  D40402            mov.w   4+var_4[sp], 4[r4]
  FFF401BA  D14003            mov.w   6[r4], 4+var_4[sp]
  FFF401BD  5803              movu.b  4+var_4[sp], r3
  FFF401BF  6213              add     #1, r3
  FFF401C1  C303              mov.b   r3, 4+var_4[sp]
  FFF401C3  B00B              movu.b  4+var_3[sp], r3
  FFF401C5  6213              add     #1, r3
  FFF401C7  800B              mov.b   r3, 4+var_3[sp]
  FFF401C9  D40403            mov.w   4+var_4[sp], 6[r4]
  FFF401CC  D14004            mov.w   8[r4], 4+var_4[sp]
  FFF401CF  5803              movu.b  4+var_4[sp], r3
  FFF401D1  6213              add     #1, r3
  FFF401D3  C303              mov.b   r3, 4+var_4[sp]
  FFF401D5  B00B              movu.b  4+var_3[sp], r3
  FFF401D7  6213              add     #1, r3
  FFF401D9  800B              mov.b   r3, 4+var_3[sp]
  FFF401DB  D40404            mov.w   4+var_4[sp], 8[r4]
  FFF401DE  D14005            mov.w   0Ah[r4], 4+var_4[sp]
  FFF401E1  5803              movu.b  4+var_4[sp], r3
  FFF401E3  6213              add     #1, r3
  FFF401E5  C303              mov.b   r3, 4+var_4[sp]
  FFF401E7  B00B              movu.b  4+var_3[sp], r3
  FFF401E9  6213              add     #1, r3
  FFF401EB  800B              mov.b   r3, 4+var_3[sp]
  FFF401ED  D40405            mov.w   4+var_4[sp], 0Ah[r4]
  FFF401F0  D14006            mov.w   0Ch[r4], 4+var_4[sp]
  FFF401F3  5803              movu.b  4+var_4[sp], r3
  FFF401F5  6213              add     #1, r3
  FFF401F7  C303              mov.b   r3, 4+var_4[sp]
  FFF401F9  B00B              movu.b  4+var_3[sp], r3
  FFF401FB  6213              add     #1, r3
  FFF401FD  800B              mov.b   r3, 4+var_3[sp]
  FFF401FF  D40406            mov.w   4+var_4[sp], 0Ch[r4]
  FFF40202  D14007            mov.w   0Eh[r4], 4+var_4[sp]
  FFF40205  5803              movu.b  4+var_4[sp], r3
  FFF40207  6213              add     #1, r3
  FFF40209  C303              mov.b   r3, 4+var_4[sp]
  FFF4020B  B00B              movu.b  4+var_3[sp], r3
  FFF4020D  6213              add     #1, r3
  FFF4020F  800B              mov.b   r3, 4+var_3[sp]
  FFF40211  D40407            mov.w   4+var_4[sp], 0Eh[r4]
  FFF40214  D14008            mov.w   10h[r4], 4+var_4[sp]
  FFF40217  5803              movu.b  4+var_4[sp], r3
  FFF40219  6213              add     #1, r3
  FFF4021B  C303              mov.b   r3, 4+var_4[sp]
  FFF4021D  B00B              movu.b  4+var_3[sp], r3
  FFF4021F  6213              add     #1, r3
  FFF40221  800B              mov.b   r3, 4+var_3[sp]
  FFF40223  D40408            mov.w   4+var_4[sp], 10h[r4]
  FFF40226  D14009            mov.w   12h[r4], 4+var_4[sp]
  FFF40229  5803              movu.b  4+var_4[sp], r3
  FFF4022B  6213              add     #1, r3
  FFF4022D  C303              mov.b   r3, 4+var_4[sp]
  FFF4022F  B00B              movu.b  4+var_3[sp], r3
  FFF40231  6213              add     #1, r3
  FFF40233  800B              mov.b   r3, 4+var_3[sp]
  FFF40235  D40409            mov.w   4+var_4[sp], 12h[r4]
  FFF40238  D1400A            mov.w   14h[r4], 4+var_4[sp]
  FFF4023B  5805              movu.b  4+var_4[sp], r5
  FFF4023D  FB3241DA0000      mov.l   #byte_DA41, r3  ; XREF OUT: 0x0000DA41:byte_DA41
  FFF40243  6215              add     #1, r5
  FFF40245  C305              mov.b   r5, 4+var_4[sp]
  FFF40247  B00D              movu.b  4+var_3[sp], r5
  FFF40249  6215              add     #1, r5
  FFF4024B  800D              mov.b   r5, 4+var_3[sp]
  FFF4024D  D4040A            mov.w   4+var_4[sp], 14h[r4]
  FFF40250  FB42201A0100      mov.l   #byte_11A20, r4  ; XREF OUT: 0x00011A20:byte_11A20
  FFF40256  B04D              movu.b  1[r4], r5
  FFF40258  6215              add     #1, r5
  FFF4025A  804D              mov.b   r5, 1[r4]
  FFF4025C  B0C5              movu.b  2[r4], r5
  FFF4025E  6215              add     #1, r5
  FFF40260  80C5              mov.b   r5, 2[r4]
  FFF40262  5835              movu.b  [r3], r5
  FFF40264  6105              cmp     #0, r5
  FFF40266  17                beq.s   loc_FFF4026D  ; XREF OUT: 0xFFF4026D:loc_FFF4026D
  FFF40267  5835              movu.b  [r3], r5
  FFF40269  6015              sub     #1, r5
  FFF4026B  C335              mov.b   r5, [r3]
loc_FFF4026D:
  ; XREF IN: 0xFFF40266(Code_Near_Jump)
  FFF4026D  FB3242DA0000      mov.l   #byte_DA42, r3  ; XREF OUT: 0x0000DA42:byte_DA42
  FFF40273  5835              movu.b  [r3], r5
  FFF40275  6105              cmp     #0, r5
  FFF40277  17                beq.s   loc_FFF4027E  ; XREF OUT: 0xFFF4027E:loc_FFF4027E
  FFF40278  5834              movu.b  [r3], r4
  FFF4027A  6014              sub     #1, r4
  FFF4027C  C334              mov.b   r4, [r3]
loc_FFF4027E:
  ; XREF IN: 0xFFF40277(Code_Near_Jump)
  FFF4027E  FB32F8360000      mov.l   #byte_36F8, r3  ; XREF OUT: 0x000036F8:byte_36F8
  FFF40284  5C35              movu.w  [r3], r5
  FFF40286  6105              cmp     #0, r5
  FFF40288  17                beq.s   loc_FFF4028F  ; XREF OUT: 0xFFF4028F:loc_FFF4028F
  FFF40289  5C34              movu.w  [r3], r4
  FFF4028B  6014              sub     #1, r4
  FFF4028D  D334              mov.w   r4, [r3]
loc_FFF4028F:
  ; XREF IN: 0xFFF40288(Code_Near_Jump)
  FFF4028F  FB32FA360000      mov.l   #byte_36FA, r3  ; XREF OUT: 0x000036FA:byte_36FA
  FFF40295  5C35              movu.w  [r3], r5
  FFF40297  6105              cmp     #0, r5
  FFF40299  17                beq.s   loc_FFF402A0  ; XREF OUT: 0xFFF402A0:loc_FFF402A0
  FFF4029A  5C35              movu.w  [r3], r5
  FFF4029C  6015              sub     #1, r5
  FFF4029E  D335              mov.w   r5, [r3]
loc_FFF402A0:
  ; XREF IN: 0xFFF40299(Code_Near_Jump)
  FFF402A0  FB32FC360000      mov.l   #byte_36FC, r3  ; XREF OUT: 0x000036FC:byte_36FC
  FFF402A6  5C35              movu.w  [r3], r5
  FFF402A8  6105              cmp     #0, r5
  FFF402AA  17                beq.s   loc_FFF402B1  ; XREF OUT: 0xFFF402B1:loc_FFF402B1
  FFF402AB  5C34              movu.w  [r3], r4
  FFF402AD  6014              sub     #1, r4
  FFF402AF  D334              mov.w   r4, [r3]
loc_FFF402B1:
  ; XREF IN: 0xFFF402AA(Code_Near_Jump)
  FFF402B1  FB32FE360000      mov.l   #byte_36FE, r3  ; XREF OUT: 0x000036FE:byte_36FE
  FFF402B7  5C34              movu.w  [r3], r4
  FFF402B9  6214              add     #1, r4
  FFF402BB  D334              mov.w   r4, [r3]
  FFF402BD  FB3200370000      mov.l   #byte_3700, r3  ; XREF OUT: 0x00003700:byte_3700
  FFF402C3  5C35              movu.w  [r3], r5
  FFF402C5  6215              add     #1, r5
  FFF402C7  D335              mov.w   r5, [r3]
  FFF402C9  FB3202370000      mov.l   #byte_3702, r3  ; XREF OUT: 0x00003702:byte_3702
  FFF402CF  5C34              movu.w  [r3], r4
  FFF402D1  6214              add     #1, r4
  FFF402D3  D334              mov.w   r4, [r3]
  FFF402D5  7556C8            cmp     #-38h, r6
  FFF402D8  3B4201            bne.w   loc_FFF4041A  ; XREF OUT: 0xFFF4041A:loc_FFF4041A
  FFF402DB  FB4261DA0000      mov.l   #byte_DA61, r4  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF402E1  D040              mov.w   [r4], 4+var_4[sp]
  FFF402E3  5805              movu.b  4+var_4[sp], r5
  FFF402E5  FB2278DA0000      mov.l   #byte_DA78, r2  ; XREF OUT: 0x0000DA78:byte_DA78
  FFF402EB  6215              add     #1, r5
  FFF402ED  C305              mov.b   r5, 4+var_4[sp]
  FFF402EF  B00D              movu.b  4+var_3[sp], r5
  FFF402F1  F82400            mov.b   #0, [r2]
  FFF402F4  6215              add     #1, r5
  FFF402F6  800D              mov.b   r5, 4+var_3[sp]
  FFF402F8  D004              mov.w   4+var_4[sp], [r4]
  FFF402FA  D14001            mov.w   2[r4], 4+var_4[sp]
  FFF402FD  5803              movu.b  4+var_4[sp], r3
  FFF402FF  6213              add     #1, r3
  FFF40301  C303              mov.b   r3, 4+var_4[sp]
  FFF40303  B00B              movu.b  4+var_3[sp], r3
  FFF40305  6213              add     #1, r3
  FFF40307  800B              mov.b   r3, 4+var_3[sp]
  FFF40309  D40401            mov.w   4+var_4[sp], 2[r4]
  FFF4030C  D14002            mov.w   4[r4], 4+var_4[sp]
  FFF4030F  5803              movu.b  4+var_4[sp], r3
  FFF40311  6213              add     #1, r3
  FFF40313  C303              mov.b   r3, 4+var_4[sp]
  FFF40315  B00B              movu.b  4+var_3[sp], r3
  FFF40317  6213              add     #1, r3
  FFF40319  800B              mov.b   r3, 4+var_3[sp]
  FFF4031B  D40402            mov.w   4+var_4[sp], 4[r4]
  FFF4031E  D14003            mov.w   6[r4], 4+var_4[sp]
  FFF40321  5803              movu.b  4+var_4[sp], r3
  FFF40323  6213              add     #1, r3
  FFF40325  C303              mov.b   r3, 4+var_4[sp]
  FFF40327  B00B              movu.b  4+var_3[sp], r3
  FFF40329  6213              add     #1, r3
  FFF4032B  800B              mov.b   r3, 4+var_3[sp]
  FFF4032D  D40403            mov.w   4+var_4[sp], 6[r4]
  FFF40330  D14004            mov.w   8[r4], 4+var_4[sp]
  FFF40333  5803              movu.b  4+var_4[sp], r3
  FFF40335  6213              add     #1, r3
  FFF40337  C303              mov.b   r3, 4+var_4[sp]
  FFF40339  B00B              movu.b  4+var_3[sp], r3
  FFF4033B  6213              add     #1, r3
  FFF4033D  800B              mov.b   r3, 4+var_3[sp]
  FFF4033F  D40404            mov.w   4+var_4[sp], 8[r4]
  FFF40342  D14005            mov.w   0Ah[r4], 4+var_4[sp]
  FFF40345  5803              movu.b  4+var_4[sp], r3
  FFF40347  6213              add     #1, r3
  FFF40349  C303              mov.b   r3, 4+var_4[sp]
  FFF4034B  B00B              movu.b  4+var_3[sp], r3
  FFF4034D  6213              add     #1, r3
  FFF4034F  800B              mov.b   r3, 4+var_3[sp]
  FFF40351  D40405            mov.w   4+var_4[sp], 0Ah[r4]
  FFF40354  B345              movu.b  0Ch[r4], r5
  FFF40356  6215              add     #1, r5
  FFF40358  8345              mov.b   r5, 0Ch[r4]
  FFF4035A  FB426FDA0000      mov.l   #byte_DA6F, r4  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF40360  5845              movu.b  [r4], r5
  FFF40362  7555FF            cmp     #-1, r5
  FFF40365  2808              bge.b   loc_FFF4036D  ; XREF OUT: 0xFFF4036D:loc_FFF4036D
  FFF40367  5845              movu.b  [r4], r5
  FFF40369  6215              add     #1, r5
  FFF4036B  C345              mov.b   r5, [r4]
loc_FFF4036D:
  ; XREF IN: 0xFFF40365(Code_Near_Jump)
  FFF4036D  B04D              movu.b  1[r4], r5
  FFF4036F  7555FF            cmp     #-1, r5
  FFF40372  2808              bge.b   loc_FFF4037A  ; XREF OUT: 0xFFF4037A:loc_FFF4037A
  FFF40374  B04D              movu.b  1[r4], r5
  FFF40376  6215              add     #1, r5
  FFF40378  804D              mov.b   r5, 1[r4]
loc_FFF4037A:
  ; XREF IN: 0xFFF40372(Code_Near_Jump)
  FFF4037A  B0C5              movu.b  2[r4], r5
  FFF4037C  7555FF            cmp     #-1, r5
  FFF4037F  2808              bge.b   loc_FFF40387  ; XREF OUT: 0xFFF40387:loc_FFF40387
  FFF40381  B0C5              movu.b  2[r4], r5
  FFF40383  6215              add     #1, r5
  FFF40385  80C5              mov.b   r5, 2[r4]
loc_FFF40387:
  ; XREF IN: 0xFFF4037F(Code_Near_Jump)
  FFF40387  B0CD              movu.b  3[r4], r5
  FFF40389  7555FF            cmp     #-1, r5
  FFF4038C  2808              bge.b   loc_FFF40394  ; XREF OUT: 0xFFF40394:loc_FFF40394
  FFF4038E  B0CD              movu.b  3[r4], r5
  FFF40390  6215              add     #1, r5
  FFF40392  80CD              mov.b   r5, 3[r4]
loc_FFF40394:
  ; XREF IN: 0xFFF4038C(Code_Near_Jump)
  FFF40394  B145              movu.b  4[r4], r5
  FFF40396  7555FF            cmp     #-1, r5
  FFF40399  2808              bge.b   loc_FFF403A1  ; XREF OUT: 0xFFF403A1:loc_FFF403A1
  FFF4039B  B145              movu.b  4[r4], r5
  FFF4039D  6215              add     #1, r5
  FFF4039F  8145              mov.b   r5, 4[r4]
loc_FFF403A1:
  ; XREF IN: 0xFFF40399(Code_Near_Jump)
  FFF403A1  B14D              movu.b  5[r4], r5
  FFF403A3  7555FF            cmp     #-1, r5
  FFF403A6  2808              bge.b   loc_FFF403AE  ; XREF OUT: 0xFFF403AE:loc_FFF403AE
  FFF403A8  B14D              movu.b  5[r4], r5
  FFF403AA  6215              add     #1, r5
  FFF403AC  814D              mov.b   r5, 5[r4]
loc_FFF403AE:
  ; XREF IN: 0xFFF403A6(Code_Near_Jump)
  FFF403AE  FB3275DA0000      mov.l   #byte_DA75, r3  ; XREF OUT: 0x0000DA75:byte_DA75
  FFF403B4  5835              movu.b  [r3], r5
  FFF403B6  6105              cmp     #0, r5
  FFF403B8  17                beq.s   loc_FFF403BF  ; XREF OUT: 0xFFF403BF:loc_FFF403BF
  FFF403B9  5835              movu.b  [r3], r5
  FFF403BB  6015              sub     #1, r5
  FFF403BD  C335              mov.b   r5, [r3]
loc_FFF403BF:
  ; XREF IN: 0xFFF403B8(Code_Near_Jump)
  FFF403BF  FB3276DA0000      mov.l   #byte_DA76, r3  ; XREF OUT: 0x0000DA76:byte_DA76
  FFF403C5  5835              movu.b  [r3], r5
  FFF403C7  6105              cmp     #0, r5
  FFF403C9  17                beq.s   loc_FFF403D0  ; XREF OUT: 0xFFF403D0:loc_FFF403D0
  FFF403CA  5835              movu.b  [r3], r5
  FFF403CC  6015              sub     #1, r5
  FFF403CE  C335              mov.b   r5, [r3]
loc_FFF403D0:
  ; XREF IN: 0xFFF403C9(Code_Near_Jump)
  FFF403D0  FB3277DA0000      mov.l   #byte_DA77, r3  ; XREF OUT: 0x0000DA77:byte_DA77
  FFF403D6  5835              movu.b  [r3], r5
  FFF403D8  6105              cmp     #0, r5
  FFF403DA  17                beq.s   loc_FFF403E1  ; XREF OUT: 0xFFF403E1:loc_FFF403E1
  FFF403DB  5834              movu.b  [r3], r4
  FFF403DD  6014              sub     #1, r4
  FFF403DF  C334              mov.b   r4, [r3]
loc_FFF403E1:
  ; XREF IN: 0xFFF403DA(Code_Near_Jump)
  FFF403E1  FB4208370000      mov.l   #byte_3708, r4  ; XREF OUT: 0x00003708:byte_3708
  FFF403E7  5C45              movu.w  [r4], r5
  FFF403E9  FB3212370000      mov.l   #byte_3712, r3  ; XREF OUT: 0x00003712:byte_3712
  FFF403EF  6215              add     #1, r5
  FFF403F1  D345              mov.w   r5, [r4]
  FFF403F3  B84D              movu.w  2[r4], r5
  FFF403F5  6215              add     #1, r5
  FFF403F7  904D              mov.w   r5, 2[r4]
  FFF403F9  B8C5              movu.w  4[r4], r5
  FFF403FB  6215              add     #1, r5
  FFF403FD  90C5              mov.w   r5, 4[r4]
  FFF403FF  B8CD              movu.w  6[r4], r5
  FFF40401  6215              add     #1, r5
  FFF40403  90CD              mov.w   r5, 6[r4]
  FFF40405  B945              movu.w  8[r4], r5
  FFF40407  6215              add     #1, r5
  FFF40409  9145              mov.w   r5, 8[r4]
  FFF4040B  5C35              movu.w  [r3], r5
  FFF4040D  715401            add     #1, r5, r4
  FFF40410  D334              mov.w   r4, [r3]
  FFF40412  08                bra.s   loc_FFF4041A  ; XREF OUT: 0xFFF4041A:loc_FFF4041A
loc_FFF40413:
  ; XREF IN: 0xFFF3FE5D(Code_Near_Jump)
  FFF40413  050A3AFD          bsr.a   sub_FFF13E1D  ; XREF OUT: 0xFFF13E1D:sub_FFF13E1D
  FFF40417  3F6602            rtsd    #8, r6-r6
loc_FFF4041A:
  ; XREF IN: 0xFFF3FF6E(Code_Near_Jump), 0xFFF4017D(Code_Near_Jump), 0xFFF402D8(Code_Near_Jump), 0xFFF40412(Code_Near_Jump)
  FFF4041A  055B2201          bsr.a   sub_FFF52675  ; XREF OUT: 0xFFF52675:sub_FFF52675
  FFF4041E  3F6602            rtsd    #8, r6-r6
