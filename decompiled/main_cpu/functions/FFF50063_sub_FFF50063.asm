; ============================================================================
; Function: sub_FFF50063
; Address:  0xFFF50063 - 0xFFF50296 (size=563 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF504F8 (sub_FFF504F8) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF4FF5A (sub_FFF4FF5A) [Code_Near_Call]
;   -> 0xFFF54F43 (sub_FFF54F43) [Code_Near_Call]
;   -> 0xFFF52E6D (sub_FFF52E6D) [Code_Near_Call]
;   -> 0xFFF52E75 (sub_FFF52E75) [Code_Near_Call]
;   -> 0xFFF46306 (sub_FFF46306) [Code_Near_Call]
;   -> 0xFFF503AE (sub_FFF503AE) [Code_Near_Call]
;   -> 0xFFF4FEBC (sub_FFF4FEBC) [Code_Near_Call]
;   -> 0xFFF4FF8F (sub_FFF4FF8F) [Code_Near_Call]
;   -> 0xFFF50296 (sub_FFF50296) [Code_Near_Call]
;   -> 0xFFF502BD (sub_FFF502BD) [Code_Near_Call]
;   -> 0xFFF52B27 (sub_FFF52B27) [Code_Near_Call]
; ============================================================================

sub_FFF50063:
  ; XREF IN: 0xFFF504F8(Code_Near_Call)
  FFF50063  6E6D              pushm   r6-r13
  FFF50065  6040              sub     #4, sp
  FFF50067  FB6210E90000      mov.l   #byte_E910, r6  ; XREF OUT: 0x0000E910:byte_E910
  FFF5006D  5864              movu.b  [r6], r4
  FFF5006F  6608              mov.l   #0, r8
  FFF50071  FB7220C30000      mov.l   #byte_C320, r7  ; XREF OUT: 0x0000C320:byte_C320
  FFF50077  EF8D              mov.l   r8, r13
  FFF50079  EF89              mov.l   r8, r9
  FFF5007B  EF8B              mov.l   r8, r11
  FFF5007D  EF8A              mov.l   r8, r10
  FFF5007F  EF8C              mov.l   r8, r12
  FFF50081  C308              mov.b   r8, 4+var_4[sp]
  FFF50083  4474              cmp     [r7], r4
  FFF50085  2113              bne.b   loc_FFF50098  ; XREF OUT: 0xFFF50098:loc_FFF50098
  FFF50087  FB520FE90000      mov.l   #byte_E90F, r5  ; XREF OUT: 0x0000E90F:byte_E90F
  FFF5008D  5856              movu.b  [r5], r6
  FFF5008F  6611              mov.l   #1, r1
  FFF50091  39C9FE            bsr.w   sub_FFF4FF5A  ; XREF OUT: 0xFFF4FF5A:sub_FFF4FF5A
  FFF50094  4716              cmp     r1, r6
  FFF50096  202A              beq.b   loc_FFF500C0  ; XREF OUT: 0xFFF500C0:loc_FFF500C0
loc_FFF50098:
  ; XREF IN: 0xFFF50085(Code_Near_Jump)
  FFF50098  FBF214E90000      mov.l   #byte_E914, r15  ; XREF OUT: 0x0000E914:byte_E914
  FFF5009E  58F5              movu.b  [r15], r5
  FFF500A0  6618              mov.l   #1, r8
  FFF500A2  6125              cmp     #2, r5
  FFF500A4  1A                bne.s   loc_FFF500AE  ; XREF OUT: 0xFFF500AE:loc_FFF500AE
  FFF500A5  5875              movu.b  [r7], r5
  FFF500A7  6125              cmp     #2, r5
  FFF500A9  1D                bne.s   loc_FFF500AE  ; XREF OUT: 0xFFF500AE:loc_FFF500AE
  FFF500AA  661A              mov.l   #1, r10
  FFF500AC  2E14              bra.b   loc_FFF500C0  ; XREF OUT: 0xFFF500C0:loc_FFF500C0
loc_FFF500AE:
  ; XREF IN: 0xFFF500A4(Code_Near_Jump), 0xFFF500A9(Code_Near_Jump)
  FFF500AE  FB6210E90000      mov.l   #byte_E910, r6  ; XREF OUT: 0x0000E910:byte_E910
  FFF500B4  5865              movu.b  [r6], r5
  FFF500B6  6125              cmp     #2, r5
  FFF500B8  18                bne.s   loc_FFF500C0  ; XREF OUT: 0xFFF500C0:loc_FFF500C0
  FFF500B9  5875              movu.b  [r7], r5
  FFF500BB  6125              cmp     #2, r5
  FFF500BD  13                beq.s   loc_FFF500C0  ; XREF OUT: 0xFFF500C0:loc_FFF500C0
  FFF500BE  6619              mov.l   #1, r9
loc_FFF500C0:
  ; XREF IN: 0xFFF50096(Code_Near_Jump), 0xFFF500AC(Code_Near_Jump), 0xFFF500B8(Code_Near_Jump), 0xFFF500BD(Code_Near_Jump)
  FFF500C0  FBF214E90000      mov.l   #byte_E914, r15  ; XREF OUT: 0x0000E914:byte_E914
  FFF500C6  58F4              movu.b  [r15], r4
  FFF500C8  457401            cmp     1[r7], r4
  FFF500CB  2113              bne.b   loc_FFF500DE  ; XREF OUT: 0xFFF500DE:loc_FFF500DE
  FFF500CD  FB5213E90000      mov.l   #byte_E913, r5  ; XREF OUT: 0x0000E913:byte_E913
  FFF500D3  5856              movu.b  [r5], r6
  FFF500D5  6621              mov.l   #2, r1
  FFF500D7  3983FE            bsr.w   sub_FFF4FF5A  ; XREF OUT: 0xFFF4FF5A:sub_FFF4FF5A
  FFF500DA  4716              cmp     r1, r6
  FFF500DC  202A              beq.b   loc_FFF50106  ; XREF OUT: 0xFFF50106:loc_FFF50106
loc_FFF500DE:
  ; XREF IN: 0xFFF500CB(Code_Near_Jump)
  FFF500DE  FB6210E90000      mov.l   #byte_E910, r6  ; XREF OUT: 0x0000E910:byte_E910
  FFF500E4  5865              movu.b  [r6], r5
  FFF500E6  661B              mov.l   #1, r11
  FFF500E8  6125              cmp     #2, r5
  FFF500EA  1A                bne.s   loc_FFF500F4  ; XREF OUT: 0xFFF500F4:loc_FFF500F4
  FFF500EB  B07D              movu.b  1[r7], r5
  FFF500ED  6125              cmp     #2, r5
  FFF500EF  1D                bne.s   loc_FFF500F4  ; XREF OUT: 0xFFF500F4:loc_FFF500F4
  FFF500F0  661D              mov.l   #1, r13
  FFF500F2  2E14              bra.b   loc_FFF50106  ; XREF OUT: 0xFFF50106:loc_FFF50106
loc_FFF500F4:
  ; XREF IN: 0xFFF500EA(Code_Near_Jump), 0xFFF500EF(Code_Near_Jump)
  FFF500F4  FBF214E90000      mov.l   #byte_E914, r15  ; XREF OUT: 0x0000E914:byte_E914
  FFF500FA  58F5              movu.b  [r15], r5
  FFF500FC  6125              cmp     #2, r5
  FFF500FE  18                bne.s   loc_FFF50106  ; XREF OUT: 0xFFF50106:loc_FFF50106
  FFF500FF  B07D              movu.b  1[r7], r5
  FFF50101  6125              cmp     #2, r5
  FFF50103  13                beq.s   loc_FFF50106  ; XREF OUT: 0xFFF50106:loc_FFF50106
  FFF50104  661C              mov.l   #1, r12
loc_FFF50106:
  ; XREF IN: 0xFFF500DC(Code_Near_Jump), 0xFFF500F2(Code_Near_Jump), 0xFFF500FE(Code_Near_Jump), 0xFFF50103(Code_Near_Jump)
  FFF50106  053D4E00          bsr.a   sub_FFF54F43  ; XREF OUT: 0xFFF54F43:sub_FFF54F43
  FFF5010A  FB4217E90000      mov.l   #byte_E917, r4  ; XREF OUT: 0x0000E917:byte_E917
  FFF50110  4441              cmp     [r4], r1
  FFF50112  14                beq.s   loc_FFF50116  ; XREF OUT: 0xFFF50116:loc_FFF50116
  FFF50113  F80401            mov.b   #1, 4+var_4[sp]
loc_FFF50116:
  ; XREF IN: 0xFFF50112(Code_Near_Jump)
  FFF50116  05572D00          bsr.a   sub_FFF52E6D  ; XREF OUT: 0xFFF52E6D:sub_FFF52E6D
  FFF5011A  FB5E708208        mov.l   #SCI6_BASE, r5  ; XREF OUT: 0x00088270:SCI6_BASE
  FFF5011F  6617              mov.l   #1, r7
  FFF50121  EF16              mov.l   r1, r6
  FFF50123  F55704            btst    #7, 4[r5].b
  FFF50126  15                beq.s   loc_FFF5012B  ; XREF OUT: 0xFFF5012B:loc_FFF5012B
  FFF50127  F55204            btst    #2, 4[r5].b
  FFF5012A  1B                bne.s   loc_FFF5012D  ; XREF OUT: 0xFFF5012D:loc_FFF5012D
loc_FFF5012B:
  ; XREF IN: 0xFFF50126(Code_Near_Jump)
  FFF5012B  6616              mov.l   #1, r6
loc_FFF5012D:
  ; XREF IN: 0xFFF5012A(Code_Near_Jump)
  FFF5012D  05482D00          bsr.a   sub_FFF52E75  ; XREF OUT: 0xFFF52E75:sub_FFF52E75
  FFF50131  FB5E688208        mov.l   #SCI5_BASE, r5  ; XREF OUT: 0x00088268:SCI5_BASE
  FFF50136  F55704            btst    #7, 4[r5].b
  FFF50139  15                beq.s   loc_FFF5013E  ; XREF OUT: 0xFFF5013E:loc_FFF5013E
  FFF5013A  F55204            btst    #2, 4[r5].b
  FFF5013D  1B                bne.s   loc_FFF50140  ; XREF OUT: 0xFFF50140:loc_FFF50140
loc_FFF5013E:
  ; XREF IN: 0xFFF50139(Code_Near_Jump)
  FFF5013E  6611              mov.l   #1, r1
loc_FFF50140:
  ; XREF IN: 0xFFF5013D(Code_Near_Jump)
  FFF50140  6108              cmp     #0, r8
  FFF50142  11                beq.s   loc_FFF5014B  ; XREF OUT: 0xFFF5014B:loc_FFF5014B
  FFF50143  610B              cmp     #0, r11
  FFF50145  16                beq.s   loc_FFF5014B  ; XREF OUT: 0xFFF5014B:loc_FFF5014B
  FFF50146  6106              cmp     #0, r6
  FFF50148  12                beq.s   loc_FFF50152  ; XREF OUT: 0xFFF50152:loc_FFF50152
  FFF50149  2E19              bra.b   loc_FFF50162  ; XREF OUT: 0xFFF50162:loc_FFF50162
loc_FFF5014B:
  ; XREF IN: 0xFFF50142(Code_Near_Jump), 0xFFF50145(Code_Near_Jump)
  FFF5014B  6108              cmp     #0, r8
  FFF5014D  2110              bne.b   loc_FFF5015D  ; XREF OUT: 0xFFF5015D:loc_FFF5015D
  FFF5014F  610B              cmp     #0, r11
  FFF50151  17                beq.s   loc_FFF50158  ; XREF OUT: 0xFFF50158:loc_FFF50158
loc_FFF50152:
  ; XREF IN: 0xFFF50148(Code_Near_Jump)
  FFF50152  6101              cmp     #0, r1
  FFF50154  200C              beq.b   loc_FFF50160  ; XREF OUT: 0xFFF50160:loc_FFF50160
  FFF50156  2E0C              bra.b   loc_FFF50162  ; XREF OUT: 0xFFF50162:loc_FFF50162
loc_FFF50158:
  ; XREF IN: 0xFFF50151(Code_Near_Jump)
  FFF50158  5803              movu.b  4+var_4[sp], r3
  FFF5015A  6103              cmp     #0, r3
  FFF5015C  14                beq.s   loc_FFF50160  ; XREF OUT: 0xFFF50160:loc_FFF50160
loc_FFF5015D:
  ; XREF IN: 0xFFF5014D(Code_Near_Jump)
  FFF5015D  6106              cmp     #0, r6
  FFF5015F  1B                bne.s   loc_FFF50162  ; XREF OUT: 0xFFF50162:loc_FFF50162
loc_FFF50160:
  ; XREF IN: 0xFFF50154(Code_Near_Jump), 0xFFF5015C(Code_Near_Jump)
  FFF50160  6607              mov.l   #0, r7
loc_FFF50162:
  ; XREF IN: 0xFFF50149(Code_Near_Jump), 0xFFF50156(Code_Near_Jump), 0xFFF5015F(Code_Near_Jump)
  FFF50162  6107              cmp     #0, r7
  FFF50164  3B2F01            bne.w   loc_FFF50293  ; XREF OUT: 0xFFF50293:loc_FFF50293
  FFF50167  6108              cmp     #0, r8
  FFF50169  3A8C00            beq.w   loc_FFF501F5  ; XREF OUT: 0xFFF501F5:loc_FFF501F5
  FFF5016C  6109              cmp     #0, r9
  FFF5016E  2040              beq.b   loc_FFF501AE  ; XREF OUT: 0xFFF501AE:loc_FFF501AE
  FFF50170  FB4218E90000      mov.l   #byte_E918, r4  ; XREF OUT: 0x0000E918:byte_E918
  FFF50176  5845              movu.b  [r4], r5
  FFF50178  6105              cmp     #0, r5
  FFF5017A  2118              bne.b   loc_FFF50192  ; XREF OUT: 0xFFF50192:loc_FFF50192
  FFF5017C  058A61FF          bsr.a   sub_FFF46306  ; XREF OUT: 0xFFF46306:sub_FFF46306
  FFF50180  6612              mov.l   #1, r2
  FFF50182  EF21              mov.l   r2, r1
  FFF50184  392A02            bsr.w   sub_FFF503AE  ; XREF OUT: 0xFFF503AE:sub_FFF503AE
  FFF50187  FB4218E90000      mov.l   #byte_E918, r4  ; XREF OUT: 0x0000E918:byte_E918
  FFF5018D  F84401            mov.b   #1, [r4]
  FFF50190  2E65              bra.b   loc_FFF501F5  ; XREF OUT: 0xFFF501F5:loc_FFF501F5
loc_FFF50192:
  ; XREF IN: 0xFFF5017A(Code_Near_Jump)
  FFF50192  392AFD            bsr.w   sub_FFF4FEBC  ; XREF OUT: 0xFFF4FEBC:sub_FFF4FEBC
  FFF50195  6101              cmp     #0, r1
  FFF50197  16                beq.s   loc_FFF5019D  ; XREF OUT: 0xFFF5019D:loc_FFF5019D
  FFF50198  6612              mov.l   #1, r2
  FFF5019A  EF21              mov.l   r2, r1
  FFF5019C  0D                bra.s   loc_FFF501A1  ; XREF OUT: 0xFFF501A1:loc_FFF501A1
loc_FFF5019D:
  ; XREF IN: 0xFFF50197(Code_Near_Jump)
  FFF5019D  6602              mov.l   #0, r2
  FFF5019F  6611              mov.l   #1, r1
loc_FFF501A1:
  ; XREF IN: 0xFFF5019C(Code_Near_Jump)
  FFF501A1  39EEFD            bsr.w   sub_FFF4FF8F  ; XREF OUT: 0xFFF4FF8F:sub_FFF4FF8F
  FFF501A4  6611              mov.l   #1, r1
  FFF501A6  39F000            bsr.w   sub_FFF50296  ; XREF OUT: 0xFFF50296:sub_FFF50296
  FFF501A9  391401            bsr.w   sub_FFF502BD  ; XREF OUT: 0xFFF502BD:sub_FFF502BD
  FFF501AC  2E40              bra.b   loc_FFF501EC  ; XREF OUT: 0xFFF501EC:loc_FFF501EC
loc_FFF501AE:
  ; XREF IN: 0xFFF5016E(Code_Near_Jump)
  FFF501AE  610A              cmp     #0, r10
  FFF501B0  2010              beq.b   loc_FFF501C0  ; XREF OUT: 0xFFF501C0:loc_FFF501C0
  FFF501B2  FB5216E90000      mov.l   #byte_E916, r5  ; XREF OUT: 0x0000E916:byte_E916
  FFF501B8  5851              movu.b  [r5], r1
  FFF501BA  6602              mov.l   #0, r2
  FFF501BC  056B2900          bsr.a   sub_FFF52B27  ; XREF OUT: 0xFFF52B27:sub_FFF52B27
loc_FFF501C0:
  ; XREF IN: 0xFFF501B0(Code_Near_Jump)
  FFF501C0  39FCFC            bsr.w   sub_FFF4FEBC  ; XREF OUT: 0xFFF4FEBC:sub_FFF4FEBC
  FFF501C3  6101              cmp     #0, r1
  FFF501C5  16                beq.s   loc_FFF501CB  ; XREF OUT: 0xFFF501CB:loc_FFF501CB
  FFF501C6  6612              mov.l   #1, r2
  FFF501C8  EF21              mov.l   r2, r1
  FFF501CA  0D                bra.s   loc_FFF501CF  ; XREF OUT: 0xFFF501CF:loc_FFF501CF
loc_FFF501CB:
  ; XREF IN: 0xFFF501C5(Code_Near_Jump)
  FFF501CB  6602              mov.l   #0, r2
  FFF501CD  6611              mov.l   #1, r1
loc_FFF501CF:
  ; XREF IN: 0xFFF501CA(Code_Near_Jump)
  FFF501CF  39C0FD            bsr.w   sub_FFF4FF8F  ; XREF OUT: 0xFFF4FF8F:sub_FFF4FF8F
  FFF501D2  6611              mov.l   #1, r1
  FFF501D4  39C200            bsr.w   sub_FFF50296  ; XREF OUT: 0xFFF50296:sub_FFF50296
  FFF501D7  39E600            bsr.w   sub_FFF502BD  ; XREF OUT: 0xFFF502BD:sub_FFF502BD
  FFF501DA  FB6210E90000      mov.l   #byte_E910, r6  ; XREF OUT: 0x0000E910:byte_E910
  FFF501E0  5865              movu.b  [r6], r5
  FFF501E2  6125              cmp     #2, r5
  FFF501E4  18                bne.s   loc_FFF501EC  ; XREF OUT: 0xFFF501EC:loc_FFF501EC
  FFF501E5  6612              mov.l   #1, r2
  FFF501E7  EF21              mov.l   r2, r1
  FFF501E9  39C501            bsr.w   sub_FFF503AE  ; XREF OUT: 0xFFF503AE:sub_FFF503AE
loc_FFF501EC:
  ; XREF IN: 0xFFF501AC(Code_Near_Jump), 0xFFF501E4(Code_Near_Jump)
  FFF501EC  FB4218E90000      mov.l   #byte_E918, r4  ; XREF OUT: 0x0000E918:byte_E918
  FFF501F2  F84400            mov.b   #0, [r4]
loc_FFF501F5:
  ; XREF IN: 0xFFF50169(Code_Near_Jump), 0xFFF50190(Code_Near_Jump)
  FFF501F5  610B              cmp     #0, r11
  FFF501F7  2075              beq.b   loc_FFF5026C  ; XREF OUT: 0xFFF5026C:loc_FFF5026C
  FFF501F9  610C              cmp     #0, r12
  FFF501FB  2035              beq.b   loc_FFF50230  ; XREF OUT: 0xFFF50230:loc_FFF50230
  FFF501FD  FB4219E90000      mov.l   #byte_E919, r4  ; XREF OUT: 0x0000E919:byte_E919
  FFF50203  5845              movu.b  [r4], r5
  FFF50205  6105              cmp     #0, r5
  FFF50207  2118              bne.b   loc_FFF5021F  ; XREF OUT: 0xFFF5021F:loc_FFF5021F
  FFF50209  05FD60FF          bsr.a   sub_FFF46306  ; XREF OUT: 0xFFF46306:sub_FFF46306
  FFF5020D  6612              mov.l   #1, r2
  FFF5020F  6621              mov.l   #2, r1
  FFF50211  399D01            bsr.w   sub_FFF503AE  ; XREF OUT: 0xFFF503AE:sub_FFF503AE
  FFF50214  FB4219E90000      mov.l   #byte_E919, r4  ; XREF OUT: 0x0000E919:byte_E919
  FFF5021A  F84401            mov.b   #1, [r4]
  FFF5021D  2E4F              bra.b   loc_FFF5026C  ; XREF OUT: 0xFFF5026C:loc_FFF5026C
loc_FFF5021F:
  ; XREF IN: 0xFFF50207(Code_Near_Jump)
  FFF5021F  6602              mov.l   #0, r2
  FFF50221  6621              mov.l   #2, r1
  FFF50223  396CFD            bsr.w   sub_FFF4FF8F  ; XREF OUT: 0xFFF4FF8F:sub_FFF4FF8F
  FFF50226  6621              mov.l   #2, r1
  FFF50228  396E00            bsr.w   sub_FFF50296  ; XREF OUT: 0xFFF50296:sub_FFF50296
  FFF5022B  399200            bsr.w   sub_FFF502BD  ; XREF OUT: 0xFFF502BD:sub_FFF502BD
  FFF5022E  2E35              bra.b   loc_FFF50263  ; XREF OUT: 0xFFF50263:loc_FFF50263
loc_FFF50230:
  ; XREF IN: 0xFFF501FB(Code_Near_Jump)
  FFF50230  610D              cmp     #0, r13
  FFF50232  2010              beq.b   loc_FFF50242  ; XREF OUT: 0xFFF50242:loc_FFF50242
  FFF50234  FB5212E90000      mov.l   #byte_E912, r5  ; XREF OUT: 0x0000E912:byte_E912
  FFF5023A  5851              movu.b  [r5], r1
  FFF5023C  6602              mov.l   #0, r2
  FFF5023E  05E92800          bsr.a   sub_FFF52B27  ; XREF OUT: 0xFFF52B27:sub_FFF52B27
loc_FFF50242:
  ; XREF IN: 0xFFF50232(Code_Near_Jump)
  FFF50242  6602              mov.l   #0, r2
  FFF50244  6621              mov.l   #2, r1
  FFF50246  3949FD            bsr.w   sub_FFF4FF8F  ; XREF OUT: 0xFFF4FF8F:sub_FFF4FF8F
  FFF50249  6621              mov.l   #2, r1
  FFF5024B  394B00            bsr.w   sub_FFF50296  ; XREF OUT: 0xFFF50296:sub_FFF50296
  FFF5024E  396F00            bsr.w   sub_FFF502BD  ; XREF OUT: 0xFFF502BD:sub_FFF502BD
  FFF50251  FBF214E90000      mov.l   #byte_E914, r15  ; XREF OUT: 0x0000E914:byte_E914
  FFF50257  58F5              movu.b  [r15], r5
  FFF50259  6125              cmp     #2, r5
  FFF5025B  18                bne.s   loc_FFF50263  ; XREF OUT: 0xFFF50263:loc_FFF50263
  FFF5025C  6612              mov.l   #1, r2
  FFF5025E  6621              mov.l   #2, r1
  FFF50260  394E01            bsr.w   sub_FFF503AE  ; XREF OUT: 0xFFF503AE:sub_FFF503AE
loc_FFF50263:
  ; XREF IN: 0xFFF5022E(Code_Near_Jump), 0xFFF5025B(Code_Near_Jump)
  FFF50263  FB4219E90000      mov.l   #byte_E919, r4  ; XREF OUT: 0x0000E919:byte_E919
  FFF50269  F84400            mov.b   #0, [r4]
loc_FFF5026C:
  ; XREF IN: 0xFFF501F7(Code_Near_Jump), 0xFFF5021D(Code_Near_Jump)
  FFF5026C  5803              movu.b  4+var_4[sp], r3
  FFF5026E  6103              cmp     #0, r3
  FFF50270  2023              beq.b   loc_FFF50293  ; XREF OUT: 0xFFF50293:loc_FFF50293
  FFF50272  05D14C00          bsr.a   sub_FFF54F43  ; XREF OUT: 0xFFF54F43:sub_FFF54F43
  FFF50276  FB5217E90000      mov.l   #byte_E917, r5  ; XREF OUT: 0x0000E917:byte_E917
  FFF5027C  C351              mov.b   r1, [r5]
  FFF5027E  393EFC            bsr.w   sub_FFF4FEBC  ; XREF OUT: 0xFFF4FEBC:sub_FFF4FEBC
  FFF50281  6101              cmp     #0, r1
  FFF50283  16                beq.s   loc_FFF50289  ; XREF OUT: 0xFFF50289:loc_FFF50289
  FFF50284  6612              mov.l   #1, r2
  FFF50286  EF21              mov.l   r2, r1
  FFF50288  0D                bra.s   loc_FFF5028D  ; XREF OUT: 0xFFF5028D:loc_FFF5028D
loc_FFF50289:
  ; XREF IN: 0xFFF50283(Code_Near_Jump)
  FFF50289  6602              mov.l   #0, r2
  FFF5028B  6611              mov.l   #1, r1
loc_FFF5028D:
  ; XREF IN: 0xFFF50288(Code_Near_Jump)
  FFF5028D  3902FD            bsr.w   sub_FFF4FF8F  ; XREF OUT: 0xFFF4FF8F:sub_FFF4FF8F
  FFF50290  392D00            bsr.w   sub_FFF502BD  ; XREF OUT: 0xFFF502BD:sub_FFF502BD
loc_FFF50293:
  ; XREF IN: 0xFFF50164(Code_Near_Jump), 0xFFF50270(Code_Near_Jump)
  FFF50293  3F6D09            rtsd    #24h, r6-r13
