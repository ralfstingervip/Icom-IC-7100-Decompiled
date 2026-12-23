; ============================================================================
; Function: sub_FFF08DD6
; Address:  0xFFF08DD6 - 0xFFF0911D (size=839 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF099D8 (sub_FFF09993) [Code_Near_Call]
; Callees (21):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ABEE (sub_FFF1ABEE) [Code_Near_Call]
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A9AD (sub_FFF1A9AD) [Code_Near_Call]
;   -> 0xFFF3F409 (sub_FFF3F409) [Code_Near_Call]
;   -> 0xFFF2D01A (sub_FFF2D01A) [Code_Near_Call]
;   -> 0xFFF1A995 (sub_FFF1A995) [Code_Near_Call]
;   -> 0xFFF1AAED (sub_FFF1AAED) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF073EA (sub_FFF073EA) [Code_Near_Call]
;   -> 0xFFF4A8A1 (sub_FFF4A8A1) [Code_Near_Call]
;   -> 0xFFF2C70E (sub_FFF2C70E) [Code_Near_Call]
;   -> 0xFFF3C35B (sub_FFF3C35B) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
;   -> 0xFFF2DF58 (sub_FFF2DF58) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF08DD6:
  ; XREF IN: 0xFFF099D8(Code_Near_Call)
  FFF08DD6  6E6D              pushm   r6-r13
  FFF08DD8  7100CC            add     #-34h, sp, sp
  FFF08DDB  5F36              movu.w  r3, r6
  FFF08DDD  EF65              mov.l   r6, r5
  FFF08DDF  FB92585BF8FF      mov.l   #unk_FFF85B58, r9  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF08DE5  751524            mul     #24h, r5 ; '$'
  FFF08DE8  6022              sub     #2, r2
  FFF08DEA  5B14              movu.b  r1, r4
  FFF08DEC  4B59              add     r5, r9
  FFF08DEE  F9042801          mov.b   #1, 34h+var_C[sp]
  FFF08DF2  FBA2C8890000      mov.l   #byte_89C8, r10  ; XREF OUT: 0x000089C8:byte_89C8
  FFF08DF8  5B28              movu.b  r2, r8
  FFF08DFA  6144              cmp     #4, r4
  FFF08DFC  2014              beq.b   loc_FFF08E10  ; XREF OUT: 0xFFF08E10:loc_FFF08E10
  FFF08DFE  6154              cmp     #5, r4
  FFF08E00  3A9700            beq.w   loc_FFF08E97  ; XREF OUT: 0xFFF08E97:loc_FFF08E97
  FFF08E03  6174              cmp     #7, r4
  FFF08E05  3AFF00            beq.w   loc_FFF08F04  ; XREF OUT: 0xFFF08F04:loc_FFF08F04
  FFF08E08  61D4              cmp     #0Dh, r4
  FFF08E0A  3A4401            beq.w   loc_FFF08F4E  ; XREF OUT: 0xFFF08F4E:loc_FFF08F4E
  FFF08E0D  38EA02            bra.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
loc_FFF08E10:
  ; XREF IN: 0xFFF08DFC(Code_Near_Jump)
  FFF08E10  6148              cmp     #4, r8
  FFF08E12  2B05              ble.b   loc_FFF08E17  ; XREF OUT: 0xFFF08E17:loc_FFF08E17
  FFF08E14  38E302            bra.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
loc_FFF08E17:
  ; XREF IN: 0xFFF08E12(Code_Near_Jump)
  FFF08E17  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF08E1D  5A45B105          movu.b  5B1h[r4], r5
  FFF08E21  6105              cmp     #0, r5
  FFF08E23  3BD402            bne.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
  FFF08E26  0584A703          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF08E2A  6101              cmp     #0, r1
  FFF08E2C  3BCB02            bne.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
  FFF08E2F  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF08E35  F457              btst    #7, [r5].b
  FFF08E37  3BC002            bne.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
  FFF08E3A  05FA5A03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF08E3E  05D45B03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF08E42  FBF2CBD50000      mov.l   #byte_D5CB, r15  ; XREF OUT: 0x0000D5CB:byte_D5CB
  FFF08E48  ECF2              mov.l   [r15], r2
  FFF08E4A  EF01              mov.l   sp, r1
  FFF08E4C  6653              mov.l   #5, r3
  FFF08E4E  05BC1B01          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF08E52  710103            add     #34h+var_31, sp, r1
  FFF08E55  EFA2              mov.l   r10, r2
  FFF08E57  EF83              mov.l   r8, r3
  FFF08E59  05951D01          bsr.a   sub_FFF1ABEE  ; XREF OUT: 0xFFF1ABEE:sub_FFF1ABEE
  FFF08E5D  3C0400            mov.b   #0, 34h+var_30[sp]
  FFF08E60  EF01              mov.l   sp, r1
  FFF08E62  6652              mov.l   #5, r2
  FFF08E64  056F1C01          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF08E68  6101              cmp     #0, r1
  FFF08E6A  3A8D02            beq.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
  FFF08E6D  EF01              mov.l   sp, r1
  FFF08E6F  053E1B01          bsr.a   sub_FFF1A9AD  ; XREF OUT: 0xFFF1A9AD:sub_FFF1A9AD
  FFF08E73  EF17              mov.l   r1, r7
  FFF08E75  6601              mov.l   #0, r1
  FFF08E77  05926503          bsr.a   sub_FFF3F409  ; XREF OUT: 0xFFF3F409:sub_FFF3F409
  FFF08E7B  4717              cmp     r1, r7
  FFF08E7D  2505              bleu.b  loc_FFF08E82  ; XREF OUT: 0xFFF08E82:loc_FFF08E82
  FFF08E7F  387802            bra.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
loc_FFF08E82:
  ; XREF IN: 0xFFF08E7D(Code_Near_Jump)
  FFF08E82  FBF2CBD50000      mov.l   #byte_D5CB, r15  ; XREF OUT: 0x0000D5CB:byte_D5CB
  FFF08E88  E3F7              mov.l   r7, [r15]
  FFF08E8A  6621              mov.l   #2, r1
  FFF08E8C  058E4102          bsr.a   sub_FFF2D01A  ; XREF OUT: 0xFFF2D01A:sub_FFF2D01A
  FFF08E90  F9042800          mov.b   #0, 34h+var_C[sp]
  FFF08E94  386A02            bra.w   loc_FFF090FE  ; XREF OUT: 0xFFF090FE:loc_FFF090FE
loc_FFF08E97:
  ; XREF IN: 0xFFF08E00(Code_Near_Jump)
  FFF08E97  6148              cmp     #4, r8
  FFF08E99  2B05              ble.b   loc_FFF08E9E  ; XREF OUT: 0xFFF08E9E:loc_FFF08E9E
  FFF08E9B  385C02            bra.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
loc_FFF08E9E:
  ; XREF IN: 0xFFF08E99(Code_Near_Jump)
  FFF08E9E  EC95              mov.l   [r9], r5
  FFF08EA0  710108            add     #34h+var_2C, sp, r1
  FFF08EA3  DC57              mov.w   [r5], r7
  FFF08EA5  6643              mov.l   #4, r3
  FFF08EA7  FC0F75            abs     r7, r5
  FFF08EAA  5F52              movu.w  r5, r2
  FFF08EAC  63A2              mul     #0Ah, r2
  FFF08EAE  055C1B01          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF08EB2  6107              cmp     #0, r7
  FFF08EB4  2805              bge.b   loc_FFF08EB9  ; XREF OUT: 0xFFF08EB9:loc_FFF08EB9
  FFF08EB6  3C0801            mov.b   #1, 34h+var_2C[sp]
loc_FFF08EB9:
  ; XREF IN: 0xFFF08EB4(Code_Near_Jump)
  FFF08EB9  71010B            add     #34h+var_29, sp, r1
  FFF08EBC  EFA2              mov.l   r10, r2
  FFF08EBE  EF83              mov.l   r8, r3
  FFF08EC0  052E1D01          bsr.a   sub_FFF1ABEE  ; XREF OUT: 0xFFF1ABEE:sub_FFF1ABEE
  FFF08EC4  710108            add     #34h+var_2C, sp, r1
  FFF08EC7  6642              mov.l   #4, r2
  FFF08EC9  050A1C01          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF08ECD  6101              cmp     #0, r1
  FFF08ECF  3A2802            beq.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
  FFF08ED2  B207              movu.b  34h+var_2C[sp], r7
  FFF08ED4  6117              cmp     #1, r7
  FFF08ED6  2B05              ble.b   loc_FFF08EDB  ; XREF OUT: 0xFFF08EDB:loc_FFF08EDB
  FFF08ED8  381F02            bra.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
loc_FFF08EDB:
  ; XREF IN: 0xFFF08ED6(Code_Near_Jump)
  FFF08EDB  3C0800            mov.b   #0, 34h+var_2C[sp]
  FFF08EDE  710108            add     #34h+var_2C, sp, r1
  FFF08EE1  05B41A01          bsr.a   sub_FFF1A995  ; XREF OUT: 0xFFF1A995:sub_FFF1A995
  FFF08EE5  EF15              mov.l   r1, r5
  FFF08EE7  7701968601        cmp     #18696h, r1
  FFF08EEC  2505              bleu.b  loc_FFF08EF1  ; XREF OUT: 0xFFF08EF1:loc_FFF08EF1
  FFF08EEE  380902            bra.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
loc_FFF08EF1:
  ; XREF IN: 0xFFF08EEC(Code_Near_Jump)
  FFF08EF1  FD74950A          divu    #0Ah, r5
  FFF08EF5  EF54              mov.l   r5, r4
  FFF08EF7  6107              cmp     #0, r7
  FFF08EF9  15                beq.s   loc_FFF08EFE  ; XREF OUT: 0xFFF08EFE:loc_FFF08EFE
  FFF08EFA  DF44              mov.w   r4, r4
  FFF08EFC  7E14              neg     r4
loc_FFF08EFE:
  ; XREF IN: 0xFFF08EF9(Code_Near_Jump)
  FFF08EFE  EC95              mov.l   [r9], r5
  FFF08F00  D354              mov.w   r4, [r5]
  FFF08F02  2E45              bra.b   loc_FFF08F47  ; XREF OUT: 0xFFF08F47:loc_FFF08F47
loc_FFF08F04:
  ; XREF IN: 0xFFF08E05(Code_Near_Jump)
  FFF08F04  459804            cmp     4[r9], r8
  FFF08F07  2B05              ble.b   loc_FFF08F0C  ; XREF OUT: 0xFFF08F0C:loc_FFF08F0C
  FFF08F09  38EE01            bra.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
loc_FFF08F0C:
  ; XREF IN: 0xFFF08F07(Code_Near_Jump)
  FFF08F0C  FB12D180F9FF      mov.l   #unk_FFF980D1, r1  ; XREF OUT: 0xFFF980D1:unk_FFF980D1
  FFF08F12  EFA2              mov.l   r10, r2
  FFF08F14  EF83              mov.l   r8, r3
  FFF08F16  05D71B01          bsr.a   sub_FFF1AAED  ; XREF OUT: 0xFFF1AAED:sub_FFF1AAED
  FFF08F1A  6101              cmp     #0, r1
  FFF08F1C  3ADB01            beq.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
  FFF08F1F  599304            movu.b  4[r9], r3
  FFF08F22  FF218A            add     r8, r10, r1
  FFF08F25  4383              sub     r8, r3
  FFF08F27  754220            mov.l   #20h, r2 ; ' '
  FFF08F2A  7F88              sstr.b
  FFF08F2C  61E6              cmp     #0Eh, r6
  FFF08F2E  2110              bne.b   loc_FFF08F3E  ; XREF OUT: 0xFFF08F3E:loc_FFF08F3E
  FFF08F30  599304            movu.b  4[r9], r3
  FFF08F33  FB125BC30000      mov.l   #byte_C35B, r1  ; XREF OUT: 0x0000C35B:byte_C35B
  FFF08F39  EFA2              mov.l   r10, r2
  FFF08F3B  7F8F              smovf
  FFF08F3D  0A                bra.s   loc_FFF08F47  ; XREF OUT: 0xFFF08F47:loc_FFF08F47
loc_FFF08F3E:
  ; XREF IN: 0xFFF08F2E(Code_Near_Jump)
  FFF08F3E  EC91              mov.l   [r9], r1
  FFF08F40  599304            movu.b  4[r9], r3
  FFF08F43  EFA2              mov.l   r10, r2
  FFF08F45  7F8F              smovf
loc_FFF08F47:
  ; XREF IN: 0xFFF08F02(Code_Near_Jump), 0xFFF08F3D(Code_Near_Jump)
  FFF08F47  F9042800          mov.b   #0, 34h+var_C[sp]
  FFF08F4B  38B301            bra.w   loc_FFF090FE  ; XREF OUT: 0xFFF090FE:loc_FFF090FE
loc_FFF08F4E:
  ; XREF IN: 0xFFF08E0A(Code_Near_Jump)
  FFF08F4E  61F8              cmp     #0Fh, r8
  FFF08F50  3BA701            bne.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
  FFF08F53  6642              mov.l   #4, r2
  FFF08F55  EFA1              mov.l   r10, r1
  FFF08F57  057C1B01          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF08F5B  6101              cmp     #0, r1
  FFF08F5D  3A9A01            beq.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
  FFF08F60  71A805            add     #5, r10, r8
  FFF08F63  6652              mov.l   #5, r2
  FFF08F65  EF81              mov.l   r8, r1
  FFF08F67  056C1B01          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF08F6B  6101              cmp     #0, r1
  FFF08F6D  3A8A01            beq.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
  FFF08F70  71A10B            add     #0Bh, r10, r1
  FFF08F73  6642              mov.l   #4, r2
  FFF08F75  A289              mov.l   r1, 34h+var_8[sp]
  FFF08F77  055C1B01          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF08F7B  6101              cmp     #0, r1
  FFF08F7D  2115              bne.b   loc_FFF08F92  ; XREF OUT: 0xFFF08F92:loc_FFF08F92
  FFF08F7F  AA89              mov.l   34h+var_8[sp], r1
  FFF08F81  FB226581F9FF      mov.l   #(off_FFF98163+2), r2  ; XREF OUT: 0xFFF98165
  FFF08F87  6643              mov.l   #4, r3
  FFF08F89  05722607          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF08F8D  6101              cmp     #0, r1
  FFF08F8F  3B6801            bne.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
loc_FFF08F92:
  ; XREF IN: 0xFFF08F7D(Code_Near_Jump)
  FFF08F92  58A1              movu.b  [r10], r1
  FFF08F94  6617              mov.l   #1, r7
  FFF08F96  05C21901          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF08F9A  660C              mov.l   #0, r12
  FFF08F9C  EF1B              mov.l   r1, r11
  FFF08F9E  75515A            cmp     #5Ah, r1 ; 'Z'
  FFF08FA1  2B04              ble.b   loc_FFF08FA5  ; XREF OUT: 0xFFF08FA5:loc_FFF08FA5
  FFF08FA3  6607              mov.l   #0, r7
loc_FFF08FA5:
  ; XREF IN: 0xFFF08FA1(Code_Near_Jump)
  FFF08FA5  3C0C00            mov.b   #0, 34h+var_28[sp]
  FFF08FA8  C5A0010D          mov.b   1[r10], 34h+var_27[sp]
  FFF08FAC  C5A0020E          mov.b   2[r10], 34h+var_26[sp]
  FFF08FB0  C5A0030F          mov.b   3[r10], 34h+var_25[sp]
  FFF08FB4  71010C            add     #34h+var_28, sp, r1
  FFF08FB7  05DE1901          bsr.a   sub_FFF1A995  ; XREF OUT: 0xFFF1A995:sub_FFF1A995
  FFF08FBB  EF15              mov.l   r1, r5
  FFF08FBD  FD74950A          divu    #0Ah, r5
  FFF08FC1  63A5              mul     #0Ah, r5
  FFF08FC3  EF19              mov.l   r1, r9
  FFF08FC5  4351              sub     r5, r1
  FFF08FC7  1E                bne.s   loc_FFF08FCD  ; XREF OUT: 0xFFF08FCD:loc_FFF08FCD
  FFF08FC8  FD74990A          divu    #0Ah, r9
  FFF08FCC  0B                bra.s   loc_FFF08FCF  ; XREF OUT: 0xFFF08FCF:loc_FFF08FCF
loc_FFF08FCD:
  ; XREF IN: 0xFFF08FC7(Code_Near_Jump)
  FFF08FCD  6607              mov.l   #0, r7
loc_FFF08FCF:
  ; XREF IN: 0xFFF08FCC(Code_Near_Jump)
  FFF08FCF  77095FEA00        cmp     #0EA5Fh, r9
  FFF08FD4  2504              bleu.b  loc_FFF08FD8  ; XREF OUT: 0xFFF08FD8:loc_FFF08FD8
  FFF08FD6  6607              mov.l   #0, r7
loc_FFF08FD8:
  ; XREF IN: 0xFFF08FD4(Code_Near_Jump)
  FFF08FD8  755B5A            cmp     #5Ah, r11 ; 'Z'
  FFF08FDB  1E                bne.s   loc_FFF08FE1  ; XREF OUT: 0xFFF08FE1:loc_FFF08FE1
  FFF08FDC  6109              cmp     #0, r9
  FFF08FDE  13                beq.s   loc_FFF08FE1  ; XREF OUT: 0xFFF08FE1:loc_FFF08FE1
  FFF08FDF  6607              mov.l   #0, r7
loc_FFF08FE1:
  ; XREF IN: 0xFFF08FDB(Code_Near_Jump), 0xFFF08FDE(Code_Near_Jump)
  FFF08FE1  59A404            movu.b  4[r10], r4
  FFF08FE4  A304              mov.l   r4, 34h+var_4[sp]
  FFF08FE6  6114              cmp     #1, r4
  FFF08FE8  2B04              ble.b   loc_FFF08FEC  ; XREF OUT: 0xFFF08FEC:loc_FFF08FEC
  FFF08FEA  6607              mov.l   #0, r7
loc_FFF08FEC:
  ; XREF IN: 0xFFF08FE8(Code_Near_Jump)
  FFF08FEC  710F10            add     #34h+var_24, sp, r15
  FFF08FEF  EF81              mov.l   r8, r1
  FFF08FF1  39F9E3            bsr.w   sub_FFF073EA  ; XREF OUT: 0xFFF073EA:sub_FFF073EA
  FFF08FF4  B405              movu.b  34h+var_24[sp], r5
  FFF08FF6  6115              cmp     #1, r5
  FFF08FF8  12                beq.s   loc_FFF09002  ; XREF OUT: 0xFFF09002:loc_FFF09002
  FFF08FF9  B40D              movu.b  34h+var_23[sp], r5
  FFF08FFB  EF5C              mov.l   r5, r12
  FFF08FFD  7555B4            cmp     #-4Ch, r5
  FFF09000  2B04              ble.b   loc_FFF09004  ; XREF OUT: 0xFFF09004:loc_FFF09004
loc_FFF09002:
  ; XREF IN: 0xFFF08FF8(Code_Near_Jump)
  FFF09002  6607              mov.l   #0, r7
loc_FFF09004:
  ; XREF IN: 0xFFF09000(Code_Near_Jump)
  FFF09004  3C8400            mov.b   #0, 34h+var_20[sp]
  FFF09007  C5A00715          mov.b   7[r10], 34h+var_1F[sp]
  FFF0900B  C5A00816          mov.b   8[r10], 34h+var_1E[sp]
  FFF0900F  C5A00917          mov.b   9[r10], 34h+var_1D[sp]
  FFF09013  710114            add     #34h+var_20, sp, r1
  FFF09016  057F1901          bsr.a   sub_FFF1A995  ; XREF OUT: 0xFFF1A995:sub_FFF1A995
  FFF0901A  EF15              mov.l   r1, r5
  FFF0901C  FD74950A          divu    #0Ah, r5
  FFF09020  63A5              mul     #0Ah, r5
  FFF09022  EF18              mov.l   r1, r8
  FFF09024  4351              sub     r5, r1
  FFF09026  1E                bne.s   loc_FFF0902C  ; XREF OUT: 0xFFF0902C:loc_FFF0902C
  FFF09027  FD74980A          divu    #0Ah, r8
  FFF0902B  0B                bra.s   loc_FFF0902E  ; XREF OUT: 0xFFF0902E:loc_FFF0902E
loc_FFF0902C:
  ; XREF IN: 0xFFF09026(Code_Near_Jump)
  FFF0902C  6607              mov.l   #0, r7
loc_FFF0902E:
  ; XREF IN: 0xFFF0902B(Code_Near_Jump)
  FFF0902E  77085FEA00        cmp     #0EA5Fh, r8
  FFF09033  240F              bgtu.b  loc_FFF09042  ; XREF OUT: 0xFFF09042:loc_FFF09042
  FFF09035  6107              cmp     #0, r7
  FFF09037  200D              beq.b   loc_FFF09044  ; XREF OUT: 0xFFF09044:loc_FFF09044
  FFF09039  5BCC              movu.b  r12, r12
  FFF0903B  755CB4            cmp     #-4Ch, r12
  FFF0903E  1E                bne.s   loc_FFF09044  ; XREF OUT: 0xFFF09044:loc_FFF09044
  FFF0903F  6108              cmp     #0, r8
  FFF09041  13                beq.s   loc_FFF09044  ; XREF OUT: 0xFFF09044:loc_FFF09044
loc_FFF09042:
  ; XREF IN: 0xFFF09033(Code_Near_Jump)
  FFF09042  6607              mov.l   #0, r7
loc_FFF09044:
  ; XREF IN: 0xFFF09037(Code_Near_Jump), 0xFFF0903E(Code_Near_Jump), 0xFFF09041(Code_Near_Jump)
  FFF09044  59AD0A            movu.b  0Ah[r10], r13
  FFF09047  611D              cmp     #1, r13
  FFF09049  2B04              ble.b   loc_FFF0904D  ; XREF OUT: 0xFFF0904D:loc_FFF0904D
  FFF0904B  6607              mov.l   #0, r7
loc_FFF0904D:
  ; XREF IN: 0xFFF09049(Code_Near_Jump)
  FFF0904D  AA89              mov.l   34h+var_8[sp], r1
  FFF0904F  FB226581F9FF      mov.l   #(off_FFF98163+2), r2  ; XREF OUT: 0xFFF98165
  FFF09055  6643              mov.l   #4, r3
  FFF09057  05A42507          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF0905B  6101              cmp     #0, r1
  FFF0905D  19                bne.s   loc_FFF09066  ; XREF OUT: 0xFFF09066:loc_FFF09066
  FFF0905E  FB12FFFFFF7F      mov.l   #7FFFFFFFh, r1
  FFF09064  2E3C              bra.b   loc_FFF090A0  ; XREF OUT: 0xFFF090A0:loc_FFF090A0
loc_FFF09066:
  ; XREF IN: 0xFFF0905D(Code_Near_Jump)
  FFF09066  59A50E            movu.b  0Eh[r10], r5
  FFF09069  6115              cmp     #1, r5
  FFF0906B  2B05              ble.b   loc_FFF09070  ; XREF OUT: 0xFFF09070:loc_FFF09070
  FFF0906D  388A00            bra.w   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
loc_FFF09070:
  ; XREF IN: 0xFFF0906B(Code_Near_Jump)
  FFF09070  C5A00B18          mov.b   0Bh[r10], 34h+var_1C[sp]
  FFF09074  C5A00C19          mov.b   0Ch[r10], 34h+var_1B[sp]
  FFF09078  C5A00D1A          mov.b   0Dh[r10], 34h+var_1A[sp]
  FFF0907C  3C8B00            mov.b   #0, 34h+var_19[sp]
  FFF0907F  710118            add     #34h+var_1C, sp, r1
  FFF09082  05131901          bsr.a   sub_FFF1A995  ; XREF OUT: 0xFFF1A995:sub_FFF1A995
  FFF09086  FD749164          divu    #64h, r1 ; 'd'
  FFF0908A  7701A08601        cmp     #186A0h, r1
  FFF0908F  2468              bgtu.b  loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
  FFF09091  05101804          bsr.a   sub_FFF4A8A1  ; XREF OUT: 0xFFF4A8A1:sub_FFF4A8A1
  FFF09095  59A50E            movu.b  0Eh[r10], r5
  FFF09098  6105              cmp     #0, r5
  FFF0909A  16                beq.s   loc_FFF090A0  ; XREF OUT: 0xFFF090A0:loc_FFF090A0
  FFF0909B  6115              cmp     #1, r5
  FFF0909D  1B                bne.s   loc_FFF090A0  ; XREF OUT: 0xFFF090A0:loc_FFF090A0
  FFF0909E  7E11              neg     r1
loc_FFF090A0:
  ; XREF IN: 0xFFF09064(Code_Near_Jump), 0xFFF0909A(Code_Near_Jump), 0xFFF0909D(Code_Near_Jump)
  FFF090A0  6107              cmp     #0, r7
  FFF090A2  2055              beq.b   loc_FFF090F7  ; XREF OUT: 0xFFF090F7:loc_FFF090F7
  FFF090A4  AB04              mov.l   34h+var_4[sp], r4
  FFF090A6  FD8895            shlr    #8, r9, r5
  FFF090A9  C70B1C            mov.b   r11, 34h+var_18[sp]
  FFF090AC  870D              mov.b   r5, 34h+var_17[sp]
  FFF090AE  C7091E            mov.b   r9, 34h+var_16[sp]
  FFF090B1  75454E            mov.l   #4Eh, r5 ; 'N'
  FFF090B4  6104              cmp     #0, r4
  FFF090B6  1C                bne.s   loc_FFF090BA  ; XREF OUT: 0xFFF090BA:loc_FFF090BA
  FFF090B7  754553            mov.l   #53h, r5 ; 'S'
loc_FFF090BA:
  ; XREF IN: 0xFFF090B6(Code_Near_Jump)
  FFF090BA  878D              mov.b   r5, 34h+var_15[sp]
  FFF090BC  FD8885            shlr    #8, r8, r5
  FFF090BF  C70C20            mov.b   r12, 34h+var_14[sp]
  FFF090C2  C70521            mov.b   r5, 34h+var_13[sp]
  FFF090C5  C70822            mov.b   r8, 34h+var_12[sp]
  FFF090C8  754545            mov.l   #45h, r5 ; 'E'
  FFF090CB  610D              cmp     #0, r13
  FFF090CD  1C                bne.s   loc_FFF090D1  ; XREF OUT: 0xFFF090D1:loc_FFF090D1
  FFF090CE  754557            mov.l   #57h, r5 ; 'W'
loc_FFF090D1:
  ; XREF IN: 0xFFF090CD(Code_Near_Jump)
  FFF090D1  C70523            mov.b   r5, 34h+var_11[sp]
  FFF090D4  A209              mov.l   r1, 34h+var_10[sp]
  FFF090D6  71011C            add     #34h+var_18, sp, r1
  FFF090D9  05353602          bsr.a   sub_FFF2C70E  ; XREF OUT: 0xFFF2C70E:sub_FFF2C70E
  FFF090DD  7541AB            mov.l   #-55h, r1
  FFF090E0  057B3203          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF090E4  F9042800          mov.b   #0, 34h+var_C[sp]
  FFF090E8  6101              cmp     #0, r1
  FFF090EA  2014              beq.b   loc_FFF090FE  ; XREF OUT: 0xFFF090FE:loc_FFF090FE
  FFF090EC  05627F00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF090F0  7541AA            mov.l   #-56h, r1
  FFF090F3  050D3203          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
loc_FFF090F7:
  ; XREF IN: 0xFFF08E0D(Code_Near_Jump), 0xFFF08E14(Code_Near_Jump), 0xFFF08E23(Code_Near_Jump), 0xFFF08E2C(Code_Near_Jump), 0xFFF08E37(Code_Near_Jump), 0xFFF08E6A(Code_Near_Jump), 0xFFF08E7F(Code_Near_Jump), 0xFFF08E9B(Code_Near_Jump), ... (+12)
  FFF090F7  590528            movu.b  34h+var_C[sp], r5
  FFF090FA  6105              cmp     #0, r5
  FFF090FC  211B              bne.b   loc_FFF09117  ; XREF OUT: 0xFFF09117:loc_FFF09117
loc_FFF090FE:
  ; XREF IN: 0xFFF08E94(Code_Near_Jump), 0xFFF08F4B(Code_Near_Jump), 0xFFF090EA(Code_Near_Jump)
  FFF090FE  5B66              movu.b  r6, r6
  FFF09100  EF61              mov.l   r6, r1
  FFF09102  05183F02          bsr.a   sub_FFF2D01A  ; XREF OUT: 0xFFF2D01A:sub_FFF2D01A
  FFF09106  EF61              mov.l   r6, r1
  FFF09108  05504E02          bsr.a   sub_FFF2DF58  ; XREF OUT: 0xFFF2DF58:sub_FFF2DF58
  FFF0910C  6101              cmp     #0, r1
  FFF0910E  11                beq.s   loc_FFF09117  ; XREF OUT: 0xFFF09117:loc_FFF09117
  FFF0910F  053F7F00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF09113  055C2E03          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF09117:
  ; XREF IN: 0xFFF090FC(Code_Near_Jump), 0xFFF0910E(Code_Near_Jump)
  FFF09117  590128            movu.b  34h+var_C[sp], r1
  FFF0911A  3F6D15            rtsd    #54h, r6-r13
