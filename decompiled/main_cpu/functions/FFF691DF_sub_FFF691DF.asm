; ============================================================================
; Function: sub_FFF691DF
; Address:  0xFFF691DF - 0xFFF69424 (size=581 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A2D1 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF65F84 (sub_FFF65F84) [Code_Near_Call]
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5E8B9 (sub_FFF5E8B9) [Code_Near_Call]
;   -> 0xFFF5DC0C (sub_FFF5DC0C) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF5DD10 (sub_FFF5DD10) [Code_Near_Call]
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
;   -> 0xFFF5DE6D (sub_FFF5DE6D) [Code_Near_Call]
;   -> 0xFFF3B225 (sub_FFF3B1FD) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F280: 'C:\\IC-7100\\Setting'
; ============================================================================

sub_FFF691DF:
  ; XREF IN: 0xFFF6A2D1(Code_Near_Call)
  FFF691DF  6E6A              pushm   r6-r10
  FFF691E1  6040              sub     #4, sp
  FFF691E3  FBA2581C0100      mov.l   #byte_11C58, r10  ; XREF OUT: 0x00011C58:byte_11C58
  FFF691E9  C3A1              mov.b   r1, [r10]
  FFF691EB  5B11              movu.b  r1, r1
  FFF691ED  75512E            cmp     #2Eh, r1 ; '.'
  FFF691F0  201E              beq.b   loc_FFF6920E  ; XREF OUT: 0xFFF6920E:loc_FFF6920E
  FFF691F2  6111              cmp     #1, r1
  FFF691F4  203C              beq.b   loc_FFF69230  ; XREF OUT: 0xFFF69230:loc_FFF69230
  FFF691F6  755127            cmp     #27h, r1 ; '''
  FFF691F9  2048              beq.b   loc_FFF69241  ; XREF OUT: 0xFFF69241:loc_FFF69241
  FFF691FB  6121              cmp     #2, r1
  FFF691FD  3AB300            beq.w   loc_FFF692B0  ; XREF OUT: 0xFFF692B0:loc_FFF692B0
  FFF69200  755128            cmp     #28h, r1 ; '('
  FFF69203  3A0A01            beq.w   loc_FFF6930D  ; XREF OUT: 0xFFF6930D:loc_FFF6930D
  FFF69206  6131              cmp     #3, r1
  FFF69208  3A4801            beq.w   loc_FFF69350  ; XREF OUT: 0xFFF69350:loc_FFF69350
  FFF6920B  381402            bra.w   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
loc_FFF6920E:
  ; XREF IN: 0xFFF691F0(Code_Near_Jump)
  FFF6920E  0576CDFF          bsr.a   sub_FFF65F84  ; XREF OUT: 0xFFF65F84:sub_FFF65F84
  FFF69212  6101              cmp     #0, r1
  FFF69214  3B0B02            bne.w   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
  FFF69217  05B23DFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6921B  6101              cmp     #0, r1
  FFF6921D  3A0202            beq.w   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
  FFF69220  059956FF          bsr.a   sub_FFF5E8B9  ; XREF OUT: 0xFFF5E8B9:sub_FFF5E8B9
  FFF69224  6621              mov.l   #2, r1
  FFF69226  05E649FF          bsr.a   sub_FFF5DC0C  ; XREF OUT: 0xFFF5DC0C:sub_FFF5DC0C
  FFF6922A  F8A401            mov.b   #1, [r10]
  FFF6922D  38F201            bra.w   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
loc_FFF69230:
  ; XREF IN: 0xFFF691F4(Code_Near_Jump)
  FFF69230  EF01              mov.l   sp, r1
  FFF69232  054B50FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF69236  6101              cmp     #0, r1
  FFF69238  3BAB01            bne.w   loc_FFF693E3  ; XREF OUT: 0xFFF693E3:loc_FFF693E3
  FFF6923B  F8A427            mov.b   #27h, [r10] ; '''
  FFF6923E  389F01            bra.w   loc_FFF693DD  ; XREF OUT: 0xFFF693DD:loc_FFF693DD
loc_FFF69241:
  ; XREF IN: 0xFFF691F9(Code_Near_Jump)
  FFF69241  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF69247  5845              movu.b  [r4], r5
  FFF69249  6105              cmp     #0, r5
  FFF6924B  2146              bne.b   loc_FFF69291  ; XREF OUT: 0xFFF69291:loc_FFF69291
  FFF6924D  05DC9EFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF69251  6161              cmp     #6, r1
  FFF69253  203E              beq.b   loc_FFF69291  ; XREF OUT: 0xFFF69291:loc_FFF69291
  FFF69255  05743DFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF69259  6101              cmp     #0, r1
  FFF6925B  3AC401            beq.w   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
  FFF6925E  6605              mov.l   #0, r5
  FFF69260  7EA5              push.l  r5
  FFF69262  7EA5              push.l  r5
  FFF69264  7EA5              push.l  r5
  FFF69266  6040              sub     #4, sp
  FFF69268  F8090202          mov.w   #202h, 14h+var_14[sp]
  FFF6926C  FB4214210000      mov.l   #byte_2114, r4  ; XREF OUT: 0x00002114:byte_2114
  FFF69272  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF69278  FB2260250000      mov.l   #byte_2560, r2  ; XREF OUT: 0x00002560:byte_2560
  FFF6927E  FB1280F2F9FF      mov.l   #aCIc7100Setting, r1; "C:\\IC-7100\\Setting"  ; XREF OUT: 0xFFF9F280:aCIc7100Setting
  FFF69284  058C4AFF          bsr.a   sub_FFF5DD10  ; XREF OUT: 0xFFF5DD10:sub_FFF5DD10
  FFF69288  710010            add     #10h, sp, sp
  FFF6928B  F8A402            mov.b   #2, [r10]
  FFF6928E  389101            bra.w   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
loc_FFF69291:
  ; XREF IN: 0xFFF6924B(Code_Near_Jump), 0xFFF69253(Code_Near_Jump)
  FFF69291  39F620            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF69294  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF6929A  5845              movu.b  [r4], r5
  FFF6929C  6105              cmp     #0, r5
  FFF6929E  210C              bne.b   loc_FFF692AA  ; XREF OUT: 0xFFF692AA:loc_FFF692AA
  FFF692A0  6121              cmp     #2, r1
  FFF692A2  3A7D01            beq.w   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
  FFF692A5  6111              cmp     #1, r1
  FFF692A7  3A7801            beq.w   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
loc_FFF692AA:
  ; XREF IN: 0xFFF6929E(Code_Near_Jump)
  FFF692AA  F8A400            mov.b   #0, [r10]
  FFF692AD  387201            bra.w   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
loc_FFF692B0:
  ; XREF IN: 0xFFF691FD(Code_Near_Jump)
  FFF692B0  EF01              mov.l   sp, r1
  FFF692B2  05CB4FFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF692B6  6101              cmp     #0, r1
  FFF692B8  214C              bne.b   loc_FFF69304  ; XREF OUT: 0xFFF69304:loc_FFF69304
  FFF692BA  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF692C0  B94D              movu.w  0Ah[r4], r5
  FFF692C2  755572            cmp     #72h, r5 ; 'r'
  FFF692C5  210E              bne.b   loc_FFF692D3  ; XREF OUT: 0xFFF692D3:loc_FFF692D3
  FFF692C7  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF692CD  EC35              mov.l   [r3], r5
  FFF692CF  6215              add     #1, r5
  FFF692D1  E335              mov.l   r5, [r3]
loc_FFF692D3:
  ; XREF IN: 0xFFF692C5(Code_Near_Jump)
  FFF692D3  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF692D9  EC34              mov.l   [r3], r4
  FFF692DB  FBF284220000      mov.l   #byte_2284, r15  ; XREF OUT: 0x00002284:byte_2284
  FFF692E1  6104              cmp     #0, r4
  FFF692E3  2A08              bgt.b   loc_FFF692EB  ; XREF OUT: 0xFFF692EB:loc_FFF692EB
  FFF692E5  F9F60100          mov.l   #0, 4[r15]
  FFF692E9  2E15              bra.b   loc_FFF692FE  ; XREF OUT: 0xFFF692FE:loc_FFF692FE
loc_FFF692EB:
  ; XREF IN: 0xFFF692E3(Code_Near_Jump)
  FFF692EB  06C5F402          cmp     4[r15].uw, r4
  FFF692EF  2A0F              bgt.b   loc_FFF692FE  ; XREF OUT: 0xFFF692FE:loc_FFF692FE
  FFF692F1  7145FF            add     #-1, r4, r5
  FFF692F4  D7F502            mov.w   r5, 4[r15]
  FFF692F7  5F55              movu.w  r5, r5
  FFF692F9  6A25              shar    #2, r5
  FFF692FB  D7F503            mov.w   r5, 6[r15]
loc_FFF692FE:
  ; XREF IN: 0xFFF692E9(Code_Near_Jump), 0xFFF692EF(Code_Near_Jump)
  FFF692FE  F8A428            mov.b   #28h, [r10] ; '('
  FFF69301  38DC00            bra.w   loc_FFF693DD  ; XREF OUT: 0xFFF693DD:loc_FFF693DD
loc_FFF69304:
  ; XREF IN: 0xFFF692B8(Code_Near_Jump)
  FFF69304  7501FF            cmp     #-1, r1
  FFF69307  3AE100            beq.w   loc_FFF693E8  ; XREF OUT: 0xFFF693E8:loc_FFF693E8
  FFF6930A  381101            bra.w   loc_FFF6941B  ; XREF OUT: 0xFFF6941B:loc_FFF6941B
loc_FFF6930D:
  ; XREF IN: 0xFFF69203(Code_Near_Jump)
  FFF6930D  05BC3CFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF69311  6101              cmp     #0, r1
  FFF69313  3A0C01            beq.w   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
  FFF69316  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6931C  B94D              movu.w  0Ah[r4], r5
  FFF6931E  6643              mov.l   #4, r3
  FFF69320  755572            cmp     #72h, r5 ; 'r'
  FFF69323  1B                bne.s   loc_FFF69326  ; XREF OUT: 0xFFF69326:loc_FFF69326
  FFF69324  6633              mov.l   #3, r3
loc_FFF69326:
  ; XREF IN: 0xFFF69323(Code_Near_Jump)
  FFF69326  6604              mov.l   #0, r4
  FFF69328  7EA4              push.l  r4
  FFF6932A  FBF284220000      mov.l   #byte_2284, r15  ; XREF OUT: 0x00002284:byte_2284
  FFF69330  5DF403            movu.w  6[r15], r4
  FFF69333  FB1280F2F9FF      mov.l   #aCIc7100Setting, r1; "C:\\IC-7100\\Setting"  ; XREF OUT: 0xFFF9F280:aCIc7100Setting
  FFF69339  6622              mov.l   #2, r2
  FFF6933B  05324BFF          bsr.a   sub_FFF5DE6D  ; XREF OUT: 0xFFF5DE6D:sub_FFF5DE6D
  FFF6933F  6240              add     #4, sp
  FFF69341  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF69347  F15747            bset    #7, 47h[r5].b
  FFF6934A  F8A403            mov.b   #3, [r10]
  FFF6934D  38D200            bra.w   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
loc_FFF69350:
  ; XREF IN: 0xFFF69208(Code_Near_Jump)
  FFF69350  EF01              mov.l   sp, r1
  FFF69352  052B4FFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF69356  6101              cmp     #0, r1
  FFF69358  3B8B00            bne.w   loc_FFF693E3  ; XREF OUT: 0xFFF693E3:loc_FFF693E3
  FFF6935B  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF69361  5D4905            movu.w  0Ah[r4], r9
  FFF69364  755972            cmp     #72h, r9 ; 'r'
  FFF69367  2131              bne.b   loc_FFF69398  ; XREF OUT: 0xFFF69398:loc_FFF69398
  FFF69369  FBF284220000      mov.l   #byte_2284, r15  ; XREF OUT: 0x00002284:byte_2284
  FFF6936F  5DF503            movu.w  6[r15], r5
  FFF69372  6105              cmp     #0, r5
  FFF69374  2124              bne.b   loc_FFF69398  ; XREF OUT: 0xFFF69398:loc_FFF69398
  FFF69376  6637              mov.l   #3, r7
  FFF69378  754660            mov.l   #60h, r6 ; '`'
  FFF6937B  FB8260130000      mov.l   #byte_1360, r8  ; XREF OUT: 0x00001360:byte_1360
loc_FFF69381:
  ; XREF IN: 0xFFF69393(Code_Near_Jump)
  FFF69381  718130            add     #30h, r8, r1 ; '0'
  FFF69384  FF2286            add     r8, r6, r2
  FFF69387  4B61              add     r6, r1
  FFF69389  754330            mov.l   #30h, r3 ; '0'
  FFF6938C  7F8F              smovf
  FFF6938E  7166D0            add     #-30h, r6, r6
  FFF69391  6017              sub     #1, r7
  FFF69393  21EE              bne.b   loc_FFF69381  ; XREF OUT: 0xFFF69381:loc_FFF69381
  FFF69395  F8843C            mov.b   #3Ch, [r8] ; '<'
loc_FFF69398:
  ; XREF IN: 0xFFF69367(Code_Near_Jump), 0xFFF69374(Code_Near_Jump)
  FFF69398  755972            cmp     #72h, r9 ; 'r'
  FFF6939B  16                beq.s   loc_FFF693A1  ; XREF OUT: 0xFFF693A1:loc_FFF693A1
  FFF6939C  755973            cmp     #73h, r9 ; 's'
  FFF6939F  212F              bne.b   loc_FFF693CE  ; XREF OUT: 0xFFF693CE:loc_FFF693CE
loc_FFF693A1:
  ; XREF IN: 0xFFF6939B(Code_Near_Jump)
  FFF693A1  FB12B6220000      mov.l   #byte_22B6, r1  ; XREF OUT: 0x000022B6:byte_22B6
  FFF693A7  754315            mov.l   #15h, r3
  FFF693AA  6602              mov.l   #0, r2
  FFF693AC  7F88              sstr.b
  FFF693AE  FBF284220000      mov.l   #byte_2284, r15  ; XREF OUT: 0x00002284:byte_2284
  FFF693B4  5DF402            movu.w  4[r15], r4
  FFF693B7  FB2260130000      mov.l   #byte_1360, r2  ; XREF OUT: 0x00001360:byte_1360
  FFF693BD  6434              and     #3, r4
  FFF693BF  751430            mul     #30h, r4 ; '0'
  FFF693C2  4B42              add     r4, r2
  FFF693C4  B523              movu.b  14h[r2], r3
  FFF693C6  FB12B6220000      mov.l   #byte_22B6, r1  ; XREF OUT: 0x000022B6:byte_22B6
  FFF693CC  7F8F              smovf
loc_FFF693CE:
  ; XREF IN: 0xFFF6939F(Code_Near_Jump)
  FFF693CE  F8A400            mov.b   #0, [r10]
  FFF693D1  05541EFD          bsr.a   loc_FFF3B225  ; XREF OUT: 0xFFF3B225:loc_FFF3B225
  FFF693D5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF693DB  F054              bset    #4, [r5].b
loc_FFF693DD:
  ; XREF IN: 0xFFF6923E(Code_Near_Jump), 0xFFF69301(Code_Near_Jump)
  FFF693DD  05FE3BFF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF693E1  2E3E              bra.b   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
loc_FFF693E3:
  ; XREF IN: 0xFFF69238(Code_Near_Jump), 0xFFF69358(Code_Near_Jump)
  FFF693E3  7501FF            cmp     #-1, r1
  FFF693E6  2139              bne.b   loc_FFF6941F  ; XREF OUT: 0xFFF6941F:loc_FFF6941F
loc_FFF693E8:
  ; XREF IN: 0xFFF69307(Code_Near_Jump)
  FFF693E8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF693EE  B94D              movu.w  0Ah[r4], r5
  FFF693F0  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF693F6  F83600            mov.l   #0, [r3]
  FFF693F9  755572            cmp     #72h, r5 ; 'r'
  FFF693FC  210E              bne.b   loc_FFF6940A  ; XREF OUT: 0xFFF6940A:loc_FFF6940A
  FFF693FE  FB5260130000      mov.l   #byte_1360, r5  ; XREF OUT: 0x00001360:byte_1360
  FFF69404  F8543C            mov.b   #3Ch, [r5] ; '<'
  FFF69407  F83601            mov.l   #1, [r3]
loc_FFF6940A:
  ; XREF IN: 0xFFF693FC(Code_Near_Jump)
  FFF6940A  6605              mov.l   #0, r5
  FFF6940C  FBF284220000      mov.l   #byte_2284, r15  ; XREF OUT: 0x00002284:byte_2284
  FFF69412  E7F501            mov.l   r5, 4[r15]
  FFF69415  C3A5              mov.b   r5, [r10]
  FFF69417  05C43BFF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
loc_FFF6941B:
  ; XREF IN: 0xFFF6930A(Code_Near_Jump)
  FFF6941B  050A1EFD          bsr.a   loc_FFF3B225  ; XREF OUT: 0xFFF3B225:loc_FFF3B225
loc_FFF6941F:
  ; XREF IN: 0xFFF6920B(Code_Near_Jump), 0xFFF69214(Code_Near_Jump), 0xFFF6921D(Code_Near_Jump), 0xFFF6922D(Code_Near_Jump), 0xFFF6925B(Code_Near_Jump), 0xFFF6928E(Code_Near_Jump), 0xFFF692A2(Code_Near_Jump), 0xFFF692A7(Code_Near_Jump), ... (+5)
  FFF6941F  58A1              movu.b  [r10], r1
  FFF69421  3F6A06            rtsd    #18h, r6-r10
