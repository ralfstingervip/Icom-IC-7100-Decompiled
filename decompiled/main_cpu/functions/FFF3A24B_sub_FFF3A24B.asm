; ============================================================================
; Function: sub_FFF3A24B
; Address:  0xFFF3A24B - 0xFFF3A52A (size=735 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D49 (sub_FFF28C7C) [Code_Near_Call]
; Callees (22):
;   -> 0xFFF1ECF1 (sub_FFF1ECF1) [Code_Near_Call]
;   -> 0xFFF10EC9 (sub_FFF10EC9) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF3BEB5 (sub_FFF3BEB5) [Code_Near_Call]
;   -> 0xFFF3778B (sub_FFF37774) [Code_Near_Call]
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF3A224 (sub_FFF3A224) [Code_Near_Call]
;   -> 0xFFF3A52A (sub_FFF3A52A) [Code_Near_Call]
;   -> 0xFFF3A888 (sub_FFF3A888) [Code_Near_Call]
;   -> 0xFFF407CE (sub_FFF407CE) [Code_Near_Call]
;   -> 0xFFF18C80 (sub_FFF18C80) [Code_Near_Call]
;   -> 0xFFF18C93 (sub_FFF18C93) [Code_Near_Call]
;   -> 0xFFF407DA (sub_FFF407DA) [Code_Near_Call]
;   -> 0xFFF407D6 (sub_FFF407D6) [Code_Near_Call]
;   -> 0xFFF407D2 (sub_FFF407D2) [Code_Near_Call]
;   -> 0xFFF18C84 (sub_FFF18C84) [Code_Near_Call]
;   -> 0xFFF18CA3 (sub_FFF18CA3) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF3A1B3 (sub_FFF3A1B3) [Code_Near_Call]
;   -> 0xFFF3AA82 (sub_FFF3AA82) [Code_Near_Call]
;   -> 0xFFF3AAAF (sub_FFF3AAAF) [Code_Near_Call]
;   -> 0xFFF3DBD5 (sub_FFF3DBD5) [Code_Near_Call]
; ============================================================================

sub_FFF3A24B:
  ; XREF IN: 0xFFF28D49(Code_Near_Call)
  FFF3A24B  6E6B              pushm   r6-r11
  FFF3A24D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A253  F54732            btst    #7, 32h[r4].b
  FFF3A256  3AD102            beq.w   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
  FFF3A259  05984AFE          bsr.a   sub_FFF1ECF1  ; XREF OUT: 0xFFF1ECF1:sub_FFF1ECF1
  FFF3A25D  6101              cmp     #0, r1
  FFF3A25F  3BC802            bne.w   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
  FFF3A262  05676CFD          bsr.a   sub_FFF10EC9  ; XREF OUT: 0xFFF10EC9:sub_FFF10EC9
  FFF3A266  6101              cmp     #0, r1
  FFF3A268  3BBF02            bne.w   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
  FFF3A26B  056BCBFF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF3A26F  6101              cmp     #0, r1
  FFF3A271  3BB602            bne.w   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
  FFF3A274  05411C00          bsr.a   sub_FFF3BEB5  ; XREF OUT: 0xFFF3BEB5:sub_FFF3BEB5
  FFF3A278  6101              cmp     #0, r1
  FFF3A27A  3BAD02            bne.w   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
  FFF3A27D  050ED5FF          bsr.a   loc_FFF3778B  ; XREF OUT: 0xFFF3778B:loc_FFF3778B
  FFF3A281  6101              cmp     #0, r1
  FFF3A283  3BA402            bne.w   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
  FFF3A286  6611              mov.l   #1, r1
  FFF3A288  05A29500          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF3A28C  6101              cmp     #0, r1
  FFF3A28E  3B9902            bne.w   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
  FFF3A291  FBA288080000      mov.l   #byte_888, r10  ; XREF OUT: 0x00000888:byte_888
  FFF3A297  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3A29D  F9A40E00          mov.b   #0, 0Eh[r10]
  FFF3A2A1  F456              btst    #6, [r5].b
  FFF3A2A3  201A              beq.b   loc_FFF3A2BD  ; XREF OUT: 0xFFF3A2BD:loc_FFF3A2BD
  FFF3A2A5  FB22C0D50000      mov.l   #byte_D5C0, r2  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF3A2AB  5825              movu.b  [r2], r5
  FFF3A2AD  6105              cmp     #0, r5
  FFF3A2AF  210E              bne.b   loc_FFF3A2BD  ; XREF OUT: 0xFFF3A2BD:loc_FFF3A2BD
  FFF3A2B1  FBB21DD90000      mov.l   #byte_D91D, r11  ; XREF OUT: 0x0000D91D:byte_D91D
  FFF3A2B7  F8B401            mov.b   #1, [r11]
  FFF3A2BA  38BE01            bra.w   loc_FFF3A478  ; XREF OUT: 0xFFF3A478:loc_FFF3A478
loc_FFF3A2BD:
  ; XREF IN: 0xFFF3A2A3(Code_Near_Jump), 0xFFF3A2AF(Code_Near_Jump)
  FFF3A2BD  FBB21DD90000      mov.l   #byte_D91D, r11  ; XREF OUT: 0x0000D91D:byte_D91D
  FFF3A2C3  58B5              movu.b  [r11], r5
  FFF3A2C5  6105              cmp     #0, r5
  FFF3A2C7  3BD001            bne.w   loc_FFF3A497  ; XREF OUT: 0xFFF3A497:loc_FFF3A497
  FFF3A2CA  FB22C0D50000      mov.l   #byte_D5C0, r2  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF3A2D0  5825              movu.b  [r2], r5
  FFF3A2D2  6609              mov.l   #0, r9
  FFF3A2D4  C7A90F            mov.b   r9, 0Fh[r10]
  FFF3A2D7  6105              cmp     #0, r5
  FFF3A2D9  200D              beq.b   loc_FFF3A2E6  ; XREF OUT: 0xFFF3A2E6:loc_FFF3A2E6
  FFF3A2DB  3949FF            bsr.w   sub_FFF3A224  ; XREF OUT: 0xFFF3A224:sub_FFF3A224
  FFF3A2DE  6101              cmp     #0, r1
  FFF3A2E0  3A7901            beq.w   loc_FFF3A459  ; XREF OUT: 0xFFF3A459:loc_FFF3A459
  FFF3A2E3  394702            bsr.w   sub_FFF3A52A  ; XREF OUT: 0xFFF3A52A:sub_FFF3A52A
loc_FFF3A2E6:
  ; XREF IN: 0xFFF3A2D9(Code_Near_Jump)
  FFF3A2E6  FBF21ED90000      mov.l   #byte_D91E, r15  ; XREF OUT: 0x0000D91E:byte_D91E
  FFF3A2EC  58F5              movu.b  [r15], r5
  FFF3A2EE  6105              cmp     #0, r5
  FFF3A2F0  3BBD00            bne.w   loc_FFF3A3AD  ; XREF OUT: 0xFFF3A3AD:loc_FFF3A3AD
  FFF3A2F3  FB2224DA0000      mov.l   #byte_DA24, r2  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF3A2F9  B02B              movu.b  1[r2], r3
  FFF3A2FB  45A30A            cmp     0Ah[r10], r3
  FFF3A2FE  2805              bge.b   loc_FFF3A303  ; XREF OUT: 0xFFF3A303:loc_FFF3A303
  FFF3A300  385901            bra.w   loc_FFF3A459  ; XREF OUT: 0xFFF3A459:loc_FFF3A459
loc_FFF3A303:
  ; XREF IN: 0xFFF3A2FE(Code_Near_Jump)
  FFF3A303  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A309  594532            movu.b  32h[r4], r5
  FFF3A30C  6D95              shll    #19h, r5
  FFF3A30E  69C5              shlr    #1Ch, r5
  FFF3A310  5B54              movu.b  r5, r4
  FFF3A312  6144              cmp     #4, r4
  FFF3A314  3A7E00            beq.w   loc_FFF3A392  ; XREF OUT: 0xFFF3A392:loc_FFF3A392
  FFF3A317  6154              cmp     #5, r4
  FFF3A319  2079              beq.b   loc_FFF3A392  ; XREF OUT: 0xFFF3A392:loc_FFF3A392
  FFF3A31B  396D05            bsr.w   sub_FFF3A888  ; XREF OUT: 0xFFF3A888:sub_FFF3A888
  FFF3A31E  6101              cmp     #0, r1
  FFF3A320  2062              beq.b   loc_FFF3A382  ; XREF OUT: 0xFFF3A382:loc_FFF3A382
  FFF3A322  05AC6400          bsr.a   sub_FFF407CE  ; XREF OUT: 0xFFF407CE:sub_FFF407CE
  FFF3A326  EF16              mov.l   r1, r6
  FFF3A328  0558E9FD          bsr.a   sub_FFF18C80  ; XREF OUT: 0xFFF18C80:sub_FFF18C80
  FFF3A32C  EF18              mov.l   r1, r8
  FFF3A32E  0565E9FD          bsr.a   sub_FFF18C93  ; XREF OUT: 0xFFF18C93:sub_FFF18C93
  FFF3A332  FB3234BF0000      mov.l   #byte_BF34, r3  ; XREF OUT: 0x0000BF34:byte_BF34
  FFF3A338  5835              movu.b  [r3], r5
  FFF3A33A  EF17              mov.l   r1, r7
  FFF3A33C  6105              cmp     #0, r5
  FFF3A33E  212F              bne.b   loc_FFF3A36D  ; XREF OUT: 0xFFF3A36D:loc_FFF3A36D
  FFF3A340  6106              cmp     #0, r6
  FFF3A342  18                bne.s   loc_FFF3A34A  ; XREF OUT: 0xFFF3A34A:loc_FFF3A34A
  FFF3A343  6108              cmp     #0, r8
  FFF3A345  1D                bne.s   loc_FFF3A34A  ; XREF OUT: 0xFFF3A34A:loc_FFF3A34A
  FFF3A346  6107              cmp     #0, r7
  FFF3A348  2025              beq.b   loc_FFF3A36D  ; XREF OUT: 0xFFF3A36D:loc_FFF3A36D
loc_FFF3A34A:
  ; XREF IN: 0xFFF3A342(Code_Near_Jump), 0xFFF3A345(Code_Near_Jump)
  FFF3A34A  FBF21ED90000      mov.l   #byte_D91E, r15  ; XREF OUT: 0x0000D91E:byte_D91E
  FFF3A350  FB525DDA0000      mov.l   #byte_DA5D, r5  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF3A356  F8F401            mov.b   #1, [r15]
  FFF3A359  F85400            mov.b   #0, [r5]
  FFF3A35C  6116              cmp     #1, r6
  FFF3A35E  1D                bne.s   loc_FFF3A363  ; XREF OUT: 0xFFF3A363:loc_FFF3A363
  FFF3A35F  057B6400          bsr.a   sub_FFF407DA  ; XREF OUT: 0xFFF407DA:sub_FFF407DA
loc_FFF3A363:
  ; XREF IN: 0xFFF3A35E(Code_Near_Jump)
  FFF3A363  C7A60B            mov.b   r6, 0Bh[r10]
  FFF3A366  C7A80C            mov.b   r8, 0Ch[r10]
  FFF3A369  C7A70D            mov.b   r7, 0Dh[r10]
  FFF3A36C  0B                bra.s   loc_FFF3A36F  ; XREF OUT: 0xFFF3A36F:loc_FFF3A36F
loc_FFF3A36D:
  ; XREF IN: 0xFFF3A33E(Code_Near_Jump), 0xFFF3A348(Code_Near_Jump)
  FFF3A36D  6619              mov.l   #1, r9
loc_FFF3A36F:
  ; XREF IN: 0xFFF3A36C(Code_Near_Jump)
  FFF3A36F  FB521FD90000      mov.l   #byte_D91F, r5  ; XREF OUT: 0x0000D91F:byte_D91F
  FFF3A375  F05F              bclr    #7, [r5].b
  FFF3A377  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3A37D  F056              bset    #6, [r5].b
  FFF3A37F  38DA00            bra.w   loc_FFF3A459  ; XREF OUT: 0xFFF3A459:loc_FFF3A459
loc_FFF3A382:
  ; XREF IN: 0xFFF3A320(Code_Near_Jump)
  FFF3A382  FB2224DA0000      mov.l   #byte_DA24, r2  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF3A388  B02C              movu.b  1[r2], r4
  FFF3A38A  45A409            cmp     9[r10], r4
  FFF3A38D  281B              bge.b   loc_FFF3A3A8  ; XREF OUT: 0xFFF3A3A8:loc_FFF3A3A8
  FFF3A38F  38CA00            bra.w   loc_FFF3A459  ; XREF OUT: 0xFFF3A459:loc_FFF3A459
loc_FFF3A392:
  ; XREF IN: 0xFFF3A314(Code_Near_Jump), 0xFFF3A319(Code_Near_Jump)
  FFF3A392  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF3A398  5845              movu.b  [r4], r5
  FFF3A39A  6105              cmp     #0, r5
  FFF3A39C  200C              beq.b   loc_FFF3A3A8  ; XREF OUT: 0xFFF3A3A8:loc_FFF3A3A8
  FFF3A39E  B02D              movu.b  1[r2], r5
  FFF3A3A0  45A509            cmp     9[r10], r5
  FFF3A3A3  2805              bge.b   loc_FFF3A3A8  ; XREF OUT: 0xFFF3A3A8:loc_FFF3A3A8
  FFF3A3A5  38B400            bra.w   loc_FFF3A459  ; XREF OUT: 0xFFF3A459:loc_FFF3A459
loc_FFF3A3A8:
  ; XREF IN: 0xFFF3A38D(Code_Near_Jump), 0xFFF3A39C(Code_Near_Jump), 0xFFF3A3A3(Code_Near_Jump)
  FFF3A3A8  6625              mov.l   #2, r5
  FFF3A3AA  38DD00            bra.w   loc_FFF3A487  ; XREF OUT: 0xFFF3A487:loc_FFF3A487
loc_FFF3A3AD:
  ; XREF IN: 0xFFF3A2F0(Code_Near_Jump)
  FFF3A3AD  39DB04            bsr.w   sub_FFF3A888  ; XREF OUT: 0xFFF3A888:sub_FFF3A888
  FFF3A3B0  051E6400          bsr.a   sub_FFF407CE  ; XREF OUT: 0xFFF407CE:sub_FFF407CE
  FFF3A3B4  EF16              mov.l   r1, r6
  FFF3A3B6  05CAE8FD          bsr.a   sub_FFF18C80  ; XREF OUT: 0xFFF18C80:sub_FFF18C80
  FFF3A3BA  EF17              mov.l   r1, r7
  FFF3A3BC  05D7E8FD          bsr.a   sub_FFF18C93  ; XREF OUT: 0xFFF18C93:sub_FFF18C93
  FFF3A3C0  59A50B            movu.b  0Bh[r10], r5
  FFF3A3C3  EF18              mov.l   r1, r8
  FFF3A3C5  6115              cmp     #1, r5
  FFF3A3C7  2110              bne.b   loc_FFF3A3D7  ; XREF OUT: 0xFFF3A3D7:loc_FFF3A3D7
  FFF3A3C9  6116              cmp     #1, r6
  FFF3A3CB  212B              bne.b   loc_FFF3A3F6  ; XREF OUT: 0xFFF3A3F6:loc_FFF3A3F6
  FFF3A3CD  05096400          bsr.a   sub_FFF407D6  ; XREF OUT: 0xFFF407D6:sub_FFF407D6
  FFF3A3D1  6181              cmp     #8, r1
  FFF3A3D3  2819              bge.b   loc_FFF3A3EC  ; XREF OUT: 0xFFF3A3EC:loc_FFF3A3EC
  FFF3A3D5  2E25              bra.b   loc_FFF3A3FA  ; XREF OUT: 0xFFF3A3FA:loc_FFF3A3FA
loc_FFF3A3D7:
  ; XREF IN: 0xFFF3A3C7(Code_Near_Jump)
  FFF3A3D7  6125              cmp     #2, r5
  FFF3A3D9  2121              bne.b   loc_FFF3A3FA  ; XREF OUT: 0xFFF3A3FA:loc_FFF3A3FA
  FFF3A3DB  6126              cmp     #2, r6
  FFF3A3DD  2119              bne.b   loc_FFF3A3F6  ; XREF OUT: 0xFFF3A3F6:loc_FFF3A3F6
  FFF3A3DF  FB425DDA0000      mov.l   #byte_DA5D, r4  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF3A3E5  5845              movu.b  [r4], r5
  FFF3A3E7  755522            cmp     #22h, r5 ; '"'
  FFF3A3EA  2310              bltu.b  loc_FFF3A3FA  ; XREF OUT: 0xFFF3A3FA:loc_FFF3A3FA
loc_FFF3A3EC:
  ; XREF IN: 0xFFF3A3D3(Code_Near_Jump)
  FFF3A3EC  05E66300          bsr.a   sub_FFF407D2  ; XREF OUT: 0xFFF407D2:sub_FFF407D2
  FFF3A3F0  6101              cmp     #0, r1
  FFF3A3F2  1C                bne.s   loc_FFF3A3F6  ; XREF OUT: 0xFFF3A3F6:loc_FFF3A3F6
  FFF3A3F3  6629              mov.l   #2, r9
  FFF3A3F5  0D                bra.s   loc_FFF3A3FA  ; XREF OUT: 0xFFF3A3FA:loc_FFF3A3FA
loc_FFF3A3F6:
  ; XREF IN: 0xFFF3A3CB(Code_Near_Jump), 0xFFF3A3DD(Code_Near_Jump), 0xFFF3A3F2(Code_Near_Jump)
  FFF3A3F6  F9A40B00          mov.b   #0, 0Bh[r10]
loc_FFF3A3FA:
  ; XREF IN: 0xFFF3A3D5(Code_Near_Jump), 0xFFF3A3D9(Code_Near_Jump), 0xFFF3A3EA(Code_Near_Jump), 0xFFF3A3F5(Code_Near_Jump)
  FFF3A3FA  59A50C            movu.b  0Ch[r10], r5
  FFF3A3FD  6105              cmp     #0, r5
  FFF3A3FF  2021              beq.b   loc_FFF3A420  ; XREF OUT: 0xFFF3A420:loc_FFF3A420
  FFF3A401  6107              cmp     #0, r7
  FFF3A403  2019              beq.b   loc_FFF3A41C  ; XREF OUT: 0xFFF3A41C:loc_FFF3A41C
  FFF3A405  FB425DDA0000      mov.l   #byte_DA5D, r4  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF3A40B  5845              movu.b  [r4], r5
  FFF3A40D  755564            cmp     #64h, r5 ; 'd'
  FFF3A410  2310              bltu.b  loc_FFF3A420  ; XREF OUT: 0xFFF3A420:loc_FFF3A420
  FFF3A412  0572E8FD          bsr.a   sub_FFF18C84  ; XREF OUT: 0xFFF18C84:sub_FFF18C84
  FFF3A416  6101              cmp     #0, r1
  FFF3A418  1C                bne.s   loc_FFF3A41C  ; XREF OUT: 0xFFF3A41C:loc_FFF3A41C
  FFF3A419  6629              mov.l   #2, r9
  FFF3A41B  0D                bra.s   loc_FFF3A420  ; XREF OUT: 0xFFF3A420:loc_FFF3A420
loc_FFF3A41C:
  ; XREF IN: 0xFFF3A403(Code_Near_Jump), 0xFFF3A418(Code_Near_Jump)
  FFF3A41C  F9A40C00          mov.b   #0, 0Ch[r10]
loc_FFF3A420:
  ; XREF IN: 0xFFF3A3FF(Code_Near_Jump), 0xFFF3A410(Code_Near_Jump), 0xFFF3A41B(Code_Near_Jump)
  FFF3A420  59A50D            movu.b  0Dh[r10], r5
  FFF3A423  6105              cmp     #0, r5
  FFF3A425  2021              beq.b   loc_FFF3A446  ; XREF OUT: 0xFFF3A446:loc_FFF3A446
  FFF3A427  6108              cmp     #0, r8
  FFF3A429  2019              beq.b   loc_FFF3A442  ; XREF OUT: 0xFFF3A442:loc_FFF3A442
  FFF3A42B  FB425DDA0000      mov.l   #byte_DA5D, r4  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF3A431  5845              movu.b  [r4], r5
  FFF3A433  755564            cmp     #64h, r5 ; 'd'
  FFF3A436  2310              bltu.b  loc_FFF3A446  ; XREF OUT: 0xFFF3A446:loc_FFF3A446
  FFF3A438  056BE8FD          bsr.a   sub_FFF18CA3  ; XREF OUT: 0xFFF18CA3:sub_FFF18CA3
  FFF3A43C  6101              cmp     #0, r1
  FFF3A43E  1C                bne.s   loc_FFF3A442  ; XREF OUT: 0xFFF3A442:loc_FFF3A442
  FFF3A43F  6629              mov.l   #2, r9
  FFF3A441  0D                bra.s   loc_FFF3A446  ; XREF OUT: 0xFFF3A446:loc_FFF3A446
loc_FFF3A442:
  ; XREF IN: 0xFFF3A429(Code_Near_Jump), 0xFFF3A43E(Code_Near_Jump)
  FFF3A442  F9A40D00          mov.b   #0, 0Dh[r10]
loc_FFF3A446:
  ; XREF IN: 0xFFF3A425(Code_Near_Jump), 0xFFF3A436(Code_Near_Jump), 0xFFF3A441(Code_Near_Jump)
  FFF3A446  59A50B            movu.b  0Bh[r10], r5
  FFF3A449  6105              cmp     #0, r5
  FFF3A44B  210E              bne.b   loc_FFF3A459  ; XREF OUT: 0xFFF3A459:loc_FFF3A459
  FFF3A44D  59A50C            movu.b  0Ch[r10], r5
  FFF3A450  6105              cmp     #0, r5
  FFF3A452  1F                bne.s   loc_FFF3A459  ; XREF OUT: 0xFFF3A459:loc_FFF3A459
  FFF3A453  59A50D            movu.b  0Dh[r10], r5
  FFF3A456  6105              cmp     #0, r5
  FFF3A458  17                beq.s   loc_FFF3A45F  ; XREF OUT: 0xFFF3A45F:loc_FFF3A45F
loc_FFF3A459:
  ; XREF IN: 0xFFF3A2E0(Code_Near_Jump), 0xFFF3A300(Code_Near_Jump), 0xFFF3A37F(Code_Near_Jump), 0xFFF3A38F(Code_Near_Jump), 0xFFF3A3A5(Code_Near_Jump), 0xFFF3A44B(Code_Near_Jump), 0xFFF3A452(Code_Near_Jump)
  FFF3A459  EF95              mov.l   r9, r5
  FFF3A45B  6119              cmp     #1, r9
  FFF3A45D  212A              bne.b   loc_FFF3A487  ; XREF OUT: 0xFFF3A487:loc_FFF3A487
loc_FFF3A45F:
  ; XREF IN: 0xFFF3A458(Code_Near_Jump)
  FFF3A45F  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3A465  5A454001          movu.b  140h[r4], r5
  FFF3A469  6105              cmp     #0, r5
  FFF3A46B  1F                bne.s   loc_FFF3A472  ; XREF OUT: 0xFFF3A472:loc_FFF3A472
  FFF3A46C  391FFD            bsr.w   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF3A46F  3F6B06            rtsd    #18h, r6-r11
loc_FFF3A472:
  ; XREF IN: 0xFFF3A46B(Code_Near_Jump)
  FFF3A472  F8B401            mov.b   #1, [r11]
  FFF3A475  393EFD            bsr.w   sub_FFF3A1B3  ; XREF OUT: 0xFFF3A1B3:sub_FFF3A1B3
loc_FFF3A478:
  ; XREF IN: 0xFFF3A2BA(Code_Near_Jump)
  FFF3A478  FB526FDA0000      mov.l   #byte_DA6F, r5  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF3A47E  3C5100            mov.b   #0, 1[r5]
  FFF3A481  F85400            mov.b   #0, [r5]
  FFF3A484  3F6B06            rtsd    #18h, r6-r11
loc_FFF3A487:
  ; XREF IN: 0xFFF3A3AA(Code_Near_Jump), 0xFFF3A45D(Code_Near_Jump)
  FFF3A487  6125              cmp     #2, r5
  FFF3A489  3B9E00            bne.w   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
  FFF3A48C  3998FD            bsr.w   sub_FFF3A224  ; XREF OUT: 0xFFF3A224:sub_FFF3A224
  FFF3A48F  6101              cmp     #0, r1
  FFF3A491  3B9300            bne.w   loc_FFF3A524  ; XREF OUT: 0xFFF3A524:loc_FFF3A524
  FFF3A494  389300            bra.w   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
loc_FFF3A497:
  ; XREF IN: 0xFFF3A2C7(Code_Near_Jump)
  FFF3A497  398DFD            bsr.w   sub_FFF3A224  ; XREF OUT: 0xFFF3A224:sub_FFF3A224
  FFF3A49A  6101              cmp     #0, r1
  FFF3A49C  3A8B00            beq.w   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
  FFF3A49F  39E903            bsr.w   sub_FFF3A888  ; XREF OUT: 0xFFF3A888:sub_FFF3A888
  FFF3A4A2  FB22C0D50000      mov.l   #byte_D5C0, r2  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF3A4A8  5825              movu.b  [r2], r5
  FFF3A4AA  6606              mov.l   #0, r6
  FFF3A4AC  6105              cmp     #0, r5
  FFF3A4AE  13                beq.s   loc_FFF3A4B1  ; XREF OUT: 0xFFF3A4B1:loc_FFF3A4B1
  FFF3A4AF  6616              mov.l   #1, r6
loc_FFF3A4B1:
  ; XREF IN: 0xFFF3A4AE(Code_Near_Jump)
  FFF3A4B1  39D105            bsr.w   sub_FFF3AA82  ; XREF OUT: 0xFFF3AA82:sub_FFF3AA82
  FFF3A4B4  6101              cmp     #0, r1
  FFF3A4B6  2156              bne.b   loc_FFF3A50C  ; XREF OUT: 0xFFF3A50C:loc_FFF3A50C
  FFF3A4B8  59A508            movu.b  8[r10], r5
  FFF3A4BB  6105              cmp     #0, r5
  FFF3A4BD  200E              beq.b   loc_FFF3A4CB  ; XREF OUT: 0xFFF3A4CB:loc_FFF3A4CB
  FFF3A4BF  FB3234BF0000      mov.l   #byte_BF34, r3  ; XREF OUT: 0x0000BF34:byte_BF34
  FFF3A4C5  5834              movu.b  [r3], r4
  FFF3A4C7  6104              cmp     #0, r4
  FFF3A4C9  2133              bne.b   loc_FFF3A4FC  ; XREF OUT: 0xFFF3A4FC:loc_FFF3A4FC
loc_FFF3A4CB:
  ; XREF IN: 0xFFF3A4BD(Code_Near_Jump)
  FFF3A4CB  6105              cmp     #0, r5
  FFF3A4CD  2039              beq.b   loc_FFF3A506  ; XREF OUT: 0xFFF3A506:loc_FFF3A506
  FFF3A4CF  05FF6200          bsr.a   sub_FFF407CE  ; XREF OUT: 0xFFF407CE:sub_FFF407CE
  FFF3A4D3  6101              cmp     #0, r1
  FFF3A4D5  11                beq.s   loc_FFF3A4DE  ; XREF OUT: 0xFFF3A4DE:loc_FFF3A4DE
  FFF3A4D6  05FC6200          bsr.a   sub_FFF407D2  ; XREF OUT: 0xFFF407D2:sub_FFF407D2
  FFF3A4DA  6101              cmp     #0, r1
  FFF3A4DC  202A              beq.b   loc_FFF3A506  ; XREF OUT: 0xFFF3A506:loc_FFF3A506
loc_FFF3A4DE:
  ; XREF IN: 0xFFF3A4D5(Code_Near_Jump)
  FFF3A4DE  05A2E7FD          bsr.a   sub_FFF18C80  ; XREF OUT: 0xFFF18C80:sub_FFF18C80
  FFF3A4E2  6101              cmp     #0, r1
  FFF3A4E4  11                beq.s   loc_FFF3A4ED  ; XREF OUT: 0xFFF3A4ED:loc_FFF3A4ED
  FFF3A4E5  059FE7FD          bsr.a   sub_FFF18C84  ; XREF OUT: 0xFFF18C84:sub_FFF18C84
  FFF3A4E9  6101              cmp     #0, r1
  FFF3A4EB  201B              beq.b   loc_FFF3A506  ; XREF OUT: 0xFFF3A506:loc_FFF3A506
loc_FFF3A4ED:
  ; XREF IN: 0xFFF3A4E4(Code_Near_Jump)
  FFF3A4ED  05A6E7FD          bsr.a   sub_FFF18C93  ; XREF OUT: 0xFFF18C93:sub_FFF18C93
  FFF3A4F1  6101              cmp     #0, r1
  FFF3A4F3  11                beq.s   loc_FFF3A4FC  ; XREF OUT: 0xFFF3A4FC:loc_FFF3A4FC
  FFF3A4F4  05AFE7FD          bsr.a   sub_FFF18CA3  ; XREF OUT: 0xFFF18CA3:sub_FFF18CA3
  FFF3A4F8  6101              cmp     #0, r1
  FFF3A4FA  200C              beq.b   loc_FFF3A506  ; XREF OUT: 0xFFF3A506:loc_FFF3A506
loc_FFF3A4FC:
  ; XREF IN: 0xFFF3A4C9(Code_Near_Jump), 0xFFF3A4F3(Code_Near_Jump)
  FFF3A4FC  FB526FDA0000      mov.l   #byte_DA6F, r5  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF3A502  F85400            mov.b   #0, [r5]
  FFF3A505  09                bra.s   loc_FFF3A50E  ; XREF OUT: 0xFFF3A50E:loc_FFF3A50E
loc_FFF3A506:
  ; XREF IN: 0xFFF3A4CD(Code_Near_Jump), 0xFFF3A4DC(Code_Near_Jump), 0xFFF3A4EB(Code_Near_Jump), 0xFFF3A4FA(Code_Near_Jump)
  FFF3A506  39A905            bsr.w   sub_FFF3AAAF  ; XREF OUT: 0xFFF3AAAF:sub_FFF3AAAF
  FFF3A509  6101              cmp     #0, r1
  FFF3A50B  13                beq.s   loc_FFF3A50E  ; XREF OUT: 0xFFF3A50E:loc_FFF3A50E
loc_FFF3A50C:
  ; XREF IN: 0xFFF3A4B6(Code_Near_Jump)
  FFF3A50C  6616              mov.l   #1, r6
loc_FFF3A50E:
  ; XREF IN: 0xFFF3A505(Code_Near_Jump), 0xFFF3A50B(Code_Near_Jump)
  FFF3A50E  6106              cmp     #0, r6
  FFF3A510  2017              beq.b   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
  FFF3A512  FB22C0D50000      mov.l   #byte_D5C0, r2  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF3A518  5825              movu.b  [r2], r5
  FFF3A51A  6105              cmp     #0, r5
  FFF3A51C  18                bne.s   loc_FFF3A524  ; XREF OUT: 0xFFF3A524:loc_FFF3A524
  FFF3A51D  05B83600          bsr.a   sub_FFF3DBD5  ; XREF OUT: 0xFFF3DBD5:sub_FFF3DBD5
  FFF3A521  6101              cmp     #0, r1
  FFF3A523  1C                bne.s   loc_FFF3A527  ; XREF OUT: 0xFFF3A527:loc_FFF3A527
loc_FFF3A524:
  ; XREF IN: 0xFFF3A491(Code_Near_Jump), 0xFFF3A51C(Code_Near_Jump)
  FFF3A524  390600            bsr.w   sub_FFF3A52A  ; XREF OUT: 0xFFF3A52A:sub_FFF3A52A
loc_FFF3A527:
  ; XREF IN: 0xFFF3A256(Code_Near_Jump), 0xFFF3A25F(Code_Near_Jump), 0xFFF3A268(Code_Near_Jump), 0xFFF3A271(Code_Near_Jump), 0xFFF3A27A(Code_Near_Jump), 0xFFF3A283(Code_Near_Jump), 0xFFF3A28E(Code_Near_Jump), 0xFFF3A489(Code_Near_Jump), ... (+4)
  FFF3A527  3F6B06            rtsd    #18h, r6-r11
