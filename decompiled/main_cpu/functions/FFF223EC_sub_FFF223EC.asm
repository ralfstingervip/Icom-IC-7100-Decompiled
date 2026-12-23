; ============================================================================
; Function: sub_FFF223EC
; Address:  0xFFF223EC - 0xFFF22606 (size=538 bytes, chunks=1)
; Callees (16):
;   -> 0xFFF1F761 (sub_FFF1F761) [Code_Near_Call]
;   -> 0xFFF57C7C (sub_FFF57C7C) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF4CB5E (sub_FFF4CB5E) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF436F6 (sub_FFF436F6) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Call]
;   -> 0xFFF2AD40 (sub_FFF2AD40) [Code_Near_Call]
;   -> 0xFFF0FABC (sub_FFF0FABC) [Code_Near_Call]
;   -> 0xFFF0FA8C (sub_FFF0FA8C) [Code_Near_Call]
;   -> 0xFFF2AD77 (sub_FFF2AD77) [Code_Near_Call]
;   -> 0xFFF2AF57 (sub_FFF2AF57) [Code_Near_Call]
;   -> 0xFFF2ACDD (sub_FFF2ACDD) [Code_Near_Call]
; ============================================================================

sub_FFF223EC:
  ; XREF IN: 0xFFF7F21C(Data_Offset), 0xFFF7F8C4(Data_Offset)
  FFF223EC  6611              mov.l   #1, r1
  FFF223EE  0B                bra.s   loc_FFF223F1  ; XREF OUT: 0xFFF223F1:loc_FFF223F1
loc_FFF223EF:
  ; XREF IN: 0xFFF7F224(Data_Offset), 0xFFF7F8CC(Data_Offset)
  FFF223EF  6601              mov.l   #0, r1
loc_FFF223F1:
  ; XREF IN: 0xFFF223EE(Code_Near_Jump)
  FFF223F1  6E67              pushm   r6-r7
  FFF223F3  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF223F9  F456              btst    #6, [r5].b
  FFF223FB  FCF452            bmgeu   #5, [r5].b
  FFF223FE  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF22404  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2240A  3C5300            mov.b   #0, 3[r5]
  FFF2240D  5A45B105          movu.b  5B1h[r4], r5
  FFF22411  5B17              movu.b  r1, r7
  FFF22413  6626              mov.l   #2, r6
  FFF22415  6105              cmp     #0, r5
  FFF22417  205C              beq.b   loc_FFF22473  ; XREF OUT: 0xFFF22473:loc_FFF22473
  FFF22419  FB22CFC20000      mov.l   #byte_C2CF, r2  ; XREF OUT: 0x0000C2CF:byte_C2CF
  FFF2241F  5824              movu.b  [r2], r4
  FFF22421  754564            mov.l   #64h, r5 ; 'd'
  FFF22424  6104              cmp     #0, r4
  FFF22426  14                beq.s   loc_FFF2242A  ; XREF OUT: 0xFFF2242A:loc_FFF2242A
  FFF22427  754532            mov.l   #32h, r5 ; '2'
loc_FFF2242A:
  ; XREF IN: 0xFFF22426(Code_Near_Jump)
  FFF2242A  FB3209AB0000      mov.l   #byte_AB09, r3  ; XREF OUT: 0x0000AB09:byte_AB09
  FFF22430  C335              mov.b   r5, [r3]
  FFF22432  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF22438  B93D              movu.w  0Ah[r3], r5
  FFF2243A  755524            cmp     #24h, r5 ; '$'
  FFF2243D  19                bne.s   loc_FFF22446  ; XREF OUT: 0xFFF22446:loc_FFF22446
  FFF2243E  EF71              mov.l   r7, r1
  FFF22440  3921D3            bsr.w   sub_FFF1F761  ; XREF OUT: 0xFFF1F761:sub_FFF1F761
  FFF22443  38B101            bra.w   loc_FFF225F4  ; XREF OUT: 0xFFF225F4:loc_FFF225F4
loc_FFF22446:
  ; XREF IN: 0xFFF2243D(Code_Near_Jump)
  FFF22446  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2244C  F457              btst    #7, [r5].b
  FFF2244E  3BA801            bne.w   loc_FFF225F6  ; XREF OUT: 0xFFF225F6:loc_FFF225F6
  FFF22451  F456              btst    #6, [r5].b
  FFF22453  3BA301            bne.w   loc_FFF225F6  ; XREF OUT: 0xFFF225F6:loc_FFF225F6
  FFF22456  6631              mov.l   #3, r1
  FFF22458  05245803          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF2245C  6101              cmp     #0, r1
  FFF2245E  3B9801            bne.w   loc_FFF225F6  ; XREF OUT: 0xFFF225F6:loc_FFF225F6
  FFF22461  05CA8303          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF22465  6101              cmp     #0, r1
  FFF22467  3B8F01            bne.w   loc_FFF225F6  ; XREF OUT: 0xFFF225F6:loc_FFF225F6
  FFF2246A  EF71              mov.l   r7, r1
  FFF2246C  05F2A602          bsr.a   sub_FFF4CB5E  ; XREF OUT: 0xFFF4CB5E:sub_FFF4CB5E
  FFF22470  388401            bra.w   loc_FFF225F4  ; XREF OUT: 0xFFF225F4:loc_FFF225F4
loc_FFF22473:
  ; XREF IN: 0xFFF22417(Code_Near_Jump)
  FFF22473  05371102          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF22477  6101              cmp     #0, r1
  FFF22479  202C              beq.b   loc_FFF224A5  ; XREF OUT: 0xFFF224A5:loc_FFF224A5
  FFF2247B  FB22CFC20000      mov.l   #byte_C2CF, r2  ; XREF OUT: 0x0000C2CF:byte_C2CF
  FFF22481  5824              movu.b  [r2], r4
  FFF22483  754564            mov.l   #64h, r5 ; 'd'
  FFF22486  6104              cmp     #0, r4
  FFF22488  14                beq.s   loc_FFF2248C  ; XREF OUT: 0xFFF2248C:loc_FFF2248C
  FFF22489  754532            mov.l   #32h, r5 ; '2'
loc_FFF2248C:
  ; XREF IN: 0xFFF22488(Code_Near_Jump)
  FFF2248C  FB3209AB0000      mov.l   #byte_AB09, r3  ; XREF OUT: 0x0000AB09:byte_AB09
  FFF22492  C335              mov.b   r5, [r3]
  FFF22494  05A0C401          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF22498  057AC501          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF2249C  EF71              mov.l   r7, r1
  FFF2249E  05581202          bsr.a   sub_FFF436F6  ; XREF OUT: 0xFFF436F6:sub_FFF436F6
  FFF224A2  385201            bra.w   loc_FFF225F4  ; XREF OUT: 0xFFF225F4:loc_FFF225F4
loc_FFF224A5:
  ; XREF IN: 0xFFF22479(Code_Near_Jump)
  FFF224A5  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF224AB  F5574A            btst    #7, 4Ah[r5].b
  FFF224AE  3A9700            beq.w   loc_FFF22545  ; XREF OUT: 0xFFF22545:loc_FFF22545
  FFF224B1  FB22CFC20000      mov.l   #byte_C2CF, r2  ; XREF OUT: 0x0000C2CF:byte_C2CF
  FFF224B7  5824              movu.b  [r2], r4
  FFF224B9  754564            mov.l   #64h, r5 ; 'd'
  FFF224BC  6104              cmp     #0, r4
  FFF224BE  14                beq.s   loc_FFF224C2  ; XREF OUT: 0xFFF224C2:loc_FFF224C2
  FFF224BF  754532            mov.l   #32h, r5 ; '2'
loc_FFF224C2:
  ; XREF IN: 0xFFF224BE(Code_Near_Jump)
  FFF224C2  FB3209AB0000      mov.l   #byte_AB09, r3  ; XREF OUT: 0x0000AB09:byte_AB09
  FFF224C8  C335              mov.b   r5, [r3]
  FFF224CA  056AC401          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF224CE  0544C501          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF224D2  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF224D8  B145              movu.b  4[r4], r5
  FFF224DA  64F5              and     #0Fh, r5
  FFF224DC  6185              cmp     #8, r5
  FFF224DE  210D              bne.b   loc_FFF224EB  ; XREF OUT: 0xFFF224EB:loc_FFF224EB
  FFF224E0  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF224E6  F457              btst    #7, [r5].b
  FFF224E8  3B0E01            bne.w   loc_FFF225F6  ; XREF OUT: 0xFFF225F6:loc_FFF225F6
loc_FFF224EB:
  ; XREF IN: 0xFFF224DE(Code_Near_Jump)
  FFF224EB  FB5224BB0000      mov.l   #byte_BB24, r5  ; XREF OUT: 0x0000BB24:byte_BB24
  FFF224F1  EC51              mov.l   [r5], r1
  FFF224F3  05E2CF01          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF224F7  6111              cmp     #1, r1
  FFF224F9  10                beq.s   loc_FFF22501  ; XREF OUT: 0xFFF22501:loc_FFF22501
  FFF224FA  6121              cmp     #2, r1
  FFF224FC  2023              beq.b   loc_FFF2251F  ; XREF OUT: 0xFFF2251F:loc_FFF2251F
  FFF224FE  38F600            bra.w   loc_FFF225F4  ; XREF OUT: 0xFFF225F4:loc_FFF225F4
loc_FFF22501:
  ; XREF IN: 0xFFF224F9(Code_Near_Jump)
  FFF22501  FB6221BB0000      mov.l   #byte_BB21, r6  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF22507  5861              movu.b  [r6], r1
  FFF22509  EF74              mov.l   r7, r4
  FFF2250B  6613              mov.l   #1, r3
  FFF2250D  6602              mov.l   #0, r2
  FFF2250F  055A88FF          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF22513  4461              cmp     [r6], r1
  FFF22515  3ADF00            beq.w   loc_FFF225F4  ; XREF OUT: 0xFFF225F4:loc_FFF225F4
  FFF22518  C361              mov.b   r1, [r6]
  FFF2251A  71116A            add     #6Ah, r1, r1 ; 'j'
  FFF2251D  2E1F              bra.b   loc_FFF2253C  ; XREF OUT: 0xFFF2253C:loc_FFF2253C
loc_FFF2251F:
  ; XREF IN: 0xFFF224FC(Code_Near_Jump)
  FFF2251F  FB6221BB0000      mov.l   #byte_BB21, r6  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF22525  B069              movu.b  1[r6], r1
  FFF22527  EF74              mov.l   r7, r4
  FFF22529  6613              mov.l   #1, r3
  FFF2252B  6602              mov.l   #0, r2
  FFF2252D  053C88FF          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF22531  456101            cmp     1[r6], r1
  FFF22534  3AC000            beq.w   loc_FFF225F4  ; XREF OUT: 0xFFF225F4:loc_FFF225F4
  FFF22537  8069              mov.b   r1, 1[r6]
  FFF22539  71116C            add     #6Ch, r1, r1 ; 'l'
loc_FFF2253C:
  ; XREF IN: 0xFFF2251D(Code_Near_Jump)
  FFF2253C  5B11              movu.b  r1, r1
  FFF2253E  05028800          bsr.a   sub_FFF2AD40  ; XREF OUT: 0xFFF2AD40:sub_FFF2AD40
  FFF22542  38B200            bra.w   loc_FFF225F4  ; XREF OUT: 0xFFF225F4:loc_FFF225F4
loc_FFF22545:
  ; XREF IN: 0xFFF224AE(Code_Near_Jump)
  FFF22545  F5564A            btst    #6, 4Ah[r5].b
  FFF22548  2147              bne.b   loc_FFF2258F  ; XREF OUT: 0xFFF2258F:loc_FFF2258F
  FFF2254A  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF22550  B93C              movu.w  0Ah[r3], r4
  FFF22552  755429            cmp     #29h, r4 ; ')'
  FFF22555  203A              beq.b   loc_FFF2258F  ; XREF OUT: 0xFFF2258F:loc_FFF2258F
  FFF22557  FB22CFC20000      mov.l   #byte_C2CF, r2  ; XREF OUT: 0x0000C2CF:byte_C2CF
  FFF2255D  5824              movu.b  [r2], r4
  FFF2255F  66A5              mov.l   #0Ah, r5
  FFF22561  6104              cmp     #0, r4
  FFF22563  13                beq.s   loc_FFF22566  ; XREF OUT: 0xFFF22566:loc_FFF22566
  FFF22564  6655              mov.l   #5, r5
loc_FFF22566:
  ; XREF IN: 0xFFF22563(Code_Near_Jump)
  FFF22566  FB3209AB0000      mov.l   #byte_AB09, r3  ; XREF OUT: 0x0000AB09:byte_AB09
  FFF2256C  C335              mov.b   r5, [r3]
  FFF2256E  05C6C301          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF22572  05A0C401          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF22576  6611              mov.l   #1, r1
  FFF22578  0544D5FE          bsr.a   sub_FFF0FABC  ; XREF OUT: 0xFFF0FABC:sub_FFF0FABC
  FFF2257C  FB42CCB5F9FF      mov.l   #unk_FFF9B5CC, r4  ; XREF OUT: 0xFFF9B5CC:unk_FFF9B5CC
  FFF22582  FEC141            movu.b  [r1, r4], r1
  FFF22585  6612              mov.l   #1, r2
  FFF22587  EF73              mov.l   r7, r3
  FFF22589  0503D5FE          bsr.a   sub_FFF0FA8C  ; XREF OUT: 0xFFF0FA8C:sub_FFF0FA8C
  FFF2258D  2E67              bra.b   loc_FFF225F4  ; XREF OUT: 0xFFF225F4:loc_FFF225F4
loc_FFF2258F:
  ; XREF IN: 0xFFF22548(Code_Near_Jump), 0xFFF22555(Code_Near_Jump)
  FFF2258F  FB22CFC20000      mov.l   #byte_C2CF, r2  ; XREF OUT: 0x0000C2CF:byte_C2CF
  FFF22595  5823              movu.b  [r2], r3
  FFF22597  754464            mov.l   #64h, r4 ; 'd'
  FFF2259A  6103              cmp     #0, r3
  FFF2259C  14                beq.s   loc_FFF225A0  ; XREF OUT: 0xFFF225A0:loc_FFF225A0
  FFF2259D  754432            mov.l   #32h, r4 ; '2'
loc_FFF225A0:
  ; XREF IN: 0xFFF2259C(Code_Near_Jump)
  FFF225A0  FB3209AB0000      mov.l   #byte_AB09, r3  ; XREF OUT: 0x0000AB09:byte_AB09
  FFF225A6  C334              mov.b   r4, [r3]
  FFF225A8  058CC301          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF225AC  0566C401          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF225B0  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF225B6  F5564A            btst    #6, 4Ah[r5].b
  FFF225B9  201A              beq.b   loc_FFF225D3  ; XREF OUT: 0xFFF225D3:loc_FFF225D3
  FFF225BB  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF225C1  B145              movu.b  4[r4], r5
  FFF225C3  64F5              and     #0Fh, r5
  FFF225C5  6185              cmp     #8, r5
  FFF225C7  210C              bne.b   loc_FFF225D3  ; XREF OUT: 0xFFF225D3:loc_FFF225D3
  FFF225C9  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF225CF  F457              btst    #7, [r5].b
  FFF225D1  2125              bne.b   loc_FFF225F6  ; XREF OUT: 0xFFF225F6:loc_FFF225F6
loc_FFF225D3:
  ; XREF IN: 0xFFF225B9(Code_Near_Jump), 0xFFF225C7(Code_Near_Jump)
  FFF225D3  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF225D9  59564B            movu.b  4Bh[r5], r6
loc_FFF225DC:
  ; XREF IN: 0xFFF225EC(Code_Near_Jump)
  FFF225DC  EF72              mov.l   r7, r2
  FFF225DE  EF61              mov.l   r6, r1
  FFF225E0  05978700          bsr.a   sub_FFF2AD77  ; XREF OUT: 0xFFF2AD77:sub_FFF2AD77
  FFF225E4  EF16              mov.l   r1, r6
  FFF225E6  05718900          bsr.a   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF225EA  6101              cmp     #0, r1
  FFF225EC  21F0              bne.b   loc_FFF225DC  ; XREF OUT: 0xFFF225DC:loc_FFF225DC
  FFF225EE  EF61              mov.l   r6, r1
  FFF225F0  05ED8600          bsr.a   sub_FFF2ACDD  ; XREF OUT: 0xFFF2ACDD:sub_FFF2ACDD
loc_FFF225F4:
  ; XREF IN: 0xFFF22443(Code_Near_Jump), 0xFFF22470(Code_Near_Jump), 0xFFF224A2(Code_Near_Jump), 0xFFF224FE(Code_Near_Jump), 0xFFF22515(Code_Near_Jump), 0xFFF22534(Code_Near_Jump), 0xFFF22542(Code_Near_Jump), 0xFFF2258D(Code_Near_Jump)
  FFF225F4  6616              mov.l   #1, r6
loc_FFF225F6:
  ; XREF IN: 0xFFF2244E(Code_Near_Jump), 0xFFF22453(Code_Near_Jump), 0xFFF2245E(Code_Near_Jump), 0xFFF22467(Code_Near_Jump), 0xFFF224E8(Code_Near_Jump), 0xFFF225D1(Code_Near_Jump)
  FFF225F6  FBF2FCAA0000      mov.l   #byte_AAFC, r15  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF225FC  F4F5              btst    #5, [r15].b
  FFF225FE  13                beq.s   loc_FFF22601  ; XREF OUT: 0xFFF22601:loc_FFF22601
  FFF225FF  6606              mov.l   #0, r6
loc_FFF22601:
  ; XREF IN: 0xFFF225FE(Code_Near_Jump)
  FFF22601  EF61              mov.l   r6, r1
  FFF22603  3F6702            rtsd    #8, r6-r7
