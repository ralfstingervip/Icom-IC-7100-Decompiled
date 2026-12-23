; ============================================================================
; Function: sub_FFF69424
; Address:  0xFFF69424 - 0xFFF697B6 (size=914 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A2D6 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (24):
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5DF3C (sub_FFF5DF3C) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF650D7 (sub_FFF650D7) [Code_Near_Call]
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF6BA98 (sub_FFF6BA98) [Code_Near_Call]
;   -> 0xFFF6B9AB (sub_FFF6B9AB) [Code_Near_Call]
;   -> 0xFFF6B9D2 (sub_FFF6B9D2) [Code_Near_Call]
;   -> 0xFFF6B488 (sub_FFF6B488) [Code_Near_Call]
;   -> 0xFFF5EB40 (sub_FFF5EB40) [Code_Near_Call]
;   -> 0xFFF5E8B9 (sub_FFF5E8B9) [Code_Near_Call]
;   -> 0xFFF5DD10 (sub_FFF5DD10) [Code_Near_Call]
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
;   -> 0xFFF6B793 (sub_FFF6B793) [Code_Near_Call]
;   -> 0xFFF3B173 (sub_FFF3B164) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF5DEEE (sub_FFF5DEEE) [Code_Near_Call]
;   -> 0xFFF6B630 (sub_FFF6B630) [Code_Near_Call]
;   -> 0xFFF6BC1D (sub_FFF6BC1D) [Code_Near_Call]
;   -> 0xFFF6BB9D (sub_FFF6BB9D) [Code_Near_Call]
;   -> 0xFFF6BCCA (sub_FFF6BCCA) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF69424:
  ; XREF IN: 0xFFF6A2D6(Code_Near_Call)
  FFF69424  6E69              pushm   r6-r9
  FFF69426  6040              sub     #4, sp
  FFF69428  FB92581C0100      mov.l   #byte_11C58, r9  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6942E  C391              mov.b   r1, [r9]
  FFF69430  5B11              movu.b  r1, r1
  FFF69432  75512F            cmp     #2Fh, r1 ; '/'
  FFF69435  2022              beq.b   loc_FFF69457  ; XREF OUT: 0xFFF69457:loc_FFF69457
  FFF69437  755114            cmp     #14h, r1
  FFF6943A  2039              beq.b   loc_FFF69473  ; XREF OUT: 0xFFF69473:loc_FFF69473
  FFF6943C  755129            cmp     #29h, r1 ; ')'
  FFF6943F  3A8F00            beq.w   loc_FFF694CE  ; XREF OUT: 0xFFF694CE:loc_FFF694CE
  FFF69442  755115            cmp     #15h, r1
  FFF69445  3A6601            beq.w   loc_FFF695AB  ; XREF OUT: 0xFFF695AB:loc_FFF695AB
  FFF69448  75512A            cmp     #2Ah, r1 ; '*'
  FFF6944B  3A1202            beq.w   loc_FFF6965D  ; XREF OUT: 0xFFF6965D:loc_FFF6965D
  FFF6944E  755116            cmp     #16h, r1
  FFF69451  3A8702            beq.w   loc_FFF696D8  ; XREF OUT: 0xFFF696D8:loc_FFF696D8
  FFF69454  385D03            bra.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
loc_FFF69457:
  ; XREF IN: 0xFFF69435(Code_Near_Jump)
  FFF69457  05723BFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6945B  6101              cmp     #0, r1
  FFF6945D  3A5403            beq.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
  FFF69460  05DC4AFF          bsr.a   sub_FFF5DF3C  ; XREF OUT: 0xFFF5DF3C:sub_FFF5DF3C
  FFF69464  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6946A  F15F47            bclr    #7, 47h[r5].b
  FFF6946D  F89414            mov.b   #14h, [r9]
  FFF69470  384103            bra.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
loc_FFF69473:
  ; XREF IN: 0xFFF6943A(Code_Near_Jump)
  FFF69473  EF01              mov.l   sp, r1
  FFF69475  05084EFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF69479  6101              cmp     #0, r1
  FFF6947B  2135              bne.b   loc_FFF694B0  ; XREF OUT: 0xFFF694B0:loc_FFF694B0
  FFF6947D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF69483  B94D              movu.w  0Ah[r4], r5
  FFF69485  755535            cmp     #35h, r5 ; '5'
  FFF69488  2112              bne.b   loc_FFF6949A  ; XREF OUT: 0xFFF6949A:loc_FFF6949A
  FFF6948A  FB8288220000      mov.l   #byte_2288, r8  ; XREF OUT: 0x00002288:byte_2288
  FFF69490  F9847001          mov.b   #1, 70h[r8]
  FFF69494  F89429            mov.b   #29h, [r9] ; ')'
  FFF69497  38DC02            bra.w   loc_FFF69773  ; XREF OUT: 0xFFF69773:loc_FFF69773
loc_FFF6949A:
  ; XREF IN: 0xFFF69488(Code_Near_Jump)
  FFF6949A  FB12B81C0100      mov.l   #byte_11CB8, r1  ; XREF OUT: 0x00011CB8:byte_11CB8
  FFF694A0  6602              mov.l   #0, r2
  FFF694A2  0535BCFF          bsr.a   sub_FFF650D7  ; XREF OUT: 0xFFF650D7:sub_FFF650D7
  FFF694A6  6101              cmp     #0, r1
  FFF694A8  2120              bne.b   loc_FFF694C8  ; XREF OUT: 0xFFF694C8:loc_FFF694C8
  FFF694AA  F8943C            mov.b   #3Ch, [r9] ; '<'
  FFF694AD  38C602            bra.w   loc_FFF69773  ; XREF OUT: 0xFFF69773:loc_FFF69773
loc_FFF694B0:
  ; XREF IN: 0xFFF6947B(Code_Near_Jump)
  FFF694B0  7501FF            cmp     #-1, r1
  FFF694B3  3BFE02            bne.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
  FFF694B6  6605              mov.l   #0, r5
  FFF694B8  FB6210210000      mov.l   #byte_2110, r6  ; XREF OUT: 0x00002110:byte_2110
  FFF694BE  FB8288220000      mov.l   #byte_2288, r8  ; XREF OUT: 0x00002288:byte_2288
  FFF694C4  E365              mov.l   r5, [r6]
  FFF694C6  E385              mov.l   r5, [r8]
loc_FFF694C8:
  ; XREF IN: 0xFFF694A8(Code_Near_Jump)
  FFF694C8  F89400            mov.b   #0, [r9]
  FFF694CB  38A802            bra.w   loc_FFF69773  ; XREF OUT: 0xFFF69773:loc_FFF69773
loc_FFF694CE:
  ; XREF IN: 0xFFF6943F(Code_Near_Jump)
  FFF694CE  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF694D4  5845              movu.b  [r4], r5
  FFF694D6  6105              cmp     #0, r5
  FFF694D8  3BB600            bne.w   loc_FFF6958E  ; XREF OUT: 0xFFF6958E:loc_FFF6958E
  FFF694DB  054E9CFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF694DF  6161              cmp     #6, r1
  FFF694E1  3AAD00            beq.w   loc_FFF6958E  ; XREF OUT: 0xFFF6958E:loc_FFF6958E
  FFF694E4  05E53AFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF694E8  6101              cmp     #0, r1
  FFF694EA  3AC702            beq.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
  FFF694ED  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF694F3  F15F78            bclr    #7, 78h[r5].b
  FFF694F6  FB8288220000      mov.l   #byte_2288, r8  ; XREF OUT: 0x00002288:byte_2288
  FFF694FC  F98937FFFF        mov.w   #-1, 6Eh[r8]
  FFF69501  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF69507  6607              mov.l   #0, r7
  FFF69509  398F25            bsr.w   sub_FFF6BA98  ; XREF OUT: 0xFFF6BA98:sub_FFF6BA98
  FFF6950C  EF76              mov.l   r7, r6
  FFF6950E  6101              cmp     #0, r1
  FFF69510  2010              beq.b   loc_FFF69520  ; XREF OUT: 0xFFF69520:loc_FFF69520
  FFF69512  FB72E1220000      mov.l   #byte_22E1, r7  ; XREF OUT: 0x000022E1:byte_22E1
  FFF69518  FB62F6220000      mov.l   #byte_22F6, r6  ; XREF OUT: 0x000022F6:byte_22F6
  FFF6951E  2E1D              bra.b   loc_FFF6953B  ; XREF OUT: 0xFFF6953B:loc_FFF6953B
loc_FFF69520:
  ; XREF IN: 0xFFF69510(Code_Near_Jump)
  FFF69520  6611              mov.l   #1, r1
  FFF69522  398924            bsr.w   sub_FFF6B9AB  ; XREF OUT: 0xFFF6B9AB:sub_FFF6B9AB
  FFF69525  6602              mov.l   #0, r2
  FFF69527  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6952D  39A524            bsr.w   sub_FFF6B9D2  ; XREF OUT: 0xFFF6B9D2:sub_FFF6B9D2
  FFF69530  39581F            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF69533  6603              mov.l   #0, r3
  FFF69535  EF32              mov.l   r3, r2
  FFF69537  050956FF          bsr.a   sub_FFF5EB40  ; XREF OUT: 0xFFF5EB40:sub_FFF5EB40
loc_FFF6953B:
  ; XREF IN: 0xFFF6951E(Code_Near_Jump)
  FFF6953B  FB12B81C0100      mov.l   #byte_11CB8, r1  ; XREF OUT: 0x00011CB8:byte_11CB8
  FFF69541  FB22831C0100      mov.l   #byte_11C83, r2  ; XREF OUT: 0x00011C83:byte_11C83
  FFF69547  FB36FF            mov.l   #-1, r3
  FFF6954A  7F87              smovu
  FFF6954C  056D53FF          bsr.a   sub_FFF5E8B9  ; XREF OUT: 0xFFF5E8B9:sub_FFF5E8B9
  FFF69550  39381F            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF69553  FB4200000007      mov.l   #7000000h, r4
  FFF69559  6C31              shll    #3, r1
  FFF6955B  4B14              add     r1, r4
  FFF6955D  F44A              push.l  [r4]
  FFF6955F  7EA6              push.l  r6
  FFF69561  7EA7              push.l  r7
  FFF69563  6040              sub     #4, sp
  FFF69565  F8090201          mov.w   #102h, 14h+var_14[sp]
  FFF69569  FB4214210000      mov.l   #byte_2114, r4  ; XREF OUT: 0x00002114:byte_2114
  FFF6956F  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF69575  FB2260250000      mov.l   #byte_2560, r2  ; XREF OUT: 0x00002560:byte_2560
  FFF6957B  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF69581  058F47FF          bsr.a   sub_FFF5DD10  ; XREF OUT: 0xFFF5DD10:sub_FFF5DD10
  FFF69585  710010            add     #10h, sp, sp
  FFF69588  F89415            mov.b   #15h, [r9]
  FFF6958B  382602            bra.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
loc_FFF6958E:
  ; XREF IN: 0xFFF694D8(Code_Near_Jump), 0xFFF694E1(Code_Near_Jump)
  FFF6958E  39F91D            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF69591  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF69597  5845              movu.b  [r4], r5
  FFF69599  6105              cmp     #0, r5
  FFF6959B  3B3701            bne.w   loc_FFF696D2  ; XREF OUT: 0xFFF696D2:loc_FFF696D2
  FFF6959E  6121              cmp     #2, r1
  FFF695A0  3A1102            beq.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
  FFF695A3  6111              cmp     #1, r1
  FFF695A5  3B2D01            bne.w   loc_FFF696D2  ; XREF OUT: 0xFFF696D2:loc_FFF696D2
  FFF695A8  380902            bra.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
loc_FFF695AB:
  ; XREF IN: 0xFFF69445(Code_Near_Jump)
  FFF695AB  EF01              mov.l   sp, r1
  FFF695AD  05D04CFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF695B1  6101              cmp     #0, r1
  FFF695B3  2176              bne.b   loc_FFF69629  ; XREF OUT: 0xFFF69629:loc_FFF69629
  FFF695B5  FB8288220000      mov.l   #byte_2288, r8  ; XREF OUT: 0x00002288:byte_2288
  FFF695BB  5D8437            movu.w  6Eh[r8], r4
  FFF695BE  FB6210210000      mov.l   #byte_2110, r6  ; XREF OUT: 0x00002110:byte_2110
  FFF695C4  068464            cmp     [r6].l, r4
  FFF695C7  280F              bge.b   loc_FFF695D6  ; XREF OUT: 0xFFF695D6:loc_FFF695D6
  FFF695C9  598370            movu.b  70h[r8], r3
  FFF695CC  6103              cmp     #0, r3
  FFF695CE  10                beq.s   loc_FFF695D6  ; XREF OUT: 0xFFF695D6:loc_FFF695D6
  FFF695CF  D384              mov.w   r4, [r8]
  FFF695D1  FDA245            shar    #2, r4, r5
  FFF695D4  2E2C              bra.b   loc_FFF69600  ; XREF OUT: 0xFFF69600:loc_FFF69600
loc_FFF695D6:
  ; XREF IN: 0xFFF695C7(Code_Near_Jump), 0xFFF695CE(Code_Near_Jump)
  FFF695D6  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF695DC  39BC24            bsr.w   sub_FFF6BA98  ; XREF OUT: 0xFFF6BA98:sub_FFF6BA98
  FFF695DF  6101              cmp     #0, r1
  FFF695E1  16                beq.s   loc_FFF695E7  ; XREF OUT: 0xFFF695E7:loc_FFF695E7
  FFF695E2  6611              mov.l   #1, r1
  FFF695E4  39C723            bsr.w   sub_FFF6B9AB  ; XREF OUT: 0xFFF6B9AB:sub_FFF6B9AB
loc_FFF695E7:
  ; XREF IN: 0xFFF695E1(Code_Near_Jump)
  FFF695E7  EC64              mov.l   [r6], r4
  FFF695E9  6104              cmp     #0, r4
  FFF695EB  2A07              bgt.b   loc_FFF695F2  ; XREF OUT: 0xFFF695F2:loc_FFF695F2
  FFF695ED  F88600            mov.l   #0, [r8]
  FFF695F0  2E13              bra.b   loc_FFF69603  ; XREF OUT: 0xFFF69603:loc_FFF69603
loc_FFF695F2:
  ; XREF IN: 0xFFF695EB(Code_Near_Jump)
  FFF695F2  06C484            cmp     [r8].uw, r4
  FFF695F5  2A0E              bgt.b   loc_FFF69603  ; XREF OUT: 0xFFF69603:loc_FFF69603
  FFF695F7  7145FF            add     #-1, r4, r5
  FFF695FA  D385              mov.w   r5, [r8]
  FFF695FC  5F55              movu.w  r5, r5
  FFF695FE  6A25              shar    #2, r5
loc_FFF69600:
  ; XREF IN: 0xFFF695D4(Code_Near_Jump)
  FFF69600  D78501            mov.w   r5, 2[r8]
loc_FFF69603:
  ; XREF IN: 0xFFF695F0(Code_Near_Jump), 0xFFF695F5(Code_Near_Jump)
  FFF69603  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF69609  6602              mov.l   #0, r2
  FFF6960B  05CCBAFF          bsr.a   sub_FFF650D7  ; XREF OUT: 0xFFF650D7:sub_FFF650D7
  FFF6960F  6111              cmp     #1, r1
  FFF69611  19                bne.s   loc_FFF6961A  ; XREF OUT: 0xFFF6961A:loc_FFF6961A
  FFF69612  FB420C180000      mov.l   #byte_180C, r4  ; XREF OUT: 0x0000180C:byte_180C
  FFF69618  E064              mov.l   [r6], [r4]
loc_FFF6961A:
  ; XREF IN: 0xFFF69611(Code_Near_Jump)
  FFF6961A  6601              mov.l   #0, r1
  FFF6961C  397721            bsr.w   sub_FFF6B793  ; XREF OUT: 0xFFF6B793:sub_FFF6B793
  FFF6961F  05541BFD          bsr.a   loc_FFF3B173  ; XREF OUT: 0xFFF3B173:loc_FFF3B173
  FFF69623  F8942A            mov.b   #2Ah, [r9] ; '*'
  FFF69626  384D01            bra.w   loc_FFF69773  ; XREF OUT: 0xFFF69773:loc_FFF69773
loc_FFF69629:
  ; XREF IN: 0xFFF695B3(Code_Near_Jump)
  FFF69629  7501FF            cmp     #-1, r1
  FFF6962C  212A              bne.b   loc_FFF69656  ; XREF OUT: 0xFFF69656:loc_FFF69656
  FFF6962E  FB6210210000      mov.l   #byte_2110, r6  ; XREF OUT: 0x00002110:byte_2110
  FFF69634  EC65              mov.l   [r6], r5
  FFF69636  FB8288220000      mov.l   #byte_2288, r8  ; XREF OUT: 0x00002288:byte_2288
  FFF6963C  FD744500          max     #0, r5
  FFF69640  E365              mov.l   r5, [r6]
  FFF69642  6605              mov.l   #0, r5
  FFF69644  E385              mov.l   r5, [r8]
  FFF69646  C395              mov.b   r5, [r9]
  FFF69648  059339FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6964C  052329FD          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF69650  F8942D            mov.b   #2Dh, [r9] ; '-'
  FFF69653  384D01            bra.w   loc_FFF697A0  ; XREF OUT: 0xFFF697A0:loc_FFF697A0
loc_FFF69656:
  ; XREF IN: 0xFFF6962C(Code_Near_Jump)
  FFF69656  051D1BFD          bsr.a   loc_FFF3B173  ; XREF OUT: 0xFFF3B173:loc_FFF3B173
  FFF6965A  385701            bra.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
loc_FFF6965D:
  ; XREF IN: 0xFFF6944B(Code_Near_Jump)
  FFF6965D  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF69663  5845              movu.b  [r4], r5
  FFF69665  6105              cmp     #0, r5
  FFF69667  2152              bne.b   loc_FFF696B9  ; XREF OUT: 0xFFF696B9:loc_FFF696B9
  FFF69669  05C09AFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF6966D  6161              cmp     #6, r1
  FFF6966F  204A              beq.b   loc_FFF696B9  ; XREF OUT: 0xFFF696B9:loc_FFF696B9
  FFF69671  055839FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF69675  6101              cmp     #0, r1
  FFF69677  3A3A01            beq.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
  FFF6967A  390E1E            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF6967D  FB5200000007      mov.l   #7000000h, r5
  FFF69683  6C31              shll    #3, r1
  FFF69685  4B15              add     r1, r5
  FFF69687  FB8288220000      mov.l   #byte_2288, r8  ; XREF OUT: 0x00002288:byte_2288
  FFF6968D  EC53              mov.l   [r5], r3
  FFF6968F  5D8201            movu.w  2[r8], r2
  FFF69692  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF69698  055648FF          bsr.a   sub_FFF5DEEE  ; XREF OUT: 0xFFF5DEEE:sub_FFF5DEEE
  FFF6969C  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF696A2  F15747            bset    #7, 47h[r5].b
  FFF696A5  F89416            mov.b   #16h, [r9]
  FFF696A8  6601              mov.l   #0, r1
  FFF696AA  39E920            bsr.w   sub_FFF6B793  ; XREF OUT: 0xFFF6B793:sub_FFF6B793
  FFF696AD  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF696B3  F15678            bset    #6, 78h[r5].b
  FFF696B6  38FB00            bra.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
loc_FFF696B9:
  ; XREF IN: 0xFFF69667(Code_Near_Jump), 0xFFF6966F(Code_Near_Jump)
  FFF696B9  39CE1C            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF696BC  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF696C2  5845              movu.b  [r4], r5
  FFF696C4  6105              cmp     #0, r5
  FFF696C6  210C              bne.b   loc_FFF696D2  ; XREF OUT: 0xFFF696D2:loc_FFF696D2
  FFF696C8  6121              cmp     #2, r1
  FFF696CA  3AE700            beq.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
  FFF696CD  6111              cmp     #1, r1
  FFF696CF  3AE200            beq.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
loc_FFF696D2:
  ; XREF IN: 0xFFF6959B(Code_Near_Jump), 0xFFF695A5(Code_Near_Jump), 0xFFF696C6(Code_Near_Jump)
  FFF696D2  F89400            mov.b   #0, [r9]
  FFF696D5  38DC00            bra.w   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
loc_FFF696D8:
  ; XREF IN: 0xFFF69451(Code_Near_Jump)
  FFF696D8  EF01              mov.l   sp, r1
  FFF696DA  05A34BFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF696DE  6101              cmp     #0, r1
  FFF696E0  3B9900            bne.w   loc_FFF69779  ; XREF OUT: 0xFFF69779:loc_FFF69779
  FFF696E3  FBF2ABD50000      mov.l   #byte_D5AB, r15  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF696E9  F0F4              bset    #4, [r15].b
  FFF696EB  FB72B6220000      mov.l   #byte_22B6, r7  ; XREF OUT: 0x000022B6:byte_22B6
  FFF696F1  EF71              mov.l   r7, r1
  FFF696F3  754315            mov.l   #15h, r3
  FFF696F6  6602              mov.l   #0, r2
  FFF696F8  7F88              sstr.b
  FFF696FA  FB8288220000      mov.l   #byte_2288, r8  ; XREF OUT: 0x00002288:byte_2288
  FFF69700  5C84              movu.w  [r8], r4
  FFF69702  FB2260130000      mov.l   #byte_1360, r2  ; XREF OUT: 0x00001360:byte_1360
  FFF69708  6434              and     #3, r4
  FFF6970A  751430            mul     #30h, r4 ; '0'
  FFF6970D  4B42              add     r4, r2
  FFF6970F  B523              movu.b  14h[r2], r3
  FFF69711  EF71              mov.l   r7, r1
  FFF69713  7F8F              smovf
  FFF69715  39731D            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF69718  EF16              mov.l   r1, r6
  FFF6971A  39161F            bsr.w   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF6971D  EF12              mov.l   r1, r2
  FFF6971F  6603              mov.l   #0, r3
  FFF69721  EF61              mov.l   r6, r1
  FFF69723  051D54FF          bsr.a   sub_FFF5EB40  ; XREF OUT: 0xFFF5EB40:sub_FFF5EB40
  FFF69727  EF72              mov.l   r7, r2
  FFF69729  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6972F  39A322            bsr.w   sub_FFF6B9D2  ; XREF OUT: 0xFFF6B9D2:sub_FFF6B9D2
  FFF69732  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF69738  B94D              movu.w  0Ah[r4], r5
  FFF6973A  755536            cmp     #36h, r5 ; '6'
  FFF6973D  2127              bne.b   loc_FFF69764  ; XREF OUT: 0xFFF69764:loc_FFF69764
  FFF6973F  FB6210210000      mov.l   #byte_2110, r6  ; XREF OUT: 0x00002110:byte_2110
  FFF69745  EC65              mov.l   [r6], r5
  FFF69747  6105              cmp     #0, r5
  FFF69749  2A07              bgt.b   loc_FFF69750  ; XREF OUT: 0xFFF69750:loc_FFF69750
  FFF6974B  39D224            bsr.w   sub_FFF6BC1D  ; XREF OUT: 0xFFF6BC1D:sub_FFF6BC1D
  FFF6974E  2E16              bra.b   loc_FFF69764  ; XREF OUT: 0xFFF69764:loc_FFF69764
loc_FFF69750:
  ; XREF IN: 0xFFF69749(Code_Near_Jump)
  FFF69750  EF73              mov.l   r7, r3
  FFF69752  FB22A1220000      mov.l   #byte_22A1, r2  ; XREF OUT: 0x000022A1:byte_22A1
  FFF69758  FB128D220000      mov.l   #byte_228D, r1  ; XREF OUT: 0x0000228D:byte_228D
  FFF6975E  393F24            bsr.w   sub_FFF6BB9D  ; XREF OUT: 0xFFF6BB9D:sub_FFF6BB9D
  FFF69761  396925            bsr.w   sub_FFF6BCCA  ; XREF OUT: 0xFFF6BCCA:sub_FFF6BCCA
loc_FFF69764:
  ; XREF IN: 0xFFF6973D(Code_Near_Jump), 0xFFF6974E(Code_Near_Jump)
  FFF69764  F89400            mov.b   #0, [r9]
  FFF69767  050C1AFD          bsr.a   loc_FFF3B173  ; XREF OUT: 0xFFF3B173:loc_FFF3B173
  FFF6976B  FBF2ABD50000      mov.l   #byte_D5AB, r15  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF69771  F0F4              bset    #4, [r15].b
loc_FFF69773:
  ; XREF IN: 0xFFF69497(Code_Near_Jump), 0xFFF694AD(Code_Near_Jump), 0xFFF694CB(Code_Near_Jump), 0xFFF69626(Code_Near_Jump)
  FFF69773  056838FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF69777  2E3A              bra.b   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
loc_FFF69779:
  ; XREF IN: 0xFFF696E0(Code_Near_Jump)
  FFF69779  7501FF            cmp     #-1, r1
  FFF6977C  2135              bne.b   loc_FFF697B1  ; XREF OUT: 0xFFF697B1:loc_FFF697B1
  FFF6977E  FB6210210000      mov.l   #byte_2110, r6  ; XREF OUT: 0x00002110:byte_2110
  FFF69784  EC65              mov.l   [r6], r5
  FFF69786  FB8288220000      mov.l   #byte_2288, r8  ; XREF OUT: 0x00002288:byte_2288
  FFF6978C  FD744500          max     #0, r5
  FFF69790  E365              mov.l   r5, [r6]
  FFF69792  6605              mov.l   #0, r5
  FFF69794  E385              mov.l   r5, [r8]
  FFF69796  C395              mov.b   r5, [r9]
  FFF69798  054338FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6979C  05D327FD          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF697A0:
  ; XREF IN: 0xFFF69653(Code_Near_Jump)
  FFF697A0  6603              mov.l   #0, r3
  FFF697A2  6612              mov.l   #1, r2
  FFF697A4  75412D            mov.l   #2Dh, r1 ; '-'
  FFF697A7  050778FA          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF697AB  6621              mov.l   #2, r1
  FFF697AD  0523C4F9          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF697B1:
  ; XREF IN: 0xFFF69454(Code_Near_Jump), 0xFFF6945D(Code_Near_Jump), 0xFFF69470(Code_Near_Jump), 0xFFF694B3(Code_Near_Jump), 0xFFF694EA(Code_Near_Jump), 0xFFF6958B(Code_Near_Jump), 0xFFF695A0(Code_Near_Jump), 0xFFF695A8(Code_Near_Jump), ... (+8)
  FFF697B1  5891              movu.b  [r9], r1
  FFF697B3  3F6905            rtsd    #14h, r6-r9
