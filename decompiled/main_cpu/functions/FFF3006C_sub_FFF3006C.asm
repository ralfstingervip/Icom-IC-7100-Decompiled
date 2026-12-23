; ============================================================================
; Function: sub_FFF3006C
; Address:  0xFFF3006C - 0xFFF30325 (size=697 bytes, chunks=1)
; Callees (17):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF59FB1 (sub_FFF59FB1) [Code_Near_Call]
;   -> 0xFFF2649D (sub_FFF2649D) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4B3FE (sub_FFF4B3FE) [Code_Near_Call]
;   -> 0xFFF2F777 (sub_FFF2F777) [Code_Near_Call]
;   -> 0xFFF2F813 (sub_FFF2F813) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
;   -> 0xFFF59E54 (sub_FFF59E54) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF28862 (sub_FFF28862) [Code_Near_Call]
;   -> 0xFFF2F945 (sub_FFF2F945) [Code_Near_Call]
;   -> 0xFFF2F981 (sub_FFF2F981) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; Strings referenced (2):
;   0xFFF9EA4C: 'RX  :'
;   0xFFF9C89B: '----/--/-- --:------'
; ============================================================================

sub_FFF3006C:
  ; XREF IN: 0xFFF81AE4(Data_Offset)
  FFF3006C  6E6D              pushm   r6-r13
  FFF3006E  6040              sub     #4, sp
  FFF30070  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF30076  B94D              movu.w  0Ah[r4], r5
  FFF30078  FB7217B20000      mov.l   #byte_B217, r7  ; XREF OUT: 0x0000B217:byte_B217
  FFF3007E  7152DB            add     #-25h, r5, r2
  FFF30081  EF71              mov.l   r7, r1
  FFF30083  5F22              movu.w  r2, r2
  FFF30085  3932E6            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF30088  FB621AD60000      mov.l   #byte_D61A, r6  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF3008E  5864              movu.b  [r6], r4
  FFF30090  660A              mov.l   #0, r10
  FFF30092  6214              add     #1, r4
  FFF30094  81FC              mov.b   r4, 7[r7]
  FFF30096  051B9F02          bsr.a   sub_FFF59FB1  ; XREF OUT: 0xFFF59FB1:sub_FFF59FB1
  FFF3009A  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF300A0  595287            movu.b  87h[r5], r2
  FFF300A3  8271              mov.b   r1, 8[r7]
  FFF300A5  717102            add     #2, r7, r1
  FFF300A8  05F563FF          bsr.a   sub_FFF2649D  ; XREF OUT: 0xFFF2649D:sub_FFF2649D
  FFF300AC  5866              movu.b  [r6], r6
  FFF300AE  71710A            add     #0Ah, r7, r1
  FFF300B1  6216              add     #1, r6
  FFF300B3  FB224CEAF9FF      mov.l   #aRx_0, r2; "RX  :"  ; XREF OUT: 0xFFF9EA4C:aRx_0
  FFF300B9  6653              mov.l   #5, r3
  FFF300BB  7F8F              smovf
  FFF300BD  5B66              movu.b  r6, r6
  FFF300BF  66A2              mov.l   #0Ah, r2
  FFF300C1  EF65              mov.l   r6, r5
  FFF300C3  FC2325            div     r2, r5
  FFF300C6  715330            add     #30h, r5, r3 ; '0'
  FFF300C9  EF65              mov.l   r6, r5
  FFF300CB  FC2325            div     r2, r5
  FFF300CE  4F25              mul     r2, r5
  FFF300D0  4356              sub     r5, r6
  FFF300D2  8373              mov.b   r3, 0Ch[r7]
  FFF300D4  716430            add     #30h, r6, r4 ; '0'
  FFF300D7  5B33              movu.b  r3, r3
  FFF300D9  837C              mov.b   r4, 0Dh[r7]
  FFF300DB  755330            cmp     #30h, r3 ; '0'
  FFF300DE  1C                bne.s   loc_FFF300E2  ; XREF OUT: 0xFFF300E2:loc_FFF300E2
  FFF300DF  3C7C0F            mov.b   #0Fh, 0Ch[r7]
loc_FFF300E2:
  ; XREF IN: 0xFFF300DE(Code_Near_Jump)
  FFF300E2  B37D              movu.b  0Dh[r7], r5
  FFF300E4  755530            cmp     #30h, r5 ; '0'
  FFF300E7  1C                bne.s   loc_FFF300EB  ; XREF OUT: 0xFFF300EB:loc_FFF300EB
  FFF300E8  3C7D0F            mov.b   #0Fh, 0Dh[r7]
loc_FFF300EB:
  ; XREF IN: 0xFFF300E7(Code_Near_Jump)
  FFF300EB  FBF2A2340000      mov.l   #byte_34A2, r15  ; XREF OUT: 0x000034A2:byte_34A2
  FFF300F1  C0F0              mov.b   [r15], 4+var_4[sp]
  FFF300F3  FBD2BA340000      mov.l   #byte_34BA, r13  ; XREF OUT: 0x000034BA:byte_34BA
  FFF300F9  FBC2B2340000      mov.l   #byte_34B2, r12  ; XREF OUT: 0x000034B2:byte_34B2
  FFF300FF  F406              btst    #6, [sp].b
  FFF30101  FCDB52            scgeu.l r5
  FFF30104  EFD2              mov.l   r13, r2
  FFF30106  EFC1              mov.l   r12, r1
  FFF30108  6683              mov.l   #8, r3
  FFF3010A  EF5B              mov.l   r5, r11
  FFF3010C  EF56              mov.l   r5, r6
  FFF3010E  05EDB404          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF30112  6101              cmp     #0, r1
  FFF30114  17                beq.s   loc_FFF3011B  ; XREF OUT: 0xFFF3011B:loc_FFF3011B
  FFF30115  6106              cmp     #0, r6
  FFF30117  1C                bne.s   loc_FFF3011B  ; XREF OUT: 0xFFF3011B:loc_FFF3011B
  FFF30118  F17709            bset    #7, 9[r7].b
loc_FFF3011B:
  ; XREF IN: 0xFFF30114(Code_Near_Jump), 0xFFF30117(Code_Near_Jump)
  FFF3011B  FB12E8340000      mov.l   #byte_34E8, r1  ; XREF OUT: 0x000034E8:byte_34E8
  FFF30121  05DDB201          bsr.a   sub_FFF4B3FE  ; XREF OUT: 0xFFF4B3FE:sub_FFF4B3FE
  FFF30125  6101              cmp     #0, r1
  FFF30127  14                beq.s   loc_FFF3012B  ; XREF OUT: 0xFFF3012B:loc_FFF3012B
  FFF30128  F17609            bset    #6, 9[r7].b
loc_FFF3012B:
  ; XREF IN: 0xFFF30127(Code_Near_Jump)
  FFF3012B  6106              cmp     #0, r6
  FFF3012D  14                beq.s   loc_FFF30131  ; XREF OUT: 0xFFF30131:loc_FFF30131
  FFF3012E  F17509            bset    #5, 9[r7].b
loc_FFF30131:
  ; XREF IN: 0xFFF3012D(Code_Near_Jump)
  FFF30131  71710F            add     #0Fh, r7, r1
  FFF30134  3943F6            bsr.w   sub_FFF2F777  ; XREF OUT: 0xFFF2F777:sub_FFF2F777
  FFF30137  71712F            add     #2Fh, r7, r1 ; '/'
  FFF3013A  39D9F6            bsr.w   sub_FFF2F813  ; XREF OUT: 0xFFF2F813:sub_FFF2F813
  FFF3013D  6040              sub     #4, sp
  FFF3013F  FBF2A2340000      mov.l   #byte_34A2, r15  ; XREF OUT: 0x000034A2:byte_34A2
  FFF30145  EDF20A            mov.l   28h[r15], r2
  FFF30148  F80401            mov.b   #1, 8+var_8[sp]
  FFF3014B  71716F            add     #6Fh, r7, r1 ; 'o'
  FFF3014E  6614              mov.l   #1, r4
  FFF30150  6603              mov.l   #0, r3
  FFF30152  054C4FFF          bsr.a   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF30156  6240              add     #4, sp
  FFF30158  717862            add     #62h, r7, r8 ; 'b'
  FFF3015B  EF81              mov.l   r8, r1
  FFF3015D  66D3              mov.l   #0Dh, r3
  FFF3015F  754220            mov.l   #20h, r2 ; ' '
  FFF30162  7F88              sstr.b
  FFF30164  717950            add     #50h, r7, r9 ; 'P'
  FFF30167  EF91              mov.l   r9, r1
  FFF30169  754312            mov.l   #12h, r3
  FFF3016C  754220            mov.l   #20h, r2 ; ' '
  FFF3016F  7F88              sstr.b
  FFF30171  FB12A6340000      mov.l   #byte_34A6, r1  ; XREF OUT: 0x000034A6:byte_34A6
  FFF30177  05DD9C02          bsr.a   sub_FFF59E54  ; XREF OUT: 0xFFF59E54:sub_FFF59E54
  FFF3017B  6101              cmp     #0, r1
  FFF3017D  3BDF00            bne.w   loc_FFF3025C  ; XREF OUT: 0xFFF3025C:loc_FFF3025C
  FFF30180  39A1BC            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF30183  EF13              mov.l   r1, r3
  FFF30185  EFC1              mov.l   r12, r1
  FFF30187  6682              mov.l   #8, r2
  FFF30189  05FEB1FE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF3018D  EF16              mov.l   r1, r6
  FFF3018F  3992BC            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF30192  EF13              mov.l   r1, r3
  FFF30194  EFD1              mov.l   r13, r1
  FFF30196  6682              mov.l   #8, r2
  FFF30198  05EFB1FE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF3019C  6106              cmp     #0, r6
  FFF3019E  2130              bne.b   loc_FFF301CE  ; XREF OUT: 0xFFF301CE:loc_FFF301CE
  FFF301A0  6101              cmp     #0, r1
  FFF301A2  212C              bne.b   loc_FFF301CE  ; XREF OUT: 0xFFF301CE:loc_FFF301CE
  FFF301A4  610B              cmp     #0, r11
  FFF301A6  2128              bne.b   loc_FFF301CE  ; XREF OUT: 0xFFF301CE:loc_FFF301CE
  FFF301A8  FBF2A2340000      mov.l   #byte_34A2, r15  ; XREF OUT: 0x000034A2:byte_34A2
  FFF301AE  EDF50A            mov.l   28h[r15], r5
  FFF301B1  6105              cmp     #0, r5
  FFF301B3  3AA900            beq.w   loc_FFF3025C  ; XREF OUT: 0xFFF3025C:loc_FFF3025C
  FFF301B6  740500CA9A3B      cmp     #3B9ACA00h, r5
  FFF301BC  2305              bltu.b  loc_FFF301C1  ; XREF OUT: 0xFFF301C1:loc_FFF301C1
  FFF301BE  389E00            bra.w   loc_FFF3025C  ; XREF OUT: 0xFFF3025C:loc_FFF3025C
loc_FFF301C1:
  ; XREF IN: 0xFFF301BC(Code_Near_Jump)
  FFF301C1  B27D              movu.b  9[r7], r5
  FFF301C3  7625E700          and     #0E7h, r5
  FFF301C7  7845              bset    #4, r5
  FFF301C9  827D              mov.b   r5, 9[r7]
  FFF301CB  389100            bra.w   loc_FFF3025C  ; XREF OUT: 0xFFF3025C:loc_FFF3025C
loc_FFF301CE:
  ; XREF IN: 0xFFF3019E(Code_Near_Jump), 0xFFF301A2(Code_Near_Jump), 0xFFF301A6(Code_Near_Jump)
  FFF301CE  610B              cmp     #0, r11
  FFF301D0  2032              beq.b   loc_FFF30202  ; XREF OUT: 0xFFF30202:loc_FFF30202
  FFF301D2  6106              cmp     #0, r6
  FFF301D4  205E              beq.b   loc_FFF30232  ; XREF OUT: 0xFFF30232:loc_FFF30232
  FFF301D6  B27D              movu.b  9[r7], r5
  FFF301D8  EF81              mov.l   r8, r1
  FFF301DA  7625E700          and     #0E7h, r5
  FFF301DE  7835              bset    #3, r5
  FFF301E0  827D              mov.b   r5, 9[r7]
  FFF301E2  EFC2              mov.l   r12, r2
  FFF301E4  6683              mov.l   #8, r3
  FFF301E6  7F8F              smovf
  FFF301E8  FB521DD60000      mov.l   #byte_D61D, r5  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF301EE  F55548            btst    #5, 48h[r5].b
  FFF301F1  2141              bne.b   loc_FFF30232  ; XREF OUT: 0xFFF30232:loc_FFF30232
  FFF301F3  EF91              mov.l   r9, r1
  FFF301F5  FB2241D60000      mov.l   #byte_D641, r2  ; XREF OUT: 0x0000D641:byte_D641
  FFF301FB  754312            mov.l   #12h, r3
  FFF301FE  7F8F              smovf
  FFF30200  2E30              bra.b   loc_FFF30230  ; XREF OUT: 0xFFF30230:loc_FFF30230
loc_FFF30202:
  ; XREF IN: 0xFFF301D0(Code_Near_Jump)
  FFF30202  6101              cmp     #0, r1
  FFF30204  202E              beq.b   loc_FFF30232  ; XREF OUT: 0xFFF30232:loc_FFF30232
  FFF30206  B27C              movu.b  9[r7], r4
  FFF30208  EF81              mov.l   r8, r1
  FFF3020A  7624E700          and     #0E7h, r4
  FFF3020E  7834              bset    #3, r4
  FFF30210  827C              mov.b   r4, 9[r7]
  FFF30212  EFD2              mov.l   r13, r2
  FFF30214  6683              mov.l   #8, r3
  FFF30216  7F8F              smovf
  FFF30218  FB521DD60000      mov.l   #byte_D61D, r5  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF3021E  F55448            btst    #4, 48h[r5].b
  FFF30221  2111              bne.b   loc_FFF30232  ; XREF OUT: 0xFFF30232:loc_FFF30232
  FFF30223  EF91              mov.l   r9, r1
  FFF30225  FB2253D60000      mov.l   #byte_D653, r2  ; XREF OUT: 0x0000D653:byte_D653
  FFF3022B  754312            mov.l   #12h, r3
  FFF3022E  7F8F              smovf
loc_FFF30230:
  ; XREF IN: 0xFFF30200(Code_Near_Jump)
  FFF30230  661A              mov.l   #1, r10
loc_FFF30232:
  ; XREF IN: 0xFFF301D4(Code_Near_Jump), 0xFFF301F1(Code_Near_Jump), 0xFFF30204(Code_Near_Jump), 0xFFF30221(Code_Near_Jump)
  FFF30232  FB621AD60000      mov.l   #byte_D61A, r6  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF30238  B06D              movu.b  1[r6], r5
  FFF3023A  6105              cmp     #0, r5
  FFF3023C  201C              beq.b   loc_FFF30258  ; XREF OUT: 0xFFF30258:loc_FFF30258
  FFF3023E  610A              cmp     #0, r10
  FFF30240  2013              beq.b   loc_FFF30253  ; XREF OUT: 0xFFF30253:loc_FFF30253
  FFF30242  39DFBB            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF30245  EF13              mov.l   r1, r3
  FFF30247  EF91              mov.l   r9, r1
  FFF30249  754212            mov.l   #12h, r2
  FFF3024C  053BB1FE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF30250  6101              cmp     #0, r1
  FFF30252  16                beq.s   loc_FFF30258  ; XREF OUT: 0xFFF30258:loc_FFF30258
loc_FFF30253:
  ; XREF IN: 0xFFF30240(Code_Near_Jump)
  FFF30253  F9744F00          mov.b   #0, 4Fh[r7]
  FFF30257  0D                bra.s   loc_FFF3025C  ; XREF OUT: 0xFFF3025C:loc_FFF3025C
loc_FFF30258:
  ; XREF IN: 0xFFF3023C(Code_Near_Jump), 0xFFF30252(Code_Near_Jump)
  FFF30258  F9744F01          mov.b   #1, 4Fh[r7]
loc_FFF3025C:
  ; XREF IN: 0xFFF3017D(Code_Near_Jump), 0xFFF301B3(Code_Near_Jump), 0xFFF301BE(Code_Near_Jump), 0xFFF301CB(Code_Near_Jump), 0xFFF30257(Code_Near_Jump)
  FFF3025C  FB12D4340000      mov.l   #byte_34D4, r1  ; XREF OUT: 0x000034D4:byte_34D4
  FFF30262  754214            mov.l   #14h, r2
  FFF30265  05FD85FF          bsr.a   sub_FFF28862  ; XREF OUT: 0xFFF28862:sub_FFF28862
  FFF30269  717179            add     #79h, r7, r1 ; 'y'
  FFF3026C  FB22D4340000      mov.l   #byte_34D4, r2  ; XREF OUT: 0x000034D4:byte_34D4
  FFF30272  754314            mov.l   #14h, r3
  FFF30275  7F8F              smovf
  FFF30277  F9748D28          mov.b   #28h, 8Dh[r7] ; '('
  FFF3027B  F9749E29          mov.b   #29h, 9Eh[r7] ; ')'
  FFF3027F  FB2294C8F9FF      mov.l   #unk_FFF9C894, r2  ; XREF OUT: 0xFFF9C894:unk_FFF9C894
  FFF30285  FB12CE340000      mov.l   #byte_34CE, r1  ; XREF OUT: 0x000034CE:byte_34CE
  FFF3028B  6633              mov.l   #3, r3
  FFF3028D  056EB304          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF30291  6101              cmp     #0, r1
  FFF30293  202E              beq.b   loc_FFF302C1  ; XREF OUT: 0xFFF302C1:loc_FFF302C1
  FFF30295  FB2294C8F9FF      mov.l   #unk_FFF9C894, r2  ; XREF OUT: 0xFFF9C894:unk_FFF9C894
  FFF3029B  FB12D1340000      mov.l   #byte_34D1, r1  ; XREF OUT: 0x000034D1:byte_34D1
  FFF302A1  6633              mov.l   #3, r3
  FFF302A3  0558B304          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF302A7  6101              cmp     #0, r1
  FFF302A9  2018              beq.b   loc_FFF302C1  ; XREF OUT: 0xFFF302C1:loc_FFF302C1
  FFF302AB  72718E00          add     #8Eh, r7, r1
  FFF302AF  3996F6            bsr.w   sub_FFF2F945  ; XREF OUT: 0xFFF2F945:sub_FFF2F945
  FFF302B2  F9749804          mov.b   #4, 98h[r7]
  FFF302B6  72719900          add     #99h, r7, r1
  FFF302BA  6602              mov.l   #0, r2
  FFF302BC  39C5F6            bsr.w   sub_FFF2F981  ; XREF OUT: 0xFFF2F981:sub_FFF2F981
  FFF302BF  2E11              bra.b   loc_FFF302D0  ; XREF OUT: 0xFFF302D0:loc_FFF302D0
loc_FFF302C1:
  ; XREF IN: 0xFFF30293(Code_Near_Jump), 0xFFF302A9(Code_Near_Jump)
  FFF302C1  72718E00          add     #8Eh, r7, r1
  FFF302C5  FB229BC8F9FF      mov.l   #asc_FFF9C89B, r2; "----/--/-- --:------"  ; XREF OUT: 0xFFF9C89B:asc_FFF9C89B
  FFF302CB  754310            mov.l   #10h, r3
  FFF302CE  7F8F              smovf
loc_FFF302D0:
  ; XREF IN: 0xFFF302BF(Code_Near_Jump)
  FFF302D0  72768D00          add     #8Dh, r7, r6
  FFF302D4  EF61              mov.l   r6, r1
  FFF302D6  754212            mov.l   #12h, r2
  FFF302D9  0591B0FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF302DD  EF12              mov.l   r1, r2
  FFF302DF  EF61              mov.l   r6, r1
  FFF302E1  66F4              mov.l   #0Fh, r4
  FFF302E3  754330            mov.l   #30h, r3 ; '0'
  FFF302E6  056D7DFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF302EA  EF61              mov.l   r6, r1
  FFF302EC  754212            mov.l   #12h, r2
  FFF302EF  057BB0FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF302F3  EF12              mov.l   r1, r2
  FFF302F5  EF61              mov.l   r6, r1
  FFF302F7  6644              mov.l   #4, r4
  FFF302F9  754320            mov.l   #20h, r3 ; ' '
  FFF302FC  05577DFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF30300  EF61              mov.l   r6, r1
  FFF30302  754212            mov.l   #12h, r2
  FFF30305  0565B0FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF30309  EF12              mov.l   r1, r2
  FFF3030B  EF61              mov.l   r6, r1
  FFF3030D  754414            mov.l   #14h, r4
  FFF30310  75432D            mov.l   #2Dh, r3 ; '-'
  FFF30313  05407DFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF30317  72729F00          add     #9Fh, r7, r2
  FFF3031B  6601              mov.l   #0, r1
  FFF3031D  6240              add     #4, sp
  FFF3031F  6F6D              popm    r6-r13
  FFF30321  04FE4CFF          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
