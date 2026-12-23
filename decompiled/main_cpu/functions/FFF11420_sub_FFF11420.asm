; ============================================================================
; Function: sub_FFF11420
; Address:  0xFFF11420 - 0xFFF1178D (size=877 bytes, chunks=1)
; Callees (13):
;   -> 0xFFF54DC9 (sub_FFF54DC9) [Code_Near_Call]
;   -> 0xFFF54932 (sub_FFF54932) [Code_Near_Call]
;   -> 0xFFF4A428 (sub_FFF4A428) [Code_Near_Call]
;   -> 0xFFF2F9C5 (sub_FFF2F9C5) [Code_Near_Call]
;   -> 0xFFF4A49F (sub_FFF4A49F) [Code_Near_Call]
;   -> 0xFFF2FA3C (sub_FFF2FA3C) [Code_Near_Call]
;   -> 0xFFF2FE66 (sub_FFF2FE66) [Code_Near_Call]
;   -> 0xFFF2FB0D (sub_FFF2FB0D) [Code_Near_Call]
;   -> 0xFFF2FFAD (sub_FFF2FFAD) [Code_Near_Call]
;   -> 0xFFF113BD (sub_FFF113BD) [Code_Near_Call]
;   -> 0xFFF26150 (sub_FFF26150) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF123AE (sub_FFF123AE) [Code_Near_Call]
; ============================================================================

sub_FFF11420:
  ; XREF IN: 0xFFF7E4B4(Data_Offset)
  FFF11420  6E6D              pushm   r6-r13
  FFF11422  7100B0            add     #-50h, sp, sp
  FFF11425  FB820FB50000      mov.l   #byte_B50F, r8  ; XREF OUT: 0x0000B50F:byte_B50F
  FFF1142B  059E3904          bsr.a   sub_FFF54DC9  ; XREF OUT: 0xFFF54DC9:sub_FFF54DC9
  FFF1142F  718702            add     #2, r8, r7
  FFF11432  EF16              mov.l   r1, r6
  FFF11434  EF71              mov.l   r7, r1
  FFF11436  66A3              mov.l   #0Ah, r3
  FFF11438  754220            mov.l   #20h, r2 ; ' '
  FFF1143B  7F88              sstr.b
  FFF1143D  71890C            add     #0Ch, r8, r9
  FFF11440  EF91              mov.l   r9, r1
  FFF11442  66B3              mov.l   #0Bh, r3
  FFF11444  754220            mov.l   #20h, r2 ; ' '
  FFF11447  7F88              sstr.b
  FFF11449  718B17            add     #17h, r8, r11
  FFF1144C  EFB1              mov.l   r11, r1
  FFF1144E  6683              mov.l   #8, r3
  FFF11450  754220            mov.l   #20h, r2 ; ' '
  FFF11453  7F88              sstr.b
  FFF11455  718D1F            add     #1Fh, r8, r13
  FFF11458  EFD1              mov.l   r13, r1
  FFF1145A  6673              mov.l   #7, r3
  FFF1145C  754220            mov.l   #20h, r2 ; ' '
  FFF1145F  7F88              sstr.b
  FFF11461  718A26            add     #26h, r8, r10 ; '&'
  FFF11464  EFA1              mov.l   r10, r1
  FFF11466  66A3              mov.l   #0Ah, r3
  FFF11468  754220            mov.l   #20h, r2 ; ' '
  FFF1146B  7F88              sstr.b
  FFF1146D  718146            add     #46h, r8, r1 ; 'F'
  FFF11470  66D3              mov.l   #0Dh, r3
  FFF11472  754220            mov.l   #20h, r2 ; ' '
  FFF11475  A481              mov.l   r1, 50h+var_8[sp]
  FFF11477  7F88              sstr.b
  FFF11479  754C14            mov.l   #14h, r12
  FFF1147C  718131            add     #31h, r8, r1 ; '1'
  FFF1147F  EFC3              mov.l   r12, r3
  FFF11481  754220            mov.l   #20h, r2 ; ' '
  FFF11484  A489              mov.l   r1, 50h+var_4[sp]
  FFF11486  7F88              sstr.b
  FFF11488  AC89              mov.l   50h+var_4[sp], r1
  FFF1148A  EFC3              mov.l   r12, r3
  FFF1148C  754220            mov.l   #20h, r2 ; ' '
  FFF1148F  7F88              sstr.b
  FFF11491  6106              cmp     #0, r6
  FFF11493  2017              beq.b   loc_FFF114AA  ; XREF OUT: 0xFFF114AA:loc_FFF114AA
  FFF11495  EF02              mov.l   sp, r2
  FFF11497  710104            add     #50h+var_4C, sp, r1
  FFF1149A  05983404          bsr.a   sub_FFF54932  ; XREF OUT: 0xFFF54932:sub_FFF54932
  FFF1149E  A80D              mov.l   50h+var_4C[sp], r5
  FFF114A0  6105              cmp     #0, r5
  FFF114A2  210F              bne.b   loc_FFF114B1  ; XREF OUT: 0xFFF114B1:loc_FFF114B1
  FFF114A4  6614              mov.l   #1, r4
  FFF114A6  F80400            mov.b   #0, 50h+var_50[sp]
  FFF114A9  0A                bra.s   loc_FFF114B3  ; XREF OUT: 0xFFF114B3:loc_FFF114B3
loc_FFF114AA:
  ; XREF IN: 0xFFF11493(Code_Near_Jump)
  FFF114AA  F90601FF          mov.l   #-1, 50h+var_4C[sp]
  FFF114AE  F804FF            mov.b   #-1, 50h+var_50[sp]
loc_FFF114B1:
  ; XREF IN: 0xFFF114A2(Code_Near_Jump)
  FFF114B1  6604              mov.l   #0, r4
loc_FFF114B3:
  ; XREF IN: 0xFFF114A9(Code_Near_Jump)
  FFF114B3  F087              bset    #7, [r8].b
  FFF114B5  6106              cmp     #0, r6
  FFF114B7  3A8300            beq.w   loc_FFF1153A  ; XREF OUT: 0xFFF1153A:loc_FFF1153A
  FFF114BA  5802              movu.b  50h+var_50[sp], r2
  FFF114BC  7552FF            cmp     #-1, r2
  FFF114BF  207B              beq.b   loc_FFF1153A  ; XREF OUT: 0xFFF1153A:loc_FFF1153A
  FFF114C1  6104              cmp     #0, r4
  FFF114C3  12                beq.s   loc_FFF114CD  ; XREF OUT: 0xFFF114CD:loc_FFF114CD
  FFF114C4  5885              movu.b  [r8], r5
  FFF114C6  7625CF00          and     #0CFh, r5
  FFF114CA  7855              bset    #5, r5
  FFF114CC  09                bra.s   loc_FFF114D5  ; XREF OUT: 0xFFF114D5:loc_FFF114D5
loc_FFF114CD:
  ; XREF IN: 0xFFF114C3(Code_Near_Jump)
  FFF114CD  5885              movu.b  [r8], r5
  FFF114CF  7625CF00          and     #0CFh, r5
  FFF114D3  7845              bset    #4, r5
loc_FFF114D5:
  ; XREF IN: 0xFFF114CC(Code_Near_Jump)
  FFF114D5  FBE236C30000      mov.l   #byte_C336, r14  ; XREF OUT: 0x0000C336:byte_C336
  FFF114DB  C385              mov.b   r5, [r8]
  FFF114DD  59E5DC            movu.b  0DCh[r14], r5
  FFF114E0  F086              bset    #6, [r8].b
  FFF114E2  6125              cmp     #2, r5
  FFF114E4  17                beq.s   loc_FFF114EB  ; XREF OUT: 0xFFF114EB:loc_FFF114EB
  FFF114E5  6105              cmp     #0, r5
  FFF114E7  2024              beq.b   loc_FFF1150B  ; XREF OUT: 0xFFF1150B:loc_FFF1150B
  FFF114E9  2E41              bra.b   loc_FFF1152A  ; XREF OUT: 0xFFF1152A:loc_FFF1152A
loc_FFF114EB:
  ; XREF IN: 0xFFF114E4(Code_Near_Jump)
  FFF114EB  712308            add     #8, r2, r3
  FFF114EE  6182              cmp     #8, r2
  FFF114F0  2905              blt.b   loc_FFF114F5  ; XREF OUT: 0xFFF114F5:loc_FFF114F5
  FFF114F2  7123F8            add     #-8, r2, r3
loc_FFF114F5:
  ; XREF IN: 0xFFF114F0(Code_Near_Jump)
  FFF114F5  598401            movu.b  1[r8], r4
  FFF114F8  64F3              and     #0Fh, r3
  FFF114FA  64F4              and     #0Fh, r4
  FFF114FC  6C43              shll    #4, r3
  FFF114FE  5734              or      r3, r4
  FFF11500  7624F000          and     #0F0h, r4
  FFF11504  7834              bset    #3, r4
  FFF11506  C78401            mov.b   r4, 1[r8]
  FFF11509  2E4D              bra.b   loc_FFF11556  ; XREF OUT: 0xFFF11556:loc_FFF11556
loc_FFF1150B:
  ; XREF IN: 0xFFF114E7(Code_Near_Jump)
  FFF1150B  598501            movu.b  1[r8], r5
  FFF1150E  6603              mov.l   #0, r3
  FFF11510  64F5              and     #0Fh, r5
  FFF11512  C78501            mov.b   r5, 1[r8]
  FFF11515  6102              cmp     #0, r2
  FFF11517  16                beq.s   loc_FFF1151D  ; XREF OUT: 0xFFF1151D:loc_FFF1151D
  FFF11518  754310            mov.l   #10h, r3
  FFF1151B  4323              sub     r2, r3
loc_FFF1151D:
  ; XREF IN: 0xFFF11517(Code_Near_Jump)
  FFF1151D  598501            movu.b  1[r8], r5
  FFF11520  64F3              and     #0Fh, r3
  FFF11522  7625F000          and     #0F0h, r5
  FFF11526  5735              or      r3, r5
  FFF11528  2E2B              bra.b   loc_FFF11553  ; XREF OUT: 0xFFF11553:loc_FFF11553
loc_FFF1152A:
  ; XREF IN: 0xFFF114E9(Code_Near_Jump)
  FFF1152A  598401            movu.b  1[r8], r4
  FFF1152D  64F2              and     #0Fh, r2
  FFF1152F  64F4              and     #0Fh, r4
  FFF11531  6C42              shll    #4, r2
  FFF11533  5724              or      r2, r4
  FFF11535  C78401            mov.b   r4, 1[r8]
  FFF11538  2E14              bra.b   loc_FFF1154C  ; XREF OUT: 0xFFF1154C:loc_FFF1154C
loc_FFF1153A:
  ; XREF IN: 0xFFF114B7(Code_Near_Jump), 0xFFF114BF(Code_Near_Jump)
  FFF1153A  5885              movu.b  [r8], r5
  FFF1153C  7625CF00          and     #0CFh, r5
  FFF11540  C385              mov.b   r5, [r8]
  FFF11542  598501            movu.b  1[r8], r5
  FFF11545  64F5              and     #0Fh, r5
  FFF11547  C78501            mov.b   r5, 1[r8]
  FFF1154A  F08E              bclr    #6, [r8].b
loc_FFF1154C:
  ; XREF IN: 0xFFF11538(Code_Near_Jump)
  FFF1154C  598501            movu.b  1[r8], r5
  FFF1154F  7625F000          and     #0F0h, r5
loc_FFF11553:
  ; XREF IN: 0xFFF11528(Code_Near_Jump)
  FFF11553  C78501            mov.b   r5, 1[r8]
loc_FFF11556:
  ; XREF IN: 0xFFF11509(Code_Near_Jump)
  FFF11556  FB22280C0000      mov.l   #byte_C28, r2  ; XREF OUT: 0x00000C28:byte_C28
  FFF1155C  710108            add     #50h+var_48, sp, r1
  FFF1155F  05C98E03          bsr.a   sub_FFF4A428  ; XREF OUT: 0xFFF4A428:sub_FFF4A428
  FFF11563  71010C            add     #50h+var_44, sp, r1
  FFF11566  EFC3              mov.l   r12, r3
  FFF11568  754220            mov.l   #20h, r2 ; ' '
  FFF1156B  7F88              sstr.b
  FFF1156D  FBE236C30000      mov.l   #byte_C336, r14  ; XREF OUT: 0x0000C336:byte_C336
  FFF11573  59E317            movu.b  17h[r14], r3
  FFF11576  710208            add     #50h+var_48, sp, r2
  FFF11579  71010C            add     #50h+var_44, sp, r1
  FFF1157C  0549E401          bsr.a   sub_FFF2F9C5  ; XREF OUT: 0xFFF2F9C5:sub_FFF2F9C5
  FFF11580  EF71              mov.l   r7, r1
  FFF11582  71020C            add     #50h+var_44, sp, r2
  FFF11585  66A3              mov.l   #0Ah, r3
  FFF11587  7F8F              smovf
  FFF11589  FB22310C0000      mov.l   #byte_C31, r2  ; XREF OUT: 0x00000C31:byte_C31
  FFF1158F  710120            add     #50h+var_30, sp, r1
  FFF11592  050D8F03          bsr.a   sub_FFF4A49F  ; XREF OUT: 0xFFF4A49F:sub_FFF4A49F
  FFF11596  71010C            add     #50h+var_44, sp, r1
  FFF11599  EFC3              mov.l   r12, r3
  FFF1159B  754220            mov.l   #20h, r2 ; ' '
  FFF1159E  7F88              sstr.b
  FFF115A0  FBE236C30000      mov.l   #byte_C336, r14  ; XREF OUT: 0x0000C336:byte_C336
  FFF115A6  59E317            movu.b  17h[r14], r3
  FFF115A9  710220            add     #50h+var_30, sp, r2
  FFF115AC  71010C            add     #50h+var_44, sp, r1
  FFF115AF  058DE401          bsr.a   sub_FFF2FA3C  ; XREF OUT: 0xFFF2FA3C:sub_FFF2FA3C
  FFF115B3  EF91              mov.l   r9, r1
  FFF115B5  71020C            add     #50h+var_44, sp, r2
  FFF115B8  66B3              mov.l   #0Bh, r3
  FFF115BA  7F8F              smovf
  FFF115BC  71010C            add     #50h+var_44, sp, r1
  FFF115BF  EFC3              mov.l   r12, r3
  FFF115C1  754220            mov.l   #20h, r2 ; ' '
  FFF115C4  7F88              sstr.b
  FFF115C6  FBE236C30000      mov.l   #byte_C336, r14  ; XREF OUT: 0x0000C336:byte_C336
  FFF115CC  FB52280C0000      mov.l   #byte_C28, r5  ; XREF OUT: 0x00000C28:byte_C28
  FFF115D2  59E318            movu.b  18h[r14], r3
  FFF115D5  A9D2              mov.l   18h[r5], r2
  FFF115D7  71010C            add     #50h+var_44, sp, r1
  FFF115DA  6614              mov.l   #1, r4
  FFF115DC  058AE801          bsr.a   sub_FFF2FE66  ; XREF OUT: 0xFFF2FE66:sub_FFF2FE66
  FFF115E0  EFB1              mov.l   r11, r1
  FFF115E2  71020C            add     #50h+var_44, sp, r2
  FFF115E5  6683              mov.l   #8, r3
  FFF115E7  7F8F              smovf
  FFF115E9  6040              sub     #4, sp
  FFF115EB  FBE236C30000      mov.l   #byte_C336, r14  ; XREF OUT: 0x0000C336:byte_C336
  FFF115F1  A882              mov.l   54h+var_4C[sp], r2
  FFF115F3  59E418            movu.b  18h[r14], r4
  FFF115F6  F8090101          mov.w   #101h, 54h+var_54[sp]
  FFF115FA  710110            add     #54h+var_44, sp, r1
  FFF115FD  EF63              mov.l   r6, r3
  FFF115FF  050EE501          bsr.a   sub_FFF2FB0D  ; XREF OUT: 0xFFF2FB0D:sub_FFF2FB0D
  FFF11603  6240              add     #4, sp
  FFF11605  6673              mov.l   #7, r3
  FFF11607  6171              cmp     #7, r1
  FFF11609  2204              bgeu.b  loc_FFF1160D  ; XREF OUT: 0xFFF1160D:loc_FFF1160D
  FFF1160B  EF13              mov.l   r1, r3
loc_FFF1160D:
  ; XREF IN: 0xFFF11609(Code_Near_Jump)
  FFF1160D  EFD1              mov.l   r13, r1
  FFF1160F  71020C            add     #50h+var_44, sp, r2
  FFF11612  7F8F              smovf
  FFF11614  71010C            add     #50h+var_44, sp, r1
  FFF11617  EFC3              mov.l   r12, r3
  FFF11619  754220            mov.l   #20h, r2 ; ' '
  FFF1161C  7F88              sstr.b
  FFF1161E  FB223B0C0000      mov.l   #byte_C3B, r2  ; XREF OUT: 0x00000C3B:byte_C3B
  FFF11624  71010C            add     #50h+var_44, sp, r1
  FFF11627  0586E901          bsr.a   sub_FFF2FFAD  ; XREF OUT: 0xFFF2FFAD:sub_FFF2FFAD
  FFF1162B  FB92628D0000      mov.l   #byte_8D62, r9  ; XREF OUT: 0x00008D62:byte_8D62
  FFF11631  F59311            btst    #3, 11h[r9].b
  FFF11634  200D              beq.b   loc_FFF11641  ; XREF OUT: 0xFFF11641:loc_FFF11641
  FFF11636  EFA1              mov.l   r10, r1
  FFF11638  71020C            add     #50h+var_44, sp, r2
  FFF1163B  66A3              mov.l   #0Ah, r3
  FFF1163D  7F8F              smovf
  FFF1163F  2E0C              bra.b   loc_FFF1164B  ; XREF OUT: 0xFFF1164B:loc_FFF1164B
loc_FFF11641:
  ; XREF IN: 0xFFF11634(Code_Near_Jump)
  FFF11641  71020C            add     #50h+var_44, sp, r2
  FFF11644  EFA1              mov.l   r10, r1
  FFF11646  66A3              mov.l   #0Ah, r3
  FFF11648  3975FD            bsr.w   sub_FFF113BD  ; XREF OUT: 0xFFF113BD:sub_FFF113BD
loc_FFF1164B:
  ; XREF IN: 0xFFF1163F(Code_Near_Jump)
  FFF1164B  599511            movu.b  11h[r9], r5
  FFF1164E  6475              and     #7, r5
  FFF11650  6135              cmp     #3, r5
  FFF11652  3ABD00            beq.w   loc_FFF1170F  ; XREF OUT: 0xFFF1170F:loc_FFF1170F
  FFF11655  710124            add     #50h+var_2C, sp, r1
  FFF11658  66D3              mov.l   #0Dh, r3
  FFF1165A  754220            mov.l   #20h, r2 ; ' '
  FFF1165D  7F88              sstr.b
  FFF1165F  710134            add     #50h+var_1C, sp, r1
  FFF11662  EFC3              mov.l   r12, r3
  FFF11664  754220            mov.l   #20h, r2 ; ' '
  FFF11667  7F88              sstr.b
  FFF11669  710124            add     #50h+var_2C, sp, r1
  FFF1166C  FB22440C0000      mov.l   #byte_C44, r2  ; XREF OUT: 0x00000C44:byte_C44
  FFF11672  6683              mov.l   #8, r3
  FFF11674  7F8F              smovf
  FFF11676  FB624C0C0000      mov.l   #byte_C4C, r6  ; XREF OUT: 0x00000C4C:byte_C4C
  FFF1167C  EF61              mov.l   r6, r1
  FFF1167E  6642              mov.l   #4, r2
  FFF11680  05D04A01          bsr.a   sub_FFF26150  ; XREF OUT: 0xFFF26150:sub_FFF26150
  FFF11684  6101              cmp     #0, r1
  FFF11686  1A                bne.s   loc_FFF11690  ; XREF OUT: 0xFFF11690:loc_FFF11690
  FFF11687  F9042C2F          mov.b   #2Fh, 50h+var_24[sp] ; '/'
  FFF1168B  71042D            add     #50h+var_23, sp, r4
  FFF1168E  E064              mov.l   [r6], [r4]
loc_FFF11690:
  ; XREF IN: 0xFFF11686(Code_Near_Jump)
  FFF11690  FB72628D0000      mov.l   #byte_8D62, r7  ; XREF OUT: 0x00008D62:byte_8D62
  FFF11696  EF71              mov.l   r7, r1
  FFF11698  754210            mov.l   #10h, r2
  FFF1169B  05B54A01          bsr.a   sub_FFF26150  ; XREF OUT: 0xFFF26150:sub_FFF26150
  FFF1169F  6101              cmp     #0, r1
  FFF116A1  212B              bne.b   loc_FFF116CC  ; XREF OUT: 0xFFF116CC:loc_FFF116CC
  FFF116A3  FB6236C30000      mov.l   #byte_C336, r6  ; XREF OUT: 0x0000C336:byte_C336
  FFF116A9  5863              movu.b  [r6], r3
  FFF116AB  EF71              mov.l   r7, r1
  FFF116AD  754210            mov.l   #10h, r2
  FFF116B0  05D79C00          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF116B4  EF16              mov.l   r1, r6
  FFF116B6  F9043428          mov.b   #28h, 50h+var_1C[sp] ; '('
  FFF116BA  710135            add     #50h+var_1B, sp, r1
  FFF116BD  EF72              mov.l   r7, r2
  FFF116BF  EF63              mov.l   r6, r3
  FFF116C1  7F8F              smovf
  FFF116C3  710535            add     #50h+var_1B, sp, r5
  FFF116C6  754429            mov.l   #29h, r4 ; ')'
  FFF116C9  FE0654            mov.b   r4, [r6, r5]
loc_FFF116CC:
  ; XREF IN: 0xFFF116A1(Code_Near_Jump)
  FFF116CC  598430            movu.b  30h[r8], r4
  FFF116CF  AC81              mov.l   50h+var_8[sp], r1
  FFF116D1  75241F            and     #1Fh, r4
  FFF116D4  7864              bset    #6, r4
  FFF116D6  C78430            mov.b   r4, 30h[r8]
  FFF116D9  710224            add     #50h+var_2C, sp, r2
  FFF116DC  66D3              mov.l   #0Dh, r3
  FFF116DE  7F8F              smovf
  FFF116E0  FB6236C30000      mov.l   #byte_C336, r6  ; XREF OUT: 0x0000C336:byte_C336
  FFF116E6  5863              movu.b  [r6], r3
  FFF116E8  710124            add     #50h+var_2C, sp, r1
  FFF116EB  66D2              mov.l   #0Dh, r2
  FFF116ED  059A9C00          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF116F1  C78153            mov.b   r1, 53h[r8]
  FFF116F4  AC89              mov.l   50h+var_4[sp], r1
  FFF116F6  710234            add     #50h+var_1C, sp, r2
  FFF116F9  754314            mov.l   #14h, r3
  FFF116FC  7F8F              smovf
  FFF116FE  710134            add     #50h+var_1C, sp, r1
  FFF11701  5863              movu.b  [r6], r3
  FFF11703  754214            mov.l   #14h, r2
  FFF11706  05819C00          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF1170A  C78145            mov.b   r1, 45h[r8]
  FFF1170D  2E67              bra.b   loc_FFF11774  ; XREF OUT: 0xFFF11774:loc_FFF11774
loc_FFF1170F:
  ; XREF IN: 0xFFF11652(Code_Near_Jump)
  FFF1170F  71010C            add     #50h+var_44, sp, r1
  FFF11712  EFC3              mov.l   r12, r3
  FFF11714  754220            mov.l   #20h, r2 ; ' '
  FFF11717  7F88              sstr.b
  FFF11719  71010C            add     #50h+var_44, sp, r1
  FFF1171C  FB22500C0000      mov.l   #byte_C50, r2  ; XREF OUT: 0x00000C50:byte_C50
  FFF11722  754314            mov.l   #14h, r3
  FFF11725  7F8F              smovf
  FFF11727  6604              mov.l   #0, r4
  FFF11729  71020C            add     #50h+var_44, sp, r2
loc_FFF1172C:
  ; XREF IN: 0xFFF11739(Code_Near_Jump)
  FFF1172C  FEC425            movu.b  [r4, r2], r5
  FFF1172F  6105              cmp     #0, r5
  FFF11731  1A                bne.s   loc_FFF1173B  ; XREF OUT: 0xFFF1173B:loc_FFF1173B
  FFF11732  6214              add     #1, r4
  FFF11734  5B44              movu.b  r4, r4
  FFF11736  755414            cmp     #14h, r4
  FFF11739  23F3              bltu.b  loc_FFF1172C  ; XREF OUT: 0xFFF1172C:loc_FFF1172C
loc_FFF1173B:
  ; XREF IN: 0xFFF11731(Code_Near_Jump)
  FFF1173B  6606              mov.l   #0, r6
  FFF1173D  755414            cmp     #14h, r4
  FFF11740  2018              beq.b   loc_FFF11758  ; XREF OUT: 0xFFF11758:loc_FFF11758
  FFF11742  FB6236C30000      mov.l   #byte_C336, r6  ; XREF OUT: 0x0000C336:byte_C336
  FFF11748  5863              movu.b  [r6], r3
  FFF1174A  EF21              mov.l   r2, r1
  FFF1174C  754214            mov.l   #14h, r2
  FFF1174F  05389C00          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF11753  EF16              mov.l   r1, r6
  FFF11755  71020C            add     #50h+var_44, sp, r2
loc_FFF11758:
  ; XREF IN: 0xFFF11740(Code_Near_Jump)
  FFF11758  598430            movu.b  30h[r8], r4
  FFF1175B  EFC3              mov.l   r12, r3
  FFF1175D  75241F            and     #1Fh, r4
  FFF11760  753460            or      #60h, r4 ; '`'
  FFF11763  C78430            mov.b   r4, 30h[r8]
  FFF11766  755614            cmp     #14h, r6
  FFF11769  2204              bgeu.b  loc_FFF1176D  ; XREF OUT: 0xFFF1176D:loc_FFF1176D
  FFF1176B  EF63              mov.l   r6, r3
loc_FFF1176D:
  ; XREF IN: 0xFFF11769(Code_Near_Jump)
  FFF1176D  AC89              mov.l   50h+var_4[sp], r1
  FFF1176F  7F8F              smovf
  FFF11771  C78645            mov.b   r6, 45h[r8]
loc_FFF11774:
  ; XREF IN: 0xFFF1170D(Code_Near_Jump)
  FFF11774  599511            movu.b  11h[r9], r5
  FFF11777  6475              and     #7, r5
  FFF11779  6145              cmp     #4, r5
  FFF1177B  18                bne.s   loc_FFF11783  ; XREF OUT: 0xFFF11783:loc_FFF11783
  FFF1177C  F9845400          mov.b   #0, 54h[r8]
  FFF11780  3F6D1C            rtsd    #70h, r6-r13 ; 'p'
loc_FFF11783:
  ; XREF IN: 0xFFF1177B(Code_Near_Jump)
  FFF11783  052B0C00          bsr.a   sub_FFF123AE  ; XREF OUT: 0xFFF123AE:sub_FFF123AE
  FFF11787  C78154            mov.b   r1, 54h[r8]
  FFF1178A  3F6D1C            rtsd    #70h, r6-r13
