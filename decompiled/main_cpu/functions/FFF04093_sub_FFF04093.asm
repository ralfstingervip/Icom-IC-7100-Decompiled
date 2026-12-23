; ============================================================================
; Function: sub_FFF04093
; Address:  0xFFF04093 - 0xFFF041D6 (size=323 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF356A7 (sub_FFF356A7) [Code_Near_Call]
;   -> 0xFFF047E9 (sub_FFF047E9) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Call]
;   -> 0xFFF047D4 (sub_FFF047D4) [Code_Near_Call]
; ============================================================================

sub_FFF04093:
  ; XREF IN: 0xFFF7CFE4(Data_Offset)
  FFF04093  6E68              pushm   r6-r8
  FFF04095  6040              sub     #4, sp
  FFF04097  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0409D  5B18              movu.b  r1, r8
  FFF0409F  B8C5              movu.w  4[r4], r5
  FFF040A1  EF84              mov.l   r8, r4
  FFF040A3  6334              mul     #3, r4
  FFF040A5  755532            cmp     #32h, r5 ; '2'
  FFF040A8  211A              bne.b   loc_FFF040C2  ; XREF OUT: 0xFFF040C2:loc_FFF040C2
  FFF040AA  FB22EE70F9FF      mov.l   #unk_FFF970EE, r2  ; XREF OUT: 0xFFF970EE:unk_FFF970EE
  FFF040B0  4B42              add     r4, r2
  FFF040B2  EF01              mov.l   sp, r1
  FFF040B4  6633              mov.l   #3, r3
  FFF040B6  7F8F              smovf
  FFF040B8  FB52C9D40000      mov.l   #byte_D4C9, r5  ; XREF OUT: 0x0000D4C9:byte_D4C9
  FFF040BE  5C56              movu.w  [r5], r6
  FFF040C0  2E52              bra.b   loc_FFF04112  ; XREF OUT: 0xFFF04112:loc_FFF04112
loc_FFF040C2:
  ; XREF IN: 0xFFF040A8(Code_Near_Jump)
  FFF040C2  755533            cmp     #33h, r5 ; '3'
  FFF040C5  211A              bne.b   loc_FFF040DF  ; XREF OUT: 0xFFF040DF:loc_FFF040DF
  FFF040C7  FB220071F9FF      mov.l   #unk_FFF97100, r2  ; XREF OUT: 0xFFF97100:unk_FFF97100
  FFF040CD  4B42              add     r4, r2
  FFF040CF  EF01              mov.l   sp, r1
  FFF040D1  6633              mov.l   #3, r3
  FFF040D3  7F8F              smovf
  FFF040D5  FB52C9D40000      mov.l   #byte_D4C9, r5  ; XREF OUT: 0x0000D4C9:byte_D4C9
  FFF040DB  B85E              movu.w  2[r5], r6
  FFF040DD  2E35              bra.b   loc_FFF04112  ; XREF OUT: 0xFFF04112:loc_FFF04112
loc_FFF040DF:
  ; XREF IN: 0xFFF040C5(Code_Near_Jump)
  FFF040DF  75553E            cmp     #3Eh, r5 ; '>'
  FFF040E2  211A              bne.b   loc_FFF040FC  ; XREF OUT: 0xFFF040FC:loc_FFF040FC
  FFF040E4  FB221271F9FF      mov.l   #unk_FFF97112, r2  ; XREF OUT: 0xFFF97112:unk_FFF97112
  FFF040EA  4B42              add     r4, r2
  FFF040EC  EF01              mov.l   sp, r1
  FFF040EE  6633              mov.l   #3, r3
  FFF040F0  7F8F              smovf
  FFF040F2  FB52C9D40000      mov.l   #byte_D4C9, r5  ; XREF OUT: 0x0000D4C9:byte_D4C9
  FFF040F8  B8D6              movu.w  4[r5], r6
  FFF040FA  2E18              bra.b   loc_FFF04112  ; XREF OUT: 0xFFF04112:loc_FFF04112
loc_FFF040FC:
  ; XREF IN: 0xFFF040E2(Code_Near_Jump)
  FFF040FC  FB222471F9FF      mov.l   #unk_FFF97124, r2  ; XREF OUT: 0xFFF97124:unk_FFF97124
  FFF04102  4B42              add     r4, r2
  FFF04104  EF01              mov.l   sp, r1
  FFF04106  6633              mov.l   #3, r3
  FFF04108  7F8F              smovf
  FFF0410A  FB52C9D40000      mov.l   #byte_D4C9, r5  ; XREF OUT: 0x0000D4C9:byte_D4C9
  FFF04110  B8DE              movu.w  6[r5], r6
loc_FFF04112:
  ; XREF IN: 0xFFF040C0(Code_Near_Jump), 0xFFF040DD(Code_Near_Jump), 0xFFF040FA(Code_Near_Jump)
  FFF04112  6617              mov.l   #1, r7
  FFF04114  6108              cmp     #0, r8
  FFF04116  211B              bne.b   loc_FFF04131  ; XREF OUT: 0xFFF04131:loc_FFF04131
  FFF04118  FB42202C0000      mov.l   #byte_2C20, r4  ; XREF OUT: 0x00002C20:byte_2C20
  FFF0411E  F84400            mov.b   #0, [r4]
  FFF04121  FB22D1D40000      mov.l   #byte_D4D1, r2  ; XREF OUT: 0x0000D4D1:byte_D4D1
  FFF04127  FB12212C0000      mov.l   #byte_2C21, r1  ; XREF OUT: 0x00002C21:byte_2C21
  FFF0412D  66C3              mov.l   #0Ch, r3
  FFF0412F  7F8F              smovf
loc_FFF04131:
  ; XREF IN: 0xFFF04116(Code_Near_Jump)
  FFF04131  F407              btst    #7, [sp].b
  FFF04133  201D              beq.b   loc_FFF04150  ; XREF OUT: 0xFFF04150:loc_FFF04150
  FFF04135  FB22FA880000      mov.l   #byte_88FA, r2  ; XREF OUT: 0x000088FA:byte_88FA
  FFF0413B  5824              movu.b  [r2], r4
  FFF0413D  7554FF            cmp     #-1, r4
  FFF04140  210C              bne.b   loc_FFF0414C  ; XREF OUT: 0xFFF0414C:loc_FFF0414C
  FFF04142  FB42202C0000      mov.l   #byte_2C20, r4  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04148  F84401            mov.b   #1, [r4]
  FFF0414B  0D                bra.s   loc_FFF04150  ; XREF OUT: 0xFFF04150:loc_FFF04150
loc_FFF0414C:
  ; XREF IN: 0xFFF04140(Code_Near_Jump)
  FFF0414C  6214              add     #1, r4
  FFF0414E  C324              mov.b   r4, [r2]
loc_FFF04150:
  ; XREF IN: 0xFFF04133(Code_Near_Jump), 0xFFF0414B(Code_Near_Jump)
  FFF04150  F406              btst    #6, [sp].b
  FFF04152  2049              beq.b   loc_FFF0419B  ; XREF OUT: 0xFFF0419B:loc_FFF0419B
  FFF04154  05531503          bsr.a   sub_FFF356A7  ; XREF OUT: 0xFFF356A7:sub_FFF356A7
  FFF04158  4761              cmp     r6, r1
  FFF0415A  2921              blt.b   loc_FFF0417B  ; XREF OUT: 0xFFF0417B:loc_FFF0417B
  FFF0415C  B085              movu.b  4+var_2[sp], r5
  FFF0415E  B00C              movu.b  4+var_3[sp], r4
  FFF04160  6865              shlr    #6, r5
  FFF04162  6334              mul     #3, r4
  FFF04164  5B55              movu.b  r5, r5
  FFF04166  FB22FA880000      mov.l   #byte_88FA, r2  ; XREF OUT: 0x000088FA:byte_88FA
  FFF0416C  4B54              add     r5, r4
  FFF0416E  5825              movu.b  [r2], r5
  FFF04170  FB32212C0000      mov.l   #byte_2C21, r3  ; XREF OUT: 0x00002C21:byte_2C21
  FFF04176  FE0435            mov.b   r5, [r4, r3]
  FFF04179  2E22              bra.b   loc_FFF0419B  ; XREF OUT: 0xFFF0419B:loc_FFF0419B
loc_FFF0417B:
  ; XREF IN: 0xFFF0415A(Code_Near_Jump)
  FFF0417B  FB22FA880000      mov.l   #byte_88FA, r2  ; XREF OUT: 0x000088FA:byte_88FA
  FFF04181  5824              movu.b  [r2], r4
  FFF04183  7554FF            cmp     #-1, r4
  FFF04186  210C              bne.b   loc_FFF04192  ; XREF OUT: 0xFFF04192:loc_FFF04192
  FFF04188  FB42202C0000      mov.l   #byte_2C20, r4  ; XREF OUT: 0x00002C20:byte_2C20
  FFF0418E  F84401            mov.b   #1, [r4]
  FFF04191  0A                bra.s   loc_FFF0419B  ; XREF OUT: 0xFFF0419B:loc_FFF0419B
loc_FFF04192:
  ; XREF IN: 0xFFF04186(Code_Near_Jump)
  FFF04192  6214              add     #1, r4
  FFF04194  C324              mov.b   r4, [r2]
  FFF04196  395306            bsr.w   sub_FFF047E9  ; XREF OUT: 0xFFF047E9:sub_FFF047E9
  FFF04199  6607              mov.l   #0, r7
loc_FFF0419B:
  ; XREF IN: 0xFFF04152(Code_Near_Jump), 0xFFF04179(Code_Near_Jump), 0xFFF04191(Code_Near_Jump)
  FFF0419B  6107              cmp     #0, r7
  FFF0419D  2036              beq.b   loc_FFF041D3  ; XREF OUT: 0xFFF041D3:loc_FFF041D3
  FFF0419F  F405              btst    #5, [sp].b
  FFF041A1  202F              beq.b   loc_FFF041D0  ; XREF OUT: 0xFFF041D0:loc_FFF041D0
  FFF041A3  FB42202C0000      mov.l   #byte_2C20, r4  ; XREF OUT: 0x00002C20:byte_2C20
  FFF041A9  5845              movu.b  [r4], r5
  FFF041AB  6105              cmp     #0, r5
  FFF041AD  1D                bne.s   loc_FFF041B2  ; XREF OUT: 0xFFF041B2:loc_FFF041B2
  FFF041AE  F404              btst    #4, [sp].b
  FFF041B0  2020              beq.b   loc_FFF041D0  ; XREF OUT: 0xFFF041D0:loc_FFF041D0
loc_FFF041B2:
  ; XREF IN: 0xFFF041AD(Code_Near_Jump)
  FFF041B2  6621              mov.l   #2, r1
  FFF041B4  6105              cmp     #0, r5
  FFF041B6  2114              bne.b   loc_FFF041CA  ; XREF OUT: 0xFFF041CA:loc_FFF041CA
  FFF041B8  FB22212C0000      mov.l   #byte_2C21, r2  ; XREF OUT: 0x00002C21:byte_2C21
  FFF041BE  FB12D1D40000      mov.l   #byte_D4D1, r1  ; XREF OUT: 0x0000D4D1:byte_D4D1
  FFF041C4  66C3              mov.l   #0Ch, r3
  FFF041C6  7F8F              smovf
  FFF041C8  6611              mov.l   #1, r1
loc_FFF041CA:
  ; XREF IN: 0xFFF041B6(Code_Near_Jump)
  FFF041CA  393206            bsr.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
  FFF041CD  3F6804            rtsd    #10h, r6-r8
loc_FFF041D0:
  ; XREF IN: 0xFFF041A1(Code_Near_Jump), 0xFFF041B0(Code_Near_Jump)
  FFF041D0  390406            bsr.w   sub_FFF047D4  ; XREF OUT: 0xFFF047D4:sub_FFF047D4
loc_FFF041D3:
  ; XREF IN: 0xFFF0419D(Code_Near_Jump)
  FFF041D3  3F6804            rtsd    #10h, r6-r8
