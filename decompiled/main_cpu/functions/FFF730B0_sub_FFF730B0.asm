; ============================================================================
; Function: sub_FFF730B0
; Address:  0xFFF730B0 - 0xFFF73486 (size=982 bytes, chunks=1)
; Callees (12):
;   -> 0xFFF71DA8 (sub_FFF71DA8) [Code_Near_Call]
;   -> 0xFFF71E16 (sub_FFF71E16) [Code_Near_Call]
;   -> 0xFFF77CE9 (sub_FFF77CE9) [Code_Near_Call]
;   -> 0xFFF77924 (sub_FFF77924) [Code_Near_Call]
;   -> 0xFFF71EE5 (sub_FFF71EE5) [Code_Near_Call]
;   -> 0xFFF71E82 (sub_FFF71E82) [Code_Near_Call]
;   -> 0xFFF71F55 (sub_FFF71F55) [Code_Near_Call]
;   -> 0xFFF720B5 (sub_FFF720B5) [Code_Near_Call]
;   -> 0xFFF77A28 (sub_FFF77A28) [Code_Near_Call]
;   -> 0xFFF723E2 (sub_FFF723E2) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
;   -> 0xFFF72823 (sub_FFF72823) [Code_Near_Call]
; ============================================================================

sub_FFF730B0:
  ; XREF IN: 0xFFF87DD4(Data_Offset)
  FFF730B0  6E6C              pushm   r6-r12
  FFF730B2  7200F4FE          add     #-10Ch, sp, sp
  FFF730B6  FB42D42B0000      mov.l   #byte_2BD4, r4  ; XREF OUT: 0x00002BD4:byte_2BD4
  FFF730BC  EC45              mov.l   [r4], r5
  FFF730BE  EF29              mov.l   r2, r9
  FFF730C0  EF18              mov.l   r1, r8
  FFF730C2  6105              cmp     #0, r5
  FFF730C4  1C                bne.s   loc_FFF730C8  ; XREF OUT: 0xFFF730C8:loc_FFF730C8
  FFF730C5  39E3EC            bsr.w   sub_FFF71DA8  ; XREF OUT: 0xFFF71DA8:sub_FFF71DA8
loc_FFF730C8:
  ; XREF IN: 0xFFF730C4(Code_Near_Jump)
  FFF730C8  FB42D82B0000      mov.l   #byte_2BD8, r4  ; XREF OUT: 0x00002BD8:byte_2BD8
  FFF730CE  EC45              mov.l   [r4], r5
  FFF730D0  6105              cmp     #0, r5
  FFF730D2  210C              bne.b   loc_FFF730DE  ; XREF OUT: 0xFFF730DE:loc_FFF730DE
  FFF730D4  3942ED            bsr.w   sub_FFF71E16  ; XREF OUT: 0xFFF71E16:sub_FFF71E16
  FFF730D7  6101              cmp     #0, r1
  FFF730D9  2805              bge.b   loc_FFF730DE  ; XREF OUT: 0xFFF730DE:loc_FFF730DE
  FFF730DB  38A403            bra.w   loc_FFF7347F  ; XREF OUT: 0xFFF7347F:loc_FFF7347F
loc_FFF730DE:
  ; XREF IN: 0xFFF730D2(Code_Near_Jump), 0xFFF730D9(Code_Near_Jump)
  FFF730DE  EC81              mov.l   [r8], r1
  FFF730E0  6622              mov.l   #2, r2
  FFF730E2  05074C00          bsr.a   sub_FFF77CE9  ; XREF OUT: 0xFFF77CE9:sub_FFF77CE9
  FFF730E6  EF01              mov.l   sp, r1
  FFF730E8  7543E8            mov.l   #-18h, r3
  FFF730EB  6602              mov.l   #0, r2
  FFF730ED  7F88              sstr.b
  FFF730EF  EF9A              mov.l   r9, r10
  FFF730F1  641A              and     #1, r10
  FFF730F3  14                beq.s   loc_FFF730F7  ; XREF OUT: 0xFFF730F7:loc_FFF730F7
  FFF730F4  F1004F            bset    #0, 10Ch+var_BD[sp].b
loc_FFF730F7:
  ; XREF IN: 0xFFF730F3(Code_Near_Jump)
  FFF730F7  7C49              btst    #4, r9
  FFF730F9  14                beq.s   loc_FFF730FD  ; XREF OUT: 0xFFF730FD:loc_FFF730FD
  FFF730FA  F1014F            bset    #1, 10Ch+var_BD[sp].b
loc_FFF730FD:
  ; XREF IN: 0xFFF730F9(Code_Near_Jump)
  FFF730FD  FBC2F87EF8FF      mov.l   #unk_FFF87EF8, r12  ; XREF OUT: 0xFFF87EF8:unk_FFF87EF8
  FFF73103  59C504            movu.b  4[r12], r5
  FFF73106  6613              mov.l   #1, r3
  FFF73108  EF34              mov.l   r3, r4
  FFF7310A  FD6254            shll    r5, r4
  FFF7310D  A78D              mov.l   r5, 10Ch+var_90[sp]
  FFF7310F  E70423            mov.l   r4, 10Ch+var_80[sp]
  FFF73112  C78545            mov.b   r5, 45h[r8]
  FFF73115  7205E800          add     #10Ch+var_24, sp, r5
  FFF73119  F9861200          mov.l   #0, 48h[r8]
  FFF7311D  F9063A00          mov.l   #0, 10Ch+var_24[sp]
  FFF73121  7EA5              push.l  r5
  FFF73123  ED0424            mov.l   110h+var_80[sp], r4
  FFF73126  6602              mov.l   #0, r2
  FFF73128  EF81              mov.l   r8, r1
  FFF7312A  05FA4700          bsr.a   sub_FFF77924  ; XREF OUT: 0xFFF77924:sub_FFF77924
  FFF7312E  6240              add     #4, sp
  FFF73130  EF15              mov.l   r1, r5
  FFF73132  76010002          cmp     #200h, r1
  FFF73136  280F              bge.b   loc_FFF73145  ; XREF OUT: 0xFFF73145:loc_FFF73145
  FFF73138  6105              cmp     #0, r5
  FFF7313A  2906              blt.b   loc_FFF73140  ; XREF OUT: 0xFFF73140:loc_FFF73140
  FFF7313C  FB5AFDB9          mov.l   #-4603h, r5
loc_FFF73140:
  ; XREF IN: 0xFFF7313A(Code_Near_Jump)
  FFF73140  EF56              mov.l   r5, r6
  FFF73142  382803            bra.w   loc_FFF7346A  ; XREF OUT: 0xFFF7346A:loc_FFF7346A
loc_FFF73145:
  ; XREF IN: 0xFFF73136(Code_Near_Jump)
  FFF73145  ED013B            mov.l   10Ch+var_20[sp], r1
  FFF73148  EF03              mov.l   sp, r3
  FFF7314A  FB22D06EF9FF      mov.l   #unk_FFF96ED0, r2  ; XREF OUT: 0xFFF96ED0:unk_FFF96ED0
  FFF73150  3995ED            bsr.w   sub_FFF71EE5  ; XREF OUT: 0xFFF71EE5:sub_FFF71EE5
  FFF73153  6101              cmp     #0, r1
  FFF73155  2805              bge.b   loc_FFF7315A  ; XREF OUT: 0xFFF7315A:loc_FFF7315A
  FFF73157  380F03            bra.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF7315A:
  ; XREF IN: 0xFFF73155(Code_Near_Jump)
  FFF7315A  AA05              mov.l   10Ch+var_EC[sp], r5
  FFF7315C  715700            add     #0, r5, r7
  FFF7315F  2110              bne.b   loc_FFF7316F  ; XREF OUT: 0xFFF7316F:loc_FFF7316F
  FFF73161  ED013B            mov.l   10Ch+var_20[sp], r1
  FFF73164  EF03              mov.l   sp, r3
  FFF73166  FB225A6FF9FF      mov.l   #unk_FFF96F5A, r2  ; XREF OUT: 0xFFF96F5A:unk_FFF96F5A
  FFF7316C  3916ED            bsr.w   sub_FFF71E82  ; XREF OUT: 0xFFF71E82:sub_FFF71E82
loc_FFF7316F:
  ; XREF IN: 0xFFF7315F(Code_Near_Jump)
  FFF7316F  5D0525            movu.w  10Ch+var_C2[sp], r5
  FFF73172  770555AA00        cmp     #0AA55h, r5
  FFF73177  3BEF02            bne.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
  FFF7317A  B389              movu.b  10Ch+var_FD[sp], r1
  FFF7317C  39D9ED            bsr.w   sub_FFF71F55  ; XREF OUT: 0xFFF71F55:sub_FFF71F55
  FFF7317F  711600            add     #0, r1, r6
  FFF73182  2805              bge.b   loc_FFF73187  ; XREF OUT: 0xFFF73187:loc_FFF73187
  FFF73184  38E202            bra.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF73187:
  ; XREF IN: 0xFFF73182(Code_Near_Jump)
  FFF73187  BA01              movu.w  10Ch+var_FC[sp], r1
  FFF73189  39CCED            bsr.w   sub_FFF71F55  ; XREF OUT: 0xFFF71F55:sub_FFF71F55
  FFF7318C  E70126            mov.l   r1, 10Ch+var_74[sp]
  FFF7318F  6101              cmp     #0, r1
  FFF73191  2A05              bgt.b   loc_FFF73196  ; XREF OUT: 0xFFF73196:loc_FFF73196
  FFF73193  38D302            bra.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF73196:
  ; XREF IN: 0xFFF73191(Code_Near_Jump)
  FFF73196  45C104            cmp     4[r12], r1
  FFF73199  2B05              ble.b   loc_FFF7319E  ; XREF OUT: 0xFFF7319E:loc_FFF7319E
  FFF7319B  38CB02            bra.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF7319E:
  ; XREF IN: 0xFFF73199(Code_Near_Jump)
  FFF7319E  45C105            cmp     5[r12], r1
  FFF731A1  2B05              ble.b   loc_FFF731A6  ; XREF OUT: 0xFFF731A6:loc_FFF731A6
  FFF731A3  38C302            bra.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF731A6:
  ; XREF IN: 0xFFF731A1(Code_Near_Jump)
  FFF731A6  590F0B            movu.b  10Ch+var_101[sp], r15
  FFF731A9  611F              cmp     #1, r15
  FFF731AB  2805              bge.b   loc_FFF731B0  ; XREF OUT: 0xFFF731B0:loc_FFF731B0
  FFF731AD  38B902            bra.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF731B0:
  ; XREF IN: 0xFFF731AB(Code_Near_Jump)
  FFF731B0  AA03              mov.l   10Ch+var_EC[sp], r3
  FFF731B2  6113              cmp     #1, r3
  FFF731B4  2205              bgeu.b  loc_FFF731B9  ; XREF OUT: 0xFFF731B9:loc_FFF731B9
  FFF731B6  38B002            bra.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF731B9:
  ; XREF IN: 0xFFF731B4(Code_Near_Jump)
  FFF731B9  FF2561            add     r6, r1, r5
  FFF731BC  6612              mov.l   #1, r2
  FFF731BE  A70D              mov.l   r5, 10Ch+var_98[sp]
  FFF731C0  FD6252            shll    r5, r2
  FFF731C3  BA85              movu.w  10Ch+var_F8[sp], r5
  FFF731C5  E70221            mov.l   r2, 10Ch+var_88[sp]
  FFF731C8  6C55              shll    #5, r5
  FFF731CA  06C90508          add     10Ch+var_FC[sp].uw, r5
  FFF731CE  7152FF            add     #-1, r5, r2
  FFF731D1  FF35F3            mul     r15, r3, r5
  FFF731D4  5D0F09            movu.w  10Ch+var_FA[sp], r15
  FFF731D7  FD6012            shlr    r1, r2
  FFF731DA  4B5F              add     r5, r15
  FFF731DC  AA0B              mov.l   10Ch+var_E8[sp], r3
  FFF731DE  FF242F            add     r2, r15, r4
  FFF731E1  4734              cmp     r3, r4
  FFF731E3  2305              bltu.b  loc_FFF731E8  ; XREF OUT: 0xFFF731E8:loc_FFF731E8
  FFF731E5  388102            bra.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF731E8:
  ; XREF IN: 0xFFF731E3(Code_Near_Jump)
  FFF731E8  FF24F2            add     r15, r2, r4
  FFF731EB  FF0543            sub     r4, r3, r5
  FFF731EE  BA0C              movu.w  10Ch+var_FA[sp], r4
  FFF731F0  FD6065            shlr    r6, r5
  FFF731F3  6225              add     #2, r5
  FFF731F5  FD6214            shll    r1, r4
  FFF731F8  A505              mov.l   r5, 10Ch+var_BC[sp]
  FFF731FA  E70425            mov.l   r4, 10Ch+var_78[sp]
  FFF731FD  F98614FF          mov.l   #-1, 50h[r8]
  FFF73201  AA04              mov.l   10Ch+var_EC[sp], r4
  FFF73203  ED0326            mov.l   10Ch+var_74[sp], r3
  FFF73206  AD05              mov.l   10Ch+var_BC[sp], r5
  FFF73208  FBB6FF            mov.l   #-1, r11
  FFF7320B  E70B15            mov.l   r11, 10Ch+var_B8[sp]
  FFF7320E  FD6234            shll    r3, r4
  FFF73211  7605F70F          cmp     #0FF7h, r5
  FFF73215  2221              bgeu.b  loc_FFF73236  ; XREF OUT: 0xFFF73236:loc_FFF73236
  FFF73217  EF45              mov.l   r4, r5
  FFF73219  6335              mul     #3, r5
  FFF7321B  FD8154            shlr    #1, r5, r4
  FFF7321E  3E8C01            mov.l   #1, 10Ch+var_9C[sp]
  FFF73221  F9853B0C          mov.w   #0Ch, 76h[r8]
  FFF73225  F90A16FF0F        mov.l   #0FFFh, 10Ch+var_B4[sp]
  FFF7322A  F90A17F80F        mov.l   #0FF8h, 10Ch+var_B0[sp]
  FFF7322F  F90A18F70F        mov.l   #0FF7h, 10Ch+var_AC[sp]
  FFF73234  2E4A              bra.b   loc_FFF7327E  ; XREF OUT: 0xFFF7327E:loc_FFF7327E
loc_FFF73236:
  ; XREF IN: 0xFFF73215(Code_Near_Jump)
  FFF73236  7605F70F          cmp     #0FF7h, r5
  FFF7323A  2326              bltu.b  loc_FFF73260  ; XREF OUT: 0xFFF73260:loc_FFF73260
  FFF7323C  7705F7FF00        cmp     #0FFF7h, r5
  FFF73241  221F              bgeu.b  loc_FFF73260  ; XREF OUT: 0xFFF73260:loc_FFF73260
  FFF73243  3E8C02            mov.l   #2, 10Ch+var_9C[sp]
  FFF73246  F9853B10          mov.w   #10h, 76h[r8]
  FFF7324A  F90E16FFFF00      mov.l   #byte_FFFF, 10Ch+var_B4[sp]  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF73250  F90E17F8FF00      mov.l   #byte_FFF8, 10Ch+var_B0[sp]  ; XREF OUT: 0x0000FFF8:byte_FFF8
  FFF73256  F90E18F7FF00      mov.l   #byte_FFF7, 10Ch+var_AC[sp]  ; XREF OUT: 0x0000FFF7:byte_FFF7
  FFF7325C  6814              shlr    #1, r4
  FFF7325E  2E20              bra.b   loc_FFF7327E  ; XREF OUT: 0xFFF7327E:loc_FFF7327E
loc_FFF73260:
  ; XREF IN: 0xFFF7323A(Code_Near_Jump), 0xFFF73241(Code_Near_Jump)
  FFF73260  3E8C03            mov.l   #3, 10Ch+var_9C[sp]
  FFF73263  F9853B20          mov.w   #20h, 76h[r8] ; ' '
  FFF73267  F90216FFFFFF0F    mov.l   #0FFFFFFFh, 10Ch+var_B4[sp]
  FFF7326E  F90217F8FFFF0F    mov.l   #0FFFFFF8h, 10Ch+var_B0[sp]
  FFF73275  F90218F7FFFF0F    mov.l   #0FFFFFF7h, 10Ch+var_AC[sp]
  FFF7327C  6824              shlr    #2, r4
loc_FFF7327E:
  ; XREF IN: 0xFFF73234(Code_Near_Jump), 0xFFF7325E(Code_Near_Jump)
  FFF7327E  6107              cmp     #0, r7
  FFF73280  18                bne.s   loc_FFF73288  ; XREF OUT: 0xFFF73288:loc_FFF73288
  FFF73281  AF05              mov.l   10Ch+var_9C[sp], r5
  FFF73283  6135              cmp     #3, r5
  FFF73285  3BE101            bne.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF73288:
  ; XREF IN: 0xFFF73280(Code_Near_Jump)
  FFF73288  AD03              mov.l   10Ch+var_BC[sp], r3
  FFF7328A  4734              cmp     r3, r4
  FFF7328C  2206              bgeu.b  loc_FFF73292  ; XREF OUT: 0xFFF73292:loc_FFF73292
  FFF7328E  EF43              mov.l   r4, r3
  FFF73290  A504              mov.l   r4, 10Ch+var_BC[sp]
loc_FFF73292:
  ; XREF IN: 0xFFF7328C(Code_Near_Jump)
  FFF73292  ED0426            mov.l   10Ch+var_74[sp], r4
  FFF73295  458444            cmp     44h[r8], r4
  FFF73298  2805              bge.b   loc_FFF7329D  ; XREF OUT: 0xFFF7329D:loc_FFF7329D
  FFF7329A  38CC01            bra.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF7329D:
  ; XREF IN: 0xFFF73298(Code_Near_Jump)
  FFF7329D  6023              sub     #2, r3
  FFF7329F  E78316            mov.l   r3, 58h[r8]
  FFF732A2  AD04              mov.l   10Ch+var_BC[sp], r4
  FFF732A4  6605              mov.l   #0, r5
  FFF732A6  6024              sub     #2, r4
  FFF732A8  E78417            mov.l   r4, 5Ch[r8]
  FFF732AB  59C305            movu.b  5[r12], r3
  FFF732AE  ED0126            mov.l   10Ch+var_74[sp], r1
  FFF732B1  2E0E              bra.b   loc_FFF732BF  ; XREF OUT: 0xFFF732BF:loc_FFF732BF
loc_FFF732B3:
  ; XREF IN: 0xFFF732C4(Code_Near_Jump)
  FFF732B3  4734              cmp     r3, r4
  FFF732B5  2811              bge.b   locret_FFF732C6  ; XREF OUT: 0xFFF732C6:locret_FFF732C6
  FFF732B7  7C02              btst    #0, r2
  FFF732B9  210D              bne.b   locret_FFF732C6  ; XREF OUT: 0xFFF732C6:locret_FFF732C6
  FFF732BB  6A12              shar    #1, r2
  FFF732BD  6215              add     #1, r5
loc_FFF732BF:
  ; XREF IN: 0xFFF732B1(Code_Near_Jump)
  FFF732BF  FF2451            add     r5, r1, r4
  FFF732C2  4765              cmp     r6, r5
  FFF732C4  29EF              blt.b   loc_FFF732B3  ; XREF OUT: 0xFFF732B3:loc_FFF732B3
locret_FFF732C6:
  ; XREF IN: 0xFFF732B5(Code_Near_Jump), 0xFFF732B9(Code_Near_Jump)
  FFF732C6  AF0D              mov.l   10Ch+var_98[sp], r5
  FFF732C8  6613              mov.l   #1, r3
  FFF732CA  FD6243            shll    r4, r3
  FFF732CD  4345              sub     r4, r5
  FFF732CF  A784              mov.l   r4, 10Ch+var_94[sp]
  FFF732D1  E70322            mov.l   r3, 10Ch+var_84[sp]
  FFF732D4  E70224            mov.l   r2, 10Ch+var_7C[sp]
  FFF732D7  E70520            mov.l   r5, 10Ch+var_8C[sp]
  FFF732DA  C78446            mov.b   r4, 46h[r8]
  FFF732DD  ED0426            mov.l   10Ch+var_74[sp], r4
  FFF732E0  FD624F            shll    r4, r15
  FFF732E3  E78F13            mov.l   r15, 4Ch[r8]
  FFF732E6  AF0D              mov.l   10Ch+var_98[sp], r5
  FFF732E8  C78547            mov.b   r5, 47h[r8]
  FFF732EB  ED8513            mov.l   4Ch[r8], r5
  FFF732EE  06850523          cmp     10Ch+var_80[sp].l, r5
  FFF732F2  220A              bgeu.b  locret_FFF732FC  ; XREF OUT: 0xFFF732FC:locret_FFF732FC
  FFF732F4  ED043A            mov.l   10Ch+var_24[sp], r4
  FFF732F7  E7053C            mov.l   r5, 10Ch+var_1C[sp]
  FFF732FA  A14D              mov.l   r5, 14h[r4]
locret_FFF732FC:
  ; XREF IN: 0xFFF732F2(Code_Near_Jump)
  FFF732FC  AF05              mov.l   10Ch+var_9C[sp], r5
  FFF732FE  FB22306FF9FF      mov.l   #unk_FFF96F30, r2  ; XREF OUT: 0xFFF96F30:unk_FFF96F30
  FFF73304  6135              cmp     #3, r5
  FFF73306  1F                bne.s   loc_FFF7330D  ; XREF OUT: 0xFFF7330D:loc_FFF7330D
  FFF73307  FB22606FF9FF      mov.l   #unk_FFF96F60, r2  ; XREF OUT: 0xFFF96F60:unk_FFF96F60
loc_FFF7330D:
  ; XREF IN: 0xFFF73306(Code_Near_Jump)
  FFF7330D  ED013B            mov.l   10Ch+var_20[sp], r1
  FFF73310  EF03              mov.l   sp, r3
  FFF73312  39D3EB            bsr.w   sub_FFF71EE5  ; XREF OUT: 0xFFF71EE5:sub_FFF71EE5
  FFF73315  6101              cmp     #0, r1
  FFF73317  2805              bge.b   loc_FFF7331C  ; XREF OUT: 0xFFF7331C:loc_FFF7331C
  FFF73319  384D01            bra.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF7331C:
  ; XREF IN: 0xFFF73317(Code_Near_Jump)
  FFF7331C  718164            add     #64h, r8, r1 ; 'd'
  FFF7331F  710236            add     #10Ch+var_D6, sp, r2
  FFF73322  66B3              mov.l   #0Bh, r3
  FFF73324  7F8F              smovf
  FFF73326  F9846F00          mov.b   #0, 6Fh[r8]
  FFF7332A  F9853A0B          mov.w   #0Bh, 74h[r8]
  FFF7332E  710332            add     #10Ch+var_DA, sp, r3
  FFF73331  E43818            mov.l   [r3], 60h[r8]
  FFF73334  E7801E            mov.l   sp, 78h[r8]
  FFF73337  AF05              mov.l   10Ch+var_9C[sp], r5
  FFF73339  6135              cmp     #3, r5
  FFF7333B  3BA700            bne.w   loc_FFF733E2  ; XREF OUT: 0xFFF733E2:loc_FFF733E2
  FFF7333E  BB0D              movu.w  10Ch+var_F2[sp], r5
  FFF73340  7C75              btst    #7, r5
  FFF73342  2018              beq.b   loc_FFF7335A  ; XREF OUT: 0xFFF7335A:loc_FFF7335A
  FFF73344  64F5              and     #0Fh, r5
  FFF73346  068D0508          mul     10Ch+var_EC[sp].l, r5
  FFF7334A  ED0326            mov.l   10Ch+var_74[sp], r3
  FFF7334D  FD6235            shll    r3, r5
  FFF73350  EF54              mov.l   r5, r4
  FFF73352  ED0525            mov.l   10Ch+var_78[sp], r5
  FFF73355  4B45              add     r4, r5
  FFF73357  E70525            mov.l   r5, 10Ch+var_78[sp]
loc_FFF7335A:
  ; XREF IN: 0xFFF73342(Code_Near_Jump)
  FFF7335A  BB87              movu.w  10Ch+var_F0[sp], r7
  FFF7335C  ED0526            mov.l   10Ch+var_74[sp], r5
  FFF7335F  7204E800          add     #10Ch+var_24, sp, r4
  FFF73363  FD6257            shll    r5, r7
  FFF73366  AF8D              mov.l   10Ch+var_90[sp], r5
  FFF73368  EF72              mov.l   r7, r2
  FFF7336A  FD6052            shlr    r5, r2
  FFF7336D  6613              mov.l   #1, r3
  FFF7336F  EF81              mov.l   r8, r1
  FFF73371  3944ED            bsr.w   sub_FFF720B5  ; XREF OUT: 0xFFF720B5:sub_FFF720B5
  FFF73374  711600            add     #0, r1, r6
  FFF73377  3BF300            bne.w   loc_FFF7346A  ; XREF OUT: 0xFFF7346A:loc_FFF7346A
  FFF7337A  ED0423            mov.l   10Ch+var_80[sp], r4
  FFF7337D  6014              sub     #1, r4
  FFF7337F  5347              and     r4, r7
  FFF73381  72750002          add     #200h, r7, r5
  FFF73385  0685053C          cmp     10Ch+var_1C[sp].l, r5
  FFF73389  2505              bleu.b  loc_FFF7338E  ; XREF OUT: 0xFFF7338E:loc_FFF7338E
  FFF7338B  38DB00            bra.w   loc_FFF73466  ; XREF OUT: 0xFFF73466:loc_FFF73466
loc_FFF7338E:
  ; XREF IN: 0xFFF73389(Code_Near_Jump)
  FFF7338E  ED013B            mov.l   10Ch+var_20[sp], r1
  FFF73391  7203F800          add     #10Ch+var_14, sp, r3
  FFF73395  FB22AE6FF9FF      mov.l   #unk_FFF96FAE, r2  ; XREF OUT: 0xFFF96FAE:unk_FFF96FAE
  FFF7339B  4B71              add     r7, r1
  FFF7339D  3948EB            bsr.w   sub_FFF71EE5  ; XREF OUT: 0xFFF71EE5:sub_FFF71EE5
  FFF733A0  6101              cmp     #0, r1
  FFF733A2  2140              bne.b   loc_FFF733E2  ; XREF OUT: 0xFFF733E2:loc_FFF733E2
  FFF733A4  ED053E            mov.l   10Ch+var_14[sp], r5
  FFF733A7  740552526141      cmp     #41615252h, r5
  FFF733AD  2135              bne.b   loc_FFF733E2  ; XREF OUT: 0xFFF733E2:loc_FFF733E2
  FFF733AF  ED053F            mov.l   10Ch+var_10[sp], r5
  FFF733B2  740572724161      cmp     #61417272h, r5
  FFF733B8  212A              bne.b   loc_FFF733E2  ; XREF OUT: 0xFFF733E2:loc_FFF733E2
  FFF733BA  ED0542            mov.l   10Ch+var_4[sp], r5
  FFF733BD  7405000055AA      cmp     #-55AB0000h, r5
  FFF733C3  211F              bne.b   loc_FFF733E2  ; XREF OUT: 0xFFF733E2:loc_FFF733E2
  FFF733C5  AD05              mov.l   10Ch+var_BC[sp], r5
  FFF733C7  ED0440            mov.l   10Ch+var_C[sp], r4
  FFF733CA  6025              sub     #2, r5
  FFF733CC  4754              cmp     r5, r4
  FFF733CE  2405              bgtu.b  loc_FFF733D3  ; XREF OUT: 0xFFF733D3:loc_FFF733D3
  FFF733D0  E78414            mov.l   r4, 50h[r8]
loc_FFF733D3:
  ; XREF IN: 0xFFF733CE(Code_Near_Jump)
  FFF733D3  ED0541            mov.l   10Ch+var_8[sp], r5
  FFF733D6  06850514          cmp     10Ch+var_BC[sp].l, r5
  FFF733DA  2208              bgeu.b  loc_FFF733E2  ; XREF OUT: 0xFFF733E2:loc_FFF733E2
  FFF733DC  6125              cmp     #2, r5
  FFF733DE  2304              bltu.b  loc_FFF733E2  ; XREF OUT: 0xFFF733E2:loc_FFF733E2
  FFF733E0  A50D              mov.l   r5, 10Ch+var_B8[sp]
loc_FFF733E2:
  ; XREF IN: 0xFFF7333B(Code_Near_Jump), 0xFFF733A2(Code_Near_Jump), 0xFFF733AD(Code_Near_Jump), 0xFFF733B8(Code_Near_Jump), 0xFFF733C3(Code_Near_Jump), 0xFFF733DA(Code_Near_Jump), 0xFFF733DE(Code_Near_Jump)
  FFF733E2  610A              cmp     #0, r10
  FFF733E4  211D              bne.b   locret_FFF73401  ; XREF OUT: 0xFFF73401:locret_FFF73401
  FFF733E6  ED043A            mov.l   10Ch+var_24[sp], r4
  FFF733E9  7201E800          add     #10Ch+var_24, sp, r1
  FFF733ED  F14208            bset    #2, 8[r4].b
  FFF733F0  05384600          bsr.a   sub_FFF77A28  ; XREF OUT: 0xFFF77A28:sub_FFF77A28
  FFF733F4  0685013C          cmp     10Ch+var_1C[sp].l, r1
  FFF733F8  11                beq.s   locret_FFF73401  ; XREF OUT: 0xFFF73401:locret_FFF73401
  FFF733F9  F1004F            bset    #0, 10Ch+var_BD[sp].b
  FFF733FC  F18005            bset    #0, 5[r8].b
  FFF733FF  7809              bset    #0, r9
locret_FFF73401:
  ; XREF IN: 0xFFF733E4(Code_Near_Jump), 0xFFF733F8(Code_Near_Jump)
  FFF73401  AF05              mov.l   10Ch+var_9C[sp], r5
  FFF73403  6115              cmp     #1, r5
  FFF73405  2024              beq.b   loc_FFF73429  ; XREF OUT: 0xFFF73429:loc_FFF73429
  FFF73407  FD74C90B          tst     #0Bh, r9
  FFF7340B  2114              bne.b   loc_FFF7341F  ; XREF OUT: 0xFFF7341F:loc_FFF7341F
  FFF7340D  7202E800          add     #10Ch+var_24, sp, r2
  FFF73411  6613              mov.l   #1, r3
  FFF73413  EF81              mov.l   r8, r1
  FFF73415  39CDEF            bsr.w   sub_FFF723E2  ; XREF OUT: 0xFFF723E2:sub_FFF723E2
  FFF73418  711600            add     #0, r1, r6
  FFF7341B  214F              bne.b   loc_FFF7346A  ; XREF OUT: 0xFFF7346A:loc_FFF7346A
  FFF7341D  2E0C              bra.b   loc_FFF73429  ; XREF OUT: 0xFFF73429:loc_FFF73429
loc_FFF7341F:
  ; XREF IN: 0xFFF7340B(Code_Near_Jump)
  FFF7341F  7C19              btst    #1, r9
  FFF73421  10                beq.s   loc_FFF73429  ; XREF OUT: 0xFFF73429:loc_FFF73429
  FFF73422  F98614FF          mov.l   #-1, 50h[r8]
  FFF73426  E70B15            mov.l   r11, 10Ch+var_B8[sp]
loc_FFF73429:
  ; XREF IN: 0xFFF73405(Code_Near_Jump), 0xFFF7341D(Code_Near_Jump), 0xFFF73421(Code_Near_Jump)
  FFF73429  ED053A            mov.l   10Ch+var_24[sp], r5
  FFF7342C  6105              cmp     #0, r5
  FFF7342E  11                beq.s   loc_FFF73437  ; XREF OUT: 0xFFF73437:loc_FFF73437
  FFF7342F  7201E800          add     #10Ch+var_24, sp, r1
  FFF73433  05BA3E00          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF73437:
  ; XREF IN: 0xFFF7342E(Code_Near_Jump)
  FFF73437  EF81              mov.l   r8, r1
  FFF73439  39EAF3            bsr.w   sub_FFF72823  ; XREF OUT: 0xFFF72823:sub_FFF72823
  FFF7343C  711600            add     #0, r1, r6
  FFF7343F  212B              bne.b   loc_FFF7346A  ; XREF OUT: 0xFFF7346A:loc_FFF7346A
  FFF73441  FB12932F0100      mov.l   #byte_12F93, r1  ; XREF OUT: 0x00012F93:byte_12F93
  FFF73447  E5881415          mov.l   50h[r8], 54h[r8]
  FFF7344B  E7811E            mov.l   r1, 78h[r8]
  FFF7344E  6101              cmp     #0, r1
  FFF73450  1F                bne.s   loc_FFF73457  ; XREF OUT: 0xFFF73457:loc_FFF73457
  FFF73451  FB6AFCB9          mov.l   #-4604h, r6
  FFF73455  2E15              bra.b   loc_FFF7346A  ; XREF OUT: 0xFFF7346A:loc_FFF7346A
loc_FFF73457:
  ; XREF IN: 0xFFF73450(Code_Near_Jump)
  FFF73457  EF02              mov.l   sp, r2
  FFF73459  7543E8            mov.l   #-18h, r3
  FFF7345C  7F8F              smovf
  FFF7345E  6601              mov.l   #0, r1
  FFF73460  F18105            bset    #1, 5[r8].b
  FFF73463  3F6C4A            rtsd    #128h, r6-r12
loc_FFF73466:
  ; XREF IN: 0xFFF73157(Code_Near_Jump), 0xFFF73177(Code_Near_Jump), 0xFFF73184(Code_Near_Jump), 0xFFF73193(Code_Near_Jump), 0xFFF7319B(Code_Near_Jump), 0xFFF731A3(Code_Near_Jump), 0xFFF731AD(Code_Near_Jump), 0xFFF731B6(Code_Near_Jump), ... (+5)
  FFF73466  FB6AFDB9          mov.l   #-4603h, r6
loc_FFF7346A:
  ; XREF IN: 0xFFF73142(Code_Near_Jump), 0xFFF73377(Code_Near_Jump), 0xFFF7341B(Code_Near_Jump), 0xFFF7343F(Code_Near_Jump), 0xFFF73455(Code_Near_Jump)
  FFF7346A  7201E800          add     #10Ch+var_24, sp, r1
  FFF7346E  057F3E00          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
  FFF73472  EC81              mov.l   [r8], r1
  FFF73474  6622              mov.l   #2, r2
  FFF73476  05734800          bsr.a   sub_FFF77CE9  ; XREF OUT: 0xFFF77CE9:sub_FFF77CE9
  FFF7347A  EF61              mov.l   r6, r1
  FFF7347C  3F6C4A            rtsd    #128h, r6-r12
loc_FFF7347F:
  ; XREF IN: 0xFFF730DB(Code_Near_Jump)
  FFF7347F  FB1AFCB9          mov.l   #-4604h, r1
  FFF73483  3F6C4A            rtsd    #128h, r6-r12
