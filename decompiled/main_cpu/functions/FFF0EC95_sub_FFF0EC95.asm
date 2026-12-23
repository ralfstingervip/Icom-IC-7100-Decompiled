; ============================================================================
; Function: sub_FFF0EC95
; Address:  0xFFF0EC95 - 0xFFF0EF02 (size=621 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D17 (sub_FFF28C7C) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF0EC2B (sub_FFF0EC2B) [Code_Near_Call]
;   -> 0xFFF6FF4C (sub_FFF6FF4C) [Code_Near_Call]
;   -> 0xFFF6CDD5 (sub_FFF6CDD5) [Code_Near_Call]
;   -> 0xFFF0E82C (sub_FFF0E82C) [Code_Near_Call]
;   -> 0xFFF0EC55 (sub_FFF0EC55) [Code_Near_Call]
;   -> 0xFFF0EC74 (sub_FFF0EC74) [Code_Near_Call]
;   -> 0xFFF6CF6F (sub_FFF6CF6F) [Code_Near_Call]
;   -> 0xFFF3F752 (sub_FFF3F752) [Code_Near_Call]
;   -> 0xFFF0EC01 (sub_FFF0EC01) [Code_Near_Call]
; ============================================================================

sub_FFF0EC95:
  ; XREF IN: 0xFFF28D17(Code_Near_Call)
  FFF0EC95  6E6C              pushm   r6-r12
  FFF0EC97  6040              sub     #4, sp
  FFF0EC99  FBB2E08C0000      mov.l   #byte_8CE0, r11  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF0EC9F  59B501            movu.b  1[r11], r5
  FFF0ECA2  6105              cmp     #0, r5
  FFF0ECA4  210D              bne.b   loc_FFF0ECB1  ; XREF OUT: 0xFFF0ECB1:loc_FFF0ECB1
  FFF0ECA6  FB52E08C0000      mov.l   #byte_8CE0, r5  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF0ECAC  F457              btst    #7, [r5].b
  FFF0ECAE  3A5102            beq.w   loc_FFF0EEFF  ; XREF OUT: 0xFFF0EEFF:loc_FFF0EEFF
loc_FFF0ECB1:
  ; XREF IN: 0xFFF0ECA4(Code_Near_Jump)
  FFF0ECB1  FB62E08C0000      mov.l   #byte_8CE0, r6  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF0ECB7  596A01            movu.b  1[r6], r10
  FFF0ECBA  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF0ECC0  EFA9              mov.l   r10, r9
  FFF0ECC2  F457              btst    #7, [r5].b
  FFF0ECC4  3B0E02            bne.w   loc_FFF0EED2  ; XREF OUT: 0xFFF0EED2:loc_FFF0EED2
  FFF0ECC7  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF0ECCD  F457              btst    #7, [r5].b
  FFF0ECCF  3B0302            bne.w   loc_FFF0EED2  ; XREF OUT: 0xFFF0EED2:loc_FFF0EED2
  FFF0ECD2  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0ECD8  F5470E            btst    #7, 0Eh[r4].b
  FFF0ECDB  3BF701            bne.w   loc_FFF0EED2  ; XREF OUT: 0xFFF0EED2:loc_FFF0EED2
  FFF0ECDE  B3CD              movu.b  0Fh[r4], r5
  FFF0ECE0  64F5              and     #0Fh, r5
  FFF0ECE2  6145              cmp     #4, r5
  FFF0ECE4  16                beq.s   loc_FFF0ECEA  ; XREF OUT: 0xFFF0ECEA:loc_FFF0ECEA
  FFF0ECE5  6155              cmp     #5, r5
  FFF0ECE7  3BEB01            bne.w   loc_FFF0EED2  ; XREF OUT: 0xFFF0EED2:loc_FFF0EED2
loc_FFF0ECEA:
  ; XREF IN: 0xFFF0ECE4(Code_Near_Jump)
  FFF0ECEA  FBC2C0C20000      mov.l   #byte_C2C0, r12  ; XREF OUT: 0x0000C2C0:byte_C2C0
  FFF0ECF0  58C5              movu.b  [r12], r5
  FFF0ECF2  6105              cmp     #0, r5
  FFF0ECF4  3BDE01            bne.w   loc_FFF0EED2  ; XREF OUT: 0xFFF0EED2:loc_FFF0EED2
  FFF0ECF7  05B34803          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0ECFB  6101              cmp     #0, r1
  FFF0ECFD  3BD501            bne.w   loc_FFF0EED2  ; XREF OUT: 0xFFF0EED2:loc_FFF0EED2
  FFF0ED00  FB4287DA0000      mov.l   #byte_DA87, r4  ; XREF OUT: 0x0000DA87:byte_DA87
  FFF0ED06  5845              movu.b  [r4], r5
  FFF0ED08  6125              cmp     #2, r5
  FFF0ED0A  3AC801            beq.w   loc_FFF0EED2  ; XREF OUT: 0xFFF0EED2:loc_FFF0EED2
  FFF0ED0D  F466              btst    #6, [r6].b
  FFF0ED0F  3BC301            bne.w   loc_FFF0EED2  ; XREF OUT: 0xFFF0EED2:loc_FFF0EED2
  FFF0ED12  59B501            movu.b  1[r11], r5
  FFF0ED15  6115              cmp     #1, r5
  FFF0ED17  200E              beq.b   loc_FFF0ED25  ; XREF OUT: 0xFFF0ED25:loc_FFF0ED25
  FFF0ED19  6125              cmp     #2, r5
  FFF0ED1B  2029              beq.b   loc_FFF0ED44  ; XREF OUT: 0xFFF0ED44:loc_FFF0ED44
  FFF0ED1D  6145              cmp     #4, r5
  FFF0ED1F  3A3101            beq.w   loc_FFF0EE50  ; XREF OUT: 0xFFF0EE50:loc_FFF0EE50
  FFF0ED22  383F01            bra.w   loc_FFF0EE61  ; XREF OUT: 0xFFF0EE61:loc_FFF0EE61
loc_FFF0ED25:
  ; XREF IN: 0xFFF0ED17(Code_Near_Jump)
  FFF0ED25  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF0ED2B  B3D4              movu.b  0Eh[r5], r4
  FFF0ED2D  FB22322C0000      mov.l   #byte_2C32, r2  ; XREF OUT: 0x00002C32:byte_2C32
  FFF0ED33  06C424            cmp     [r2].uw, r4
  FFF0ED36  2805              bge.b   loc_FFF0ED3B  ; XREF OUT: 0xFFF0ED3B:loc_FFF0ED3B
  FFF0ED38  389E01            bra.w   loc_FFF0EED6  ; XREF OUT: 0xFFF0EED6:loc_FFF0EED6
loc_FFF0ED3B:
  ; XREF IN: 0xFFF0ED36(Code_Near_Jump)
  FFF0ED3B  6629              mov.l   #2, r9
  FFF0ED3D  F9B40200          mov.b   #0, 2[r11]
  FFF0ED41  389501            bra.w   loc_FFF0EED6  ; XREF OUT: 0xFFF0EED6:loc_FFF0EED6
loc_FFF0ED44:
  ; XREF IN: 0xFFF0ED1B(Code_Near_Jump)
  FFF0ED44  FB42DA8C0000      mov.l   #byte_8CDA, r4  ; XREF OUT: 0x00008CDA:byte_8CDA
  FFF0ED4A  F445              btst    #5, [r4].b
  FFF0ED4C  3A8A01            beq.w   loc_FFF0EED6  ; XREF OUT: 0xFFF0EED6:loc_FFF0EED6
  FFF0ED4F  FBF2088D0000      mov.l   #byte_8D08, r15  ; XREF OUT: 0x00008D08:byte_8D08
  FFF0ED55  59F305            movu.b  5[r15], r3
  FFF0ED58  45F304            cmp     4[r15], r3
  FFF0ED5B  3BB800            bne.w   loc_FFF0EE13  ; XREF OUT: 0xFFF0EE13:loc_FFF0EE13
  FFF0ED5E  FB42568D0000      mov.l   #byte_8D56, r4  ; XREF OUT: 0x00008D56:byte_8D56
  FFF0ED64  B04B              movu.b  1[r4], r3
  FFF0ED66  4443              cmp     [r4], r3
  FFF0ED68  2905              blt.b   loc_FFF0ED6D  ; XREF OUT: 0xFFF0ED6D:loc_FFF0ED6D
  FFF0ED6A  38A900            bra.w   loc_FFF0EE13  ; XREF OUT: 0xFFF0EE13:loc_FFF0EE13
loc_FFF0ED6D:
  ; XREF IN: 0xFFF0ED68(Code_Near_Jump)
  FFF0ED6D  39BEFE            bsr.w   sub_FFF0EC2B  ; XREF OUT: 0xFFF0EC2B:sub_FFF0EC2B
  FFF0ED70  FB525683F9FF      mov.l   #unk_FFF98356, r5  ; XREF OUT: 0xFFF98356:unk_FFF98356
  FFF0ED76  FEC156            movu.b  [r1, r5], r6
  FFF0ED79  5AC57001          movu.b  170h[r12], r5
  FFF0ED7D  EF17              mov.l   r1, r7
  FFF0ED7F  EF18              mov.l   r1, r8
  FFF0ED81  6105              cmp     #0, r5
  FFF0ED83  2023              beq.b   loc_FFF0EDA6  ; XREF OUT: 0xFFF0EDA6:loc_FFF0EDA6
  FFF0ED85  C307              mov.b   r7, 4+var_4[sp]
  FFF0ED87  05C51106          bsr.a   sub_FFF6FF4C  ; XREF OUT: 0xFFF6FF4C:sub_FFF6FF4C
  FFF0ED8B  EF01              mov.l   sp, r1
  FFF0ED8D  6603              mov.l   #0, r3
  FFF0ED8F  6612              mov.l   #1, r2
  FFF0ED91  0544E005          bsr.a   sub_FFF6CDD5  ; XREF OUT: 0xFFF6CDD5:sub_FFF6CDD5
  FFF0ED95  61D8              cmp     #0Dh, r8
  FFF0ED97  210F              bne.b   loc_FFF0EDA6  ; XREF OUT: 0xFFF0EDA6:loc_FFF0EDA6
  FFF0ED99  F8040A            mov.b   #0Ah, 4+var_4[sp]
  FFF0ED9C  EF01              mov.l   sp, r1
  FFF0ED9E  6603              mov.l   #0, r3
  FFF0EDA0  6612              mov.l   #1, r2
  FFF0EDA2  0533E005          bsr.a   sub_FFF6CDD5  ; XREF OUT: 0xFFF6CDD5:sub_FFF6CDD5
loc_FFF0EDA6:
  ; XREF IN: 0xFFF0ED83(Code_Near_Jump), 0xFFF0ED97(Code_Near_Jump)
  FFF0EDA6  6611              mov.l   #1, r1
  FFF0EDA8  EF72              mov.l   r7, r2
  FFF0EDAA  3982FA            bsr.w   sub_FFF0E82C  ; XREF OUT: 0xFFF0E82C:sub_FFF0E82C
  FFF0EDAD  61D8              cmp     #0Dh, r8
  FFF0EDAF  211C              bne.b   loc_FFF0EDCB  ; XREF OUT: 0xFFF0EDCB:loc_FFF0EDCB
  FFF0EDB1  66A2              mov.l   #0Ah, r2
  FFF0EDB3  6611              mov.l   #1, r1
  FFF0EDB5  3977FA            bsr.w   sub_FFF0E82C  ; XREF OUT: 0xFFF0E82C:sub_FFF0E82C
  FFF0EDB8  6681              mov.l   #8, r1
  FFF0EDBA  399BFE            bsr.w   sub_FFF0EC55  ; XREF OUT: 0xFFF0EC55:sub_FFF0EC55
  FFF0EDBD  6621              mov.l   #2, r1
  FFF0EDBF  3996FE            bsr.w   sub_FFF0EC55  ; XREF OUT: 0xFFF0EC55:sub_FFF0EC55
  FFF0EDC2  FB7EFFFF00        mov.l   #byte_FFFF, r7  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF0EDC7  EF78              mov.l   r7, r8
  FFF0EDC9  2E32              bra.b   loc_FFF0EDFB  ; XREF OUT: 0xFFF0EDFB:loc_FFF0EDFB
loc_FFF0EDCB:
  ; XREF IN: 0xFFF0EDAF(Code_Near_Jump)
  FFF0EDCB  6106              cmp     #0, r6
  FFF0EDCD  202E              beq.b   loc_FFF0EDFB  ; XREF OUT: 0xFFF0EDFB:loc_FFF0EDFB
  FFF0EDCF  59B502            movu.b  2[r11], r5
  FFF0EDD2  4765              cmp     r6, r5
  FFF0EDD4  2118              bne.b   loc_FFF0EDEC  ; XREF OUT: 0xFFF0EDEC:loc_FFF0EDEC
  FFF0EDD6  59B303            movu.b  3[r11], r3
  FFF0EDD9  6103              cmp     #0, r3
  FFF0EDDB  2020              beq.b   loc_FFF0EDFB  ; XREF OUT: 0xFFF0EDFB:loc_FFF0EDFB
  FFF0EDDD  5AC34601          movu.b  146h[r12], r3
  FFF0EDE1  6103              cmp     #0, r3
  FFF0EDE3  2018              beq.b   loc_FFF0EDFB  ; XREF OUT: 0xFFF0EDFB:loc_FFF0EDFB
  FFF0EDE5  6115              cmp     #1, r5
  FFF0EDE7  1D                bne.s   loc_FFF0EDEC  ; XREF OUT: 0xFFF0EDEC:loc_FFF0EDEC
  FFF0EDE8  6116              cmp     #1, r6
  FFF0EDEA  2011              beq.b   loc_FFF0EDFB  ; XREF OUT: 0xFFF0EDFB:loc_FFF0EDFB
loc_FFF0EDEC:
  ; XREF IN: 0xFFF0EDD4(Code_Near_Jump), 0xFFF0EDE7(Code_Near_Jump)
  FFF0EDEC  75411B            mov.l   #1Bh, r1
  FFF0EDEF  6116              cmp     #1, r6
  FFF0EDF1  1C                bne.s   loc_FFF0EDF5  ; XREF OUT: 0xFFF0EDF5:loc_FFF0EDF5
  FFF0EDF2  75411F            mov.l   #1Fh, r1
loc_FFF0EDF5:
  ; XREF IN: 0xFFF0EDF1(Code_Near_Jump)
  FFF0EDF5  3960FE            bsr.w   sub_FFF0EC55  ; XREF OUT: 0xFFF0EC55:sub_FFF0EC55
  FFF0EDF8  C7B602            mov.b   r6, 2[r11]
loc_FFF0EDFB:
  ; XREF IN: 0xFFF0EDC9(Code_Near_Jump), 0xFFF0EDCD(Code_Near_Jump), 0xFFF0EDDB(Code_Near_Jump), 0xFFF0EDE3(Code_Near_Jump), 0xFFF0EDEA(Code_Near_Jump)
  FFF0EDFB  755820            cmp     #20h, r8 ; ' '
  FFF0EDFE  FCD1B003          sceq.b  3[r11]
  FFF0EE02  7558FF            cmp     #-1, r8
  FFF0EE05  2A0E              bgt.b   loc_FFF0EE13  ; XREF OUT: 0xFFF0EE13:loc_FFF0EE13
  FFF0EE07  FB52D682F9FF      mov.l   #unk_FFF982D6, r5  ; XREF OUT: 0xFFF982D6:unk_FFF982D6
  FFF0EE0D  FEC751            movu.b  [r7, r5], r1
  FFF0EE10  3945FE            bsr.w   sub_FFF0EC55  ; XREF OUT: 0xFFF0EC55:sub_FFF0EC55
loc_FFF0EE13:
  ; XREF IN: 0xFFF0ED5B(Code_Near_Jump), 0xFFF0ED6A(Code_Near_Jump), 0xFFF0EE05(Code_Near_Jump)
  FFF0EE13  FBF2088D0000      mov.l   #byte_8D08, r15  ; XREF OUT: 0x00008D08:byte_8D08
  FFF0EE19  59F305            movu.b  5[r15], r3
  FFF0EE1C  FB1EFFFF00        mov.l   #byte_FFFF, r1  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF0EE21  45F304            cmp     4[r15], r3
  FFF0EE24  16                beq.s   loc_FFF0EE2A  ; XREF OUT: 0xFFF0EE2A:loc_FFF0EE2A
  FFF0EE25  394FFE            bsr.w   sub_FFF0EC74  ; XREF OUT: 0xFFF0EC74:sub_FFF0EC74
  FFF0EE28  2E0D              bra.b   loc_FFF0EE35  ; XREF OUT: 0xFFF0EE35:loc_FFF0EE35
loc_FFF0EE2A:
  ; XREF IN: 0xFFF0EE24(Code_Near_Jump)
  FFF0EE2A  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF0EE30  3C5E00            mov.b   #0, 0Eh[r5]
  FFF0EE33  6649              mov.l   #4, r9
loc_FFF0EE35:
  ; XREF IN: 0xFFF0EE28(Code_Near_Jump)
  FFF0EE35  7551FF            cmp     #-1, r1
  FFF0EE38  2B05              ble.b   loc_FFF0EE3D  ; XREF OUT: 0xFFF0EE3D:loc_FFF0EE3D
  FFF0EE3A  389C00            bra.w   loc_FFF0EED6  ; XREF OUT: 0xFFF0EED6:loc_FFF0EED6
loc_FFF0EE3D:
  ; XREF IN: 0xFFF0EE38(Code_Near_Jump)
  FFF0EE3D  FB52D98C0000      mov.l   #byte_8CD9, r5  ; XREF OUT: 0x00008CD9:byte_8CD9
  FFF0EE43  FB42DA8C0000      mov.l   #byte_8CDA, r4  ; XREF OUT: 0x00008CDA:byte_8CDA
  FFF0EE49  C351              mov.b   r1, [r5]
  FFF0EE4B  F04D              bclr    #5, [r4].b
  FFF0EE4D  388900            bra.w   loc_FFF0EED6  ; XREF OUT: 0xFFF0EED6:loc_FFF0EED6
loc_FFF0EE50:
  ; XREF IN: 0xFFF0ED1F(Code_Near_Jump)
  FFF0EE50  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF0EE56  B3C5              movu.b  0Eh[r4], r5
  FFF0EE58  755564            cmp     #64h, r5 ; 'd'
  FFF0EE5B  297B              blt.b   loc_FFF0EED6  ; XREF OUT: 0xFFF0EED6:loc_FFF0EED6
  FFF0EE5D  6609              mov.l   #0, r9
  FFF0EE5F  2E77              bra.b   loc_FFF0EED6  ; XREF OUT: 0xFFF0EED6:loc_FFF0EED6
loc_FFF0EE61:
  ; XREF IN: 0xFFF0ED22(Code_Near_Jump)
  FFF0EE61  F467              btst    #7, [r6].b
  FFF0EE63  2073              beq.b   loc_FFF0EED6  ; XREF OUT: 0xFFF0EED6:loc_FFF0EED6
  FFF0EE65  FBF2088D0000      mov.l   #byte_8D08, r15  ; XREF OUT: 0x00008D08:byte_8D08
  FFF0EE6B  FB52DA8C0000      mov.l   #byte_8CDA, r5  ; XREF OUT: 0x00008CDA:byte_8CDA
  FFF0EE71  F06F              bclr    #7, [r6].b
  FFF0EE73  C5FF0405          mov.b   4[r15], 5[r15]
  FFF0EE77  F05E              bclr    #6, [r5].b
  FFF0EE79  F9B50100          mov.w   #0, 2[r11]
  FFF0EE7D  6611              mov.l   #1, r1
  FFF0EE7F  05F0E005          bsr.a   sub_FFF6CF6F  ; XREF OUT: 0xFFF6CF6F:sub_FFF6CF6F
  FFF0EE83  FB52E8D50000      mov.l   #byte_D5E8, r5  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF0EE89  6619              mov.l   #1, r9
  FFF0EE8B  FB420E8D0000      mov.l   #byte_8D0E, r4  ; XREF OUT: 0x00008D0E:byte_8D0E
  FFF0EE91  FB22322C0000      mov.l   #byte_2C32, r2  ; XREF OUT: 0x00002C32:byte_2C32
  FFF0EE97  5851              movu.b  [r5], r1
  FFF0EE99  C349              mov.b   r9, [r4]
  FFF0EE9B  F82564            mov.w   #64h, [r2] ; 'd'
  FFF0EE9E  05B40803          bsr.a   sub_FFF3F752  ; XREF OUT: 0xFFF3F752:sub_FFF3F752
  FFF0EEA2  FB52BAC20000      mov.l   #byte_C2BA, r5  ; XREF OUT: 0x0000C2BA:byte_C2BA
  FFF0EEA8  FEC154            movu.b  [r1, r5], r4
  FFF0EEAB  FB321684F9FF      mov.l   #unk_FFF98416, r3  ; XREF OUT: 0xFFF98416:unk_FFF98416
  FFF0EEB1  FB22322C0000      mov.l   #byte_2C32, r2  ; XREF OUT: 0x00002C32:byte_2C32
  FFF0EEB7  FEC435            movu.b  [r4, r3], r5
  FFF0EEBA  5C24              movu.w  [r2], r4
  FFF0EEBC  4B54              add     r5, r4
  FFF0EEBE  D324              mov.w   r4, [r2]
  FFF0EEC0  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF0EEC6  3C5E00            mov.b   #0, 0Eh[r5]
  FFF0EEC9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0EECF  F054              bset    #4, [r5].b
  FFF0EED1  0D                bra.s   loc_FFF0EED6  ; XREF OUT: 0xFFF0EED6:loc_FFF0EED6
loc_FFF0EED2:
  ; XREF IN: 0xFFF0ECC4(Code_Near_Jump), 0xFFF0ECCF(Code_Near_Jump), 0xFFF0ECDB(Code_Near_Jump), 0xFFF0ECE7(Code_Near_Jump), 0xFFF0ECF4(Code_Near_Jump), 0xFFF0ECFD(Code_Near_Jump), 0xFFF0ED0A(Code_Near_Jump), 0xFFF0ED0F(Code_Near_Jump)
  FFF0EED2  6609              mov.l   #0, r9
  FFF0EED4  F06F              bclr    #7, [r6].b
loc_FFF0EED6:
  ; XREF IN: 0xFFF0ED38(Code_Near_Jump), 0xFFF0ED41(Code_Near_Jump), 0xFFF0ED4C(Code_Near_Jump), 0xFFF0EE3A(Code_Near_Jump), 0xFFF0EE4D(Code_Near_Jump), 0xFFF0EE5B(Code_Near_Jump), 0xFFF0EE5F(Code_Near_Jump), 0xFFF0EE63(Code_Near_Jump), ... (+1)
  FFF0EED6  5B94              movu.b  r9, r4
  FFF0EED8  C7B901            mov.b   r9, 1[r11]
  FFF0EEDB  47A4              cmp     r10, r4
  FFF0EEDD  2022              beq.b   loc_FFF0EEFF  ; XREF OUT: 0xFFF0EEFF:loc_FFF0EEFF
  FFF0EEDF  5B93              movu.b  r9, r3
  FFF0EEE1  6103              cmp     #0, r3
  FFF0EEE3  211C              bne.b   loc_FFF0EEFF  ; XREF OUT: 0xFFF0EEFF:loc_FFF0EEFF
  FFF0EEE5  391CFD            bsr.w   sub_FFF0EC01  ; XREF OUT: 0xFFF0EC01:sub_FFF0EC01
  FFF0EEE8  6601              mov.l   #0, r1
  FFF0EEEA  0585E005          bsr.a   sub_FFF6CF6F  ; XREF OUT: 0xFFF6CF6F:sub_FFF6CF6F
  FFF0EEEE  FB420E8D0000      mov.l   #byte_8D0E, r4  ; XREF OUT: 0x00008D0E:byte_8D0E
  FFF0EEF4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0EEFA  F84401            mov.b   #1, [r4]
  FFF0EEFD  F054              bset    #4, [r5].b
loc_FFF0EEFF:
  ; XREF IN: 0xFFF0ECAE(Code_Near_Jump), 0xFFF0EEDD(Code_Near_Jump), 0xFFF0EEE3(Code_Near_Jump)
  FFF0EEFF  3F6C08            rtsd    #20h, r6-r12
