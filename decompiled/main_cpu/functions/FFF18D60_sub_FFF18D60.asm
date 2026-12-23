; ============================================================================
; Function: sub_FFF18D60
; Address:  0xFFF18D60 - 0xFFF18F4B (size=491 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF28D6D (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F0E (sub_FFF28ED0) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
;   -> 0xFFF43A56 (sub_FFF43A56) [Code_Near_Call]
;   -> 0xFFF18CB1 (sub_FFF18CB1) [Code_Near_Call]
;   -> 0xFFF18BBE (sub_FFF18BBE) [Code_Near_Call]
;   -> 0xFFF407CE (sub_FFF407CE) [Code_Near_Call]
;   -> 0xFFF407D2 (sub_FFF407D2) [Code_Near_Call]
;   -> 0xFFF18C80 (sub_FFF18C80) [Code_Near_Call]
;   -> 0xFFF18C84 (sub_FFF18C84) [Code_Near_Call]
;   -> 0xFFF19861 (sub_FFF19861) [Code_Near_Call]
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF138AF (sub_FFF138AF) [Code_Near_Call]
; ============================================================================

sub_FFF18D60:
  ; XREF IN: 0xFFF28D6D(Code_Near_Call), 0xFFF28F0E(Code_Near_Call)
  FFF18D60  6E67              pushm   r6-r7
  FFF18D62  7100EC            add     #-14h, sp, sp
  FFF18D65  FB52ACD50000      mov.l   #byte_D5AC, r5  ; XREF OUT: 0x0000D5AC:byte_D5AC
  FFF18D6B  6607              mov.l   #0, r7
  FFF18D6D  F452              btst    #2, [r5].b
  FFF18D6F  201F              beq.b   loc_FFF18D8E  ; XREF OUT: 0xFFF18D8E:loc_FFF18D8E
  FFF18D71  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF18D77  B05C              movu.b  1[r5], r4
  FFF18D79  EF45              mov.l   r4, r5
  FFF18D7B  64F5              and     #0Fh, r5
  FFF18D7D  6125              cmp     #2, r5
  FFF18D7F  200F              beq.b   loc_FFF18D8E  ; XREF OUT: 0xFFF18D8E:loc_FFF18D8E
  FFF18D81  EF45              mov.l   r4, r5
  FFF18D83  64F5              and     #0Fh, r5
  FFF18D85  6135              cmp     #3, r5
  FFF18D87  17                beq.s   loc_FFF18D8E  ; XREF OUT: 0xFFF18D8E:loc_FFF18D8E
  FFF18D88  64F4              and     #0Fh, r4
  FFF18D8A  6194              cmp     #9, r4
  FFF18D8C  213C              bne.b   loc_FFF18DC8  ; XREF OUT: 0xFFF18DC8:loc_FFF18DC8
loc_FFF18D8E:
  ; XREF IN: 0xFFF18D6F(Code_Near_Jump), 0xFFF18D7F(Code_Near_Jump), 0xFFF18D87(Code_Near_Jump)
  FFF18D8E  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF18D94  F455              btst    #5, [r5].b
  FFF18D96  2132              bne.b   loc_FFF18DC8  ; XREF OUT: 0xFFF18DC8:loc_FFF18DC8
  FFF18D98  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF18D9E  F456              btst    #6, [r5].b
  FFF18DA0  2128              bne.b   loc_FFF18DC8  ; XREF OUT: 0xFFF18DC8:loc_FFF18DC8
  FFF18DA2  FB527EDA0000      mov.l   #byte_DA7E, r5  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF18DA8  F55201            btst    #2, 1[r5].b
  FFF18DAB  200F              beq.b   loc_FFF18DBA  ; XREF OUT: 0xFFF18DBA:loc_FFF18DBA
  FFF18DAD  FB1213C30000      mov.l   #byte_C313, r1  ; XREF OUT: 0x0000C313:byte_C313
  FFF18DB3  5915E4            movu.b  0E4h[r1], r5
  FFF18DB6  6105              cmp     #0, r5
  FFF18DB8  2110              bne.b   loc_FFF18DC8  ; XREF OUT: 0xFFF18DC8:loc_FFF18DC8
loc_FFF18DBA:
  ; XREF IN: 0xFFF18DAB(Code_Near_Jump)
  FFF18DBA  0575F904          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF18DBE  6101              cmp     #0, r1
  FFF18DC0  12                beq.s   loc_FFF18DCA  ; XREF OUT: 0xFFF18DCA:loc_FFF18DCA
  FFF18DC1  051DB802          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF18DC5  6101              cmp     #0, r1
  FFF18DC7  13                beq.s   loc_FFF18DCA  ; XREF OUT: 0xFFF18DCA:loc_FFF18DCA
loc_FFF18DC8:
  ; XREF IN: 0xFFF18D8C(Code_Near_Jump), 0xFFF18D96(Code_Near_Jump), 0xFFF18DA0(Code_Near_Jump), 0xFFF18DB8(Code_Near_Jump)
  FFF18DC8  6617              mov.l   #1, r7
loc_FFF18DCA:
  ; XREF IN: 0xFFF18DC0(Code_Near_Jump), 0xFFF18DC7(Code_Near_Jump)
  FFF18DCA  FB5218D60000      mov.l   #byte_D618, r5  ; XREF OUT: 0x0000D618:byte_D618
  FFF18DD0  F05E              bclr    #6, [r5].b
  FFF18DD2  0584AC02          bsr.a   sub_FFF43A56  ; XREF OUT: 0xFFF43A56:sub_FFF43A56
  FFF18DD6  6181              cmp     #8, r1
  FFF18DD8  2119              bne.b   loc_FFF18DF1  ; XREF OUT: 0xFFF18DF1:loc_FFF18DF1
  FFF18DDA  EF02              mov.l   sp, r2
  FFF18DDC  710104            add     #14h+var_10, sp, r1
  FFF18DDF  39D2FE            bsr.w   sub_FFF18CB1  ; XREF OUT: 0xFFF18CB1:sub_FFF18CB1
  FFF18DE2  F50004            btst    #0, 14h+var_10[sp].b
  FFF18DE5  FCFD0208          bmgeu   #7, 14h+var_C[sp].b
  FFF18DE9  F400              btst    #0, [sp].b
  FFF18DEB  FCF90208          bmgeu   #6, 14h+var_C[sp].b
  FFF18DEF  2E4D              bra.b   loc_FFF18E3C  ; XREF OUT: 0xFFF18E3C:loc_FFF18E3C
loc_FFF18DF1:
  ; XREF IN: 0xFFF18DD8(Code_Near_Jump)
  FFF18DF1  39CDFD            bsr.w   sub_FFF18BBE  ; XREF OUT: 0xFFF18BBE:sub_FFF18BBE
  FFF18DF4  6101              cmp     #0, r1
  FFF18DF6  16                beq.s   loc_FFF18DFC  ; XREF OUT: 0xFFF18DFC:loc_FFF18DFC
  FFF18DF7  F10708            bset    #7, 14h+var_C[sp].b
  FFF18DFA  2E38              bra.b   loc_FFF18E32  ; XREF OUT: 0xFFF18E32:loc_FFF18E32
loc_FFF18DFC:
  ; XREF IN: 0xFFF18DF6(Code_Near_Jump)
  FFF18DFC  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF18E02  5845              movu.b  [r4], r5
  FFF18E04  6105              cmp     #0, r5
  FFF18E06  2030              beq.b   loc_FFF18E36  ; XREF OUT: 0xFFF18E36:loc_FFF18E36
  FFF18E08  FB4234BF0000      mov.l   #byte_BF34, r4  ; XREF OUT: 0x0000BF34:byte_BF34
  FFF18E0E  5845              movu.b  [r4], r5
  FFF18E10  F10708            bset    #7, 14h+var_C[sp].b
  FFF18E13  6105              cmp     #0, r5
  FFF18E15  211D              bne.b   loc_FFF18E32  ; XREF OUT: 0xFFF18E32:loc_FFF18E32
  FFF18E17  05B77902          bsr.a   sub_FFF407CE  ; XREF OUT: 0xFFF407CE:sub_FFF407CE
  FFF18E1B  6101              cmp     #0, r1
  FFF18E1D  11                beq.s   loc_FFF18E26  ; XREF OUT: 0xFFF18E26:loc_FFF18E26
  FFF18E1E  05B47902          bsr.a   sub_FFF407D2  ; XREF OUT: 0xFFF407D2:sub_FFF407D2
  FFF18E22  6101              cmp     #0, r1
  FFF18E24  2015              beq.b   loc_FFF18E39  ; XREF OUT: 0xFFF18E39:loc_FFF18E39
loc_FFF18E26:
  ; XREF IN: 0xFFF18E1D(Code_Near_Jump)
  FFF18E26  395AFE            bsr.w   sub_FFF18C80  ; XREF OUT: 0xFFF18C80:sub_FFF18C80
  FFF18E29  6101              cmp     #0, r1
  FFF18E2B  17                beq.s   loc_FFF18E32  ; XREF OUT: 0xFFF18E32:loc_FFF18E32
  FFF18E2C  3958FE            bsr.w   sub_FFF18C84  ; XREF OUT: 0xFFF18C84:sub_FFF18C84
  FFF18E2F  6101              cmp     #0, r1
  FFF18E31  10                beq.s   loc_FFF18E39  ; XREF OUT: 0xFFF18E39:loc_FFF18E39
loc_FFF18E32:
  ; XREF IN: 0xFFF18DFA(Code_Near_Jump), 0xFFF18E15(Code_Near_Jump), 0xFFF18E2B(Code_Near_Jump)
  FFF18E32  F10E08            bclr    #6, 14h+var_C[sp].b
  FFF18E35  0F                bra.s   loc_FFF18E3C  ; XREF OUT: 0xFFF18E3C:loc_FFF18E3C
loc_FFF18E36:
  ; XREF IN: 0xFFF18E06(Code_Near_Jump)
  FFF18E36  F10F08            bclr    #7, 14h+var_C[sp].b
loc_FFF18E39:
  ; XREF IN: 0xFFF18E24(Code_Near_Jump), 0xFFF18E31(Code_Near_Jump)
  FFF18E39  F10608            bset    #6, 14h+var_C[sp].b
loc_FFF18E3C:
  ; XREF IN: 0xFFF18DEF(Code_Near_Jump), 0xFFF18E35(Code_Near_Jump)
  FFF18E3C  F50608            btst    #6, 14h+var_C[sp].b
  FFF18E3F  FCDB50            sceq.l  r5
  FFF18E42  FB42B1D50000      mov.l   #byte_D5B1, r4  ; XREF OUT: 0x0000D5B1:byte_D5B1
  FFF18E48  C345              mov.b   r5, [r4]
  FFF18E4A  FB42B4D50000      mov.l   #byte_D5B4, r4  ; XREF OUT: 0x0000D5B4:byte_D5B4
  FFF18E50  5845              movu.b  [r4], r5
  FFF18E52  6105              cmp     #0, r5
  FFF18E54  14                beq.s   loc_FFF18E58  ; XREF OUT: 0xFFF18E58:loc_FFF18E58
  FFF18E55  F10608            bset    #6, 14h+var_C[sp].b
loc_FFF18E58:
  ; XREF IN: 0xFFF18E54(Code_Near_Jump)
  FFF18E58  39090A            bsr.w   sub_FFF19861  ; XREF OUT: 0xFFF19861:sub_FFF19861
  FFF18E5B  6101              cmp     #0, r1
  FFF18E5D  14                beq.s   loc_FFF18E61  ; XREF OUT: 0xFFF18E61:loc_FFF18E61
  FFF18E5E  F10608            bset    #6, 14h+var_C[sp].b
loc_FFF18E61:
  ; XREF IN: 0xFFF18E5D(Code_Near_Jump)
  FFF18E61  6611              mov.l   #1, r1
  FFF18E63  05C7A902          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF18E67  6101              cmp     #0, r1
  FFF18E69  2013              beq.b   loc_FFF18E7C  ; XREF OUT: 0xFFF18E7C:loc_FFF18E7C
  FFF18E6B  FB4234BF0000      mov.l   #byte_BF34, r4  ; XREF OUT: 0x0000BF34:byte_BF34
  FFF18E71  5845              movu.b  [r4], r5
  FFF18E73  6105              cmp     #0, r5
  FFF18E75  1F                bne.s   loc_FFF18E7C  ; XREF OUT: 0xFFF18E7C:loc_FFF18E7C
  FFF18E76  F10F08            bclr    #7, 14h+var_C[sp].b
  FFF18E79  F10608            bset    #6, 14h+var_C[sp].b
loc_FFF18E7C:
  ; XREF IN: 0xFFF18E69(Code_Near_Jump), 0xFFF18E75(Code_Near_Jump)
  FFF18E7C  F50608            btst    #6, 14h+var_C[sp].b
  FFF18E7F  FCDB52            scgeu.l r5
  FFF18E82  6105              cmp     #0, r5
  FFF18E84  FCDB10            sceq.l  r1
  FFF18E87  EF56              mov.l   r5, r6
  FFF18E89  0526AAFF          bsr.a   sub_FFF138AF  ; XREF OUT: 0xFFF138AF:sub_FFF138AF
  FFF18E8D  F50708            btst    #7, 14h+var_C[sp].b
  FFF18E90  FCDB52            scgeu.l r5
  FFF18E93  FB428C070000      mov.l   #byte_78C, r4  ; XREF OUT: 0x0000078C:byte_78C
  FFF18E99  EF52              mov.l   r5, r2
  FFF18E9B  7C05              btst    #0, r5
  FFF18E9D  FCE94201          bmgeu   #2, 1[r4].b
  FFF18EA1  7C05              btst    #0, r5
  FFF18EA3  FCF14201          bmgeu   #4, 1[r4].b
  FFF18EA7  FB5E06C008        mov.l   #byte_8C006, r5  ; XREF OUT: 0x0008C006:byte_8C006
  FFF18EAC  F55220            btst    #2, 20h[r5].b
  FFF18EAF  2053              beq.b   loc_FFF18F02  ; XREF OUT: 0xFFF18F02:loc_FFF18F02
  FFF18EB1  FB1213C30000      mov.l   #byte_C313, r1  ; XREF OUT: 0x0000C313:byte_C313
  FFF18EB7  B01D              movu.b  1[r1], r5
  FFF18EB9  6105              cmp     #0, r5
  FFF18EBB  15                beq.s   loc_FFF18EC0  ; XREF OUT: 0xFFF18EC0:loc_FFF18EC0
  FFF18EBC  F043              bset    #3, [r4].b
  FFF18EBE  2E46              bra.b   loc_FFF18F04  ; XREF OUT: 0xFFF18F04:loc_FFF18F04
loc_FFF18EC0:
  ; XREF IN: 0xFFF18EBB(Code_Near_Jump)
  FFF18EC0  EF65              mov.l   r6, r5
  FFF18EC2  6107              cmp     #0, r7
  FFF18EC4  11                beq.s   loc_FFF18ECD  ; XREF OUT: 0xFFF18ECD:loc_FFF18ECD
  FFF18EC5  FB32C9B10000      mov.l   #byte_B1C9, r3  ; XREF OUT: 0x0000B1C9:byte_B1C9
  FFF18ECB  5835              movu.b  [r3], r5
loc_FFF18ECD:
  ; XREF IN: 0xFFF18EC4(Code_Near_Jump)
  FFF18ECD  5813              movu.b  [r1], r3
  FFF18ECF  6103              cmp     #0, r3
  FFF18ED1  2010              beq.b   loc_FFF18EE1  ; XREF OUT: 0xFFF18EE1:loc_FFF18EE1
  FFF18ED3  5B55              movu.b  r5, r5
  FFF18ED5  6105              cmp     #0, r5
  FFF18ED7  FCDB50            sceq.l  r5
  FFF18EDA  7C05              btst    #0, r5
  FFF18EDC  FCEC42            bmgeu   #3, [r4].b
  FFF18EDF  2E25              bra.b   loc_FFF18F04  ; XREF OUT: 0xFFF18F04:loc_FFF18F04
loc_FFF18EE1:
  ; XREF IN: 0xFFF18ED1(Code_Near_Jump)
  FFF18EE1  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF18EE7  6613              mov.l   #1, r3
  FFF18EE9  F457              btst    #7, [r5].b
  FFF18EEB  210F              bne.b   loc_FFF18EFA  ; XREF OUT: 0xFFF18EFA:loc_FFF18EFA
  FFF18EED  6107              cmp     #0, r7
  FFF18EEF  210D              bne.b   loc_FFF18EFC  ; XREF OUT: 0xFFF18EFC:loc_FFF18EFC
  FFF18EF1  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF18EF7  F457              btst    #7, [r5].b
  FFF18EF9  13                beq.s   loc_FFF18EFC  ; XREF OUT: 0xFFF18EFC:loc_FFF18EFC
loc_FFF18EFA:
  ; XREF IN: 0xFFF18EEB(Code_Near_Jump)
  FFF18EFA  6603              mov.l   #0, r3
loc_FFF18EFC:
  ; XREF IN: 0xFFF18EEF(Code_Near_Jump), 0xFFF18EF9(Code_Near_Jump)
  FFF18EFC  7C03              btst    #0, r3
  FFF18EFE  FCEC42            bmgeu   #3, [r4].b
  FFF18F01  0B                bra.s   loc_FFF18F04  ; XREF OUT: 0xFFF18F04:loc_FFF18F04
loc_FFF18F02:
  ; XREF IN: 0xFFF18EAF(Code_Near_Jump)
  FFF18F02  F04B              bclr    #3, [r4].b
loc_FFF18F04:
  ; XREF IN: 0xFFF18EBE(Code_Near_Jump), 0xFFF18EDF(Code_Near_Jump), 0xFFF18F01(Code_Near_Jump)
  FFF18F04  FB4246AA0000      mov.l   #byte_AA46, r4  ; XREF OUT: 0x0000AA46:byte_AA46
  FFF18F0A  5845              movu.b  [r4], r5
  FFF18F0C  FB12F2B10000      mov.l   #byte_B1F2, r1  ; XREF OUT: 0x0000B1F2:byte_B1F2
  FFF18F12  C4100C            mov.b   [r1], 14h+var_8[sp]
  FFF18F15  6603              mov.l   #0, r3
  FFF18F17  6105              cmp     #0, r5
  FFF18F19  200E              beq.b   loc_FFF18F27  ; XREF OUT: 0xFFF18F27:loc_FFF18F27
  FFF18F1B  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF18F21  594524            movu.b  24h[r4], r5
  FFF18F24  6105              cmp     #0, r5
  FFF18F26  16                beq.s   loc_FFF18F2C  ; XREF OUT: 0xFFF18F2C:loc_FFF18F2C
loc_FFF18F27:
  ; XREF IN: 0xFFF18F19(Code_Near_Jump)
  FFF18F27  6102              cmp     #0, r2
  FFF18F29  13                beq.s   loc_FFF18F2C  ; XREF OUT: 0xFFF18F2C:loc_FFF18F2C
  FFF18F2A  6613              mov.l   #1, r3
loc_FFF18F2C:
  ; XREF IN: 0xFFF18F26(Code_Near_Jump), 0xFFF18F29(Code_Near_Jump)
  FFF18F2C  E5000304          mov.l   14h+var_8[sp], 14h+var_4[sp]
  FFF18F30  B304              movu.b  14h+var_8[sp], r4
  FFF18F32  7C03              btst    #0, r3
  FFF18F34  FCF50210          bmgeu   #5, 14h+var_4[sp].b
  FFF18F38  450410            cmp     14h+var_4[sp], r4
  FFF18F3B  200D              beq.b   loc_FFF18F48  ; XREF OUT: 0xFFF18F48:loc_FFF18F48
  FFF18F3D  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF18F43  F054              bset    #4, [r5].b
  FFF18F45  C10110            mov.b   14h+var_4[sp], [r1]
loc_FFF18F48:
  ; XREF IN: 0xFFF18F3B(Code_Near_Jump)
  FFF18F48  3F6707            rtsd    #1Ch, r6-r7
