; ============================================================================
; Function: sub_FFF1705B
; Address:  0xFFF1705B - 0xFFF17212 (size=439 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF16A63 (sub_FFF16A45) [Code_Near_Call]
;   <- 0xFFF16A76 (sub_FFF16A45) [Code_Near_Call]
;   <- 0xFFF16A89 (sub_FFF16A45) [Code_Near_Call]
;   <- 0xFFF16EE9 (sub_FFF16EA9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1700E (sub_FFF1700E) [Code_Near_Call]
; ============================================================================

sub_FFF1705B:
  ; XREF IN: 0xFFF16A63(Code_Near_Call), 0xFFF16A76(Code_Near_Call), 0xFFF16A89(Code_Near_Call), 0xFFF16EE9(Code_Near_Call)
  FFF1705B  6E69              pushm   r6-r9
  FFF1705D  6040              sub     #4, sp
  FFF1705F  5B16              movu.b  r1, r6
  FFF17061  FB4248060000      mov.l   #byte_648, r4  ; XREF OUT: 0x00000648:byte_648
  FFF17067  EC48              mov.l   [r4], r8
  FFF17069  6609              mov.l   #0, r9
  FFF1706B  39A3FF            bsr.w   sub_FFF1700E  ; XREF OUT: 0xFFF1700E:sub_FFF1700E
  FFF1706E  6106              cmp     #0, r6
  FFF17070  1E                bne.s   loc_FFF17076  ; XREF OUT: 0xFFF17076:loc_FFF17076
  FFF17071  6101              cmp     #0, r1
  FFF17073  3A9A01            beq.w   loc_FFF1720D  ; XREF OUT: 0xFFF1720D:loc_FFF1720D
loc_FFF17076:
  ; XREF IN: 0xFFF17070(Code_Near_Jump)
  FFF17076  FB4248060000      mov.l   #byte_648, r4  ; XREF OUT: 0x00000648:byte_648
  FFF1707C  B24D              movu.b  9[r4], r5
  FFF1707E  6619              mov.l   #1, r9
  FFF17080  EF17              mov.l   r1, r7
  FFF17082  6135              cmp     #3, r5
  FFF17084  3BB700            bne.w   loc_FFF1713B  ; XREF OUT: 0xFFF1713B:loc_FFF1713B
  FFF17087  E080              mov.l   [r8], 4+var_4[sp]
  FFF17089  6107              cmp     #0, r7
  FFF1708B  1C                bne.s   loc_FFF1708F  ; XREF OUT: 0xFFF1708F:loc_FFF1708F
  FFF1708C  3C0300            mov.b   #0, 4+var_1[sp]
loc_FFF1708F:
  ; XREF IN: 0xFFF1708B(Code_Near_Jump)
  FFF1708F  6634              mov.l   #3, r4
  FFF17091  0F                bra.s   loc_FFF17098  ; XREF OUT: 0xFFF17098:loc_FFF17098
loc_FFF17092:
  ; XREF IN: 0xFFF170A0(Code_Near_Jump)
  FFF17092  6104              cmp     #0, r4
  FFF17094  200E              beq.b   loc_FFF170A2  ; XREF OUT: 0xFFF170A2:loc_FFF170A2
  FFF17096  6014              sub     #1, r4
loc_FFF17098:
  ; XREF IN: 0xFFF17091(Code_Near_Jump)
  FFF17098  5B44              movu.b  r4, r4
  FFF1709A  FEC405            movu.b  [r4, sp], r5
  FFF1709D  755520            cmp     #20h, r5 ; ' '
  FFF170A0  20F2              beq.b   loc_FFF17092  ; XREF OUT: 0xFFF17092:loc_FFF17092
loc_FFF170A2:
  ; XREF IN: 0xFFF17094(Code_Near_Jump)
  FFF170A2  6134              cmp     #3, r4
  FFF170A4  211E              bne.b   loc_FFF170C2  ; XREF OUT: 0xFFF170C2:loc_FFF170C2
  FFF170A6  5805              movu.b  4+var_4[sp], r5
  FFF170A8  755520            cmp     #20h, r5 ; ' '
  FFF170AB  2026              beq.b   loc_FFF170D1  ; XREF OUT: 0xFFF170D1:loc_FFF170D1
  FFF170AD  6105              cmp     #0, r5
  FFF170AF  2022              beq.b   loc_FFF170D1  ; XREF OUT: 0xFFF170D1:loc_FFF170D1
  FFF170B1  755520            cmp     #20h, r5 ; ' '
  FFF170B4  206B              beq.b   loc_FFF1711F  ; XREF OUT: 0xFFF1711F:loc_FFF1711F
  FFF170B6  B00D              movu.b  4+var_3[sp], r5
  FFF170B8  755520            cmp     #20h, r5 ; ' '
  FFF170BB  2127              bne.b   loc_FFF170E2  ; XREF OUT: 0xFFF170E2:loc_FFF170E2
  FFF170BD  3C0100            mov.b   #0, 4+var_3[sp]
  FFF170C0  2E22              bra.b   loc_FFF170E2  ; XREF OUT: 0xFFF170E2:loc_FFF170E2
loc_FFF170C2:
  ; XREF IN: 0xFFF170A4(Code_Near_Jump)
  FFF170C2  6124              cmp     #2, r4
  FFF170C4  212A              bne.b   loc_FFF170EE  ; XREF OUT: 0xFFF170EE:loc_FFF170EE
  FFF170C6  C5000203          mov.b   4+var_2[sp], 4+var_1[sp]
  FFF170CA  C5000102          mov.b   4+var_3[sp], 4+var_2[sp]
  FFF170CE  C40001            mov.b   4+var_4[sp], 4+var_3[sp]
loc_FFF170D1:
  ; XREF IN: 0xFFF170AB(Code_Near_Jump), 0xFFF170AF(Code_Near_Jump)
  FFF170D1  F80420            mov.b   #20h, 4+var_4[sp] ; ' '
  FFF170D4  B00D              movu.b  4+var_3[sp], r5
  FFF170D6  755520            cmp     #20h, r5 ; ' '
  FFF170D9  14                beq.s   loc_FFF170DD  ; XREF OUT: 0xFFF170DD:loc_FFF170DD
  FFF170DA  6105              cmp     #0, r5
  FFF170DC  1E                bne.s   loc_FFF170E2  ; XREF OUT: 0xFFF170E2:loc_FFF170E2
loc_FFF170DD:
  ; XREF IN: 0xFFF170D9(Code_Near_Jump)
  FFF170DD  3C0120            mov.b   #20h, 4+var_3[sp] ; ' '
  FFF170E0  2E1D              bra.b   loc_FFF170FD  ; XREF OUT: 0xFFF170FD:loc_FFF170FD
loc_FFF170E2:
  ; XREF IN: 0xFFF170BB(Code_Near_Jump), 0xFFF170C0(Code_Near_Jump), 0xFFF170DC(Code_Near_Jump)
  FFF170E2  B085              movu.b  4+var_2[sp], r5
  FFF170E4  755520            cmp     #20h, r5 ; ' '
  FFF170E7  211E              bne.b   loc_FFF17105  ; XREF OUT: 0xFFF17105:loc_FFF17105
  FFF170E9  3C0200            mov.b   #0, 4+var_2[sp]
  FFF170EC  2E19              bra.b   loc_FFF17105  ; XREF OUT: 0xFFF17105:loc_FFF17105
loc_FFF170EE:
  ; XREF IN: 0xFFF170C4(Code_Near_Jump)
  FFF170EE  6114              cmp     #1, r4
  FFF170F0  2121              bne.b   loc_FFF17111  ; XREF OUT: 0xFFF17111:loc_FFF17111
  FFF170F2  C5000103          mov.b   4+var_3[sp], 4+var_1[sp]
  FFF170F6  C40002            mov.b   4+var_4[sp], 4+var_2[sp]
  FFF170F9  F8092020          mov.w   #2020h, 4+var_4[sp]
loc_FFF170FD:
  ; XREF IN: 0xFFF170E0(Code_Near_Jump)
  FFF170FD  B085              movu.b  4+var_2[sp], r5
  FFF170FF  6105              cmp     #0, r5
  FFF17101  1C                bne.s   loc_FFF17105  ; XREF OUT: 0xFFF17105:loc_FFF17105
  FFF17102  3C0220            mov.b   #20h, 4+var_2[sp] ; ' '
loc_FFF17105:
  ; XREF IN: 0xFFF170E7(Code_Near_Jump), 0xFFF170EC(Code_Near_Jump), 0xFFF17101(Code_Near_Jump)
  FFF17105  B08D              movu.b  4+var_1[sp], r5
  FFF17107  755520            cmp     #20h, r5 ; ' '
  FFF1710A  2115              bne.b   loc_FFF1711F  ; XREF OUT: 0xFFF1711F:loc_FFF1711F
  FFF1710C  3C0300            mov.b   #0, 4+var_1[sp]
  FFF1710F  2E10              bra.b   loc_FFF1711F  ; XREF OUT: 0xFFF1711F:loc_FFF1711F
loc_FFF17111:
  ; XREF IN: 0xFFF170F0(Code_Near_Jump)
  FFF17111  6104              cmp     #0, r4
  FFF17113  210C              bne.b   loc_FFF1711F  ; XREF OUT: 0xFFF1711F:loc_FFF1711F
  FFF17115  C40003            mov.b   4+var_4[sp], 4+var_1[sp]
  FFF17118  3C0220            mov.b   #20h, 4+var_2[sp] ; ' '
  FFF1711B  F8092020          mov.w   #2020h, 4+var_4[sp]
loc_FFF1711F:
  ; XREF IN: 0xFFF170B4(Code_Near_Jump), 0xFFF1710A(Code_Near_Jump), 0xFFF1710F(Code_Near_Jump), 0xFFF17113(Code_Near_Jump)
  FFF1711F  6126              cmp     #2, r6
  FFF17121  2115              bne.b   loc_FFF17136  ; XREF OUT: 0xFFF17136:loc_FFF17136
  FFF17123  6643              mov.l   #4, r3
  FFF17125  EF04              mov.l   sp, r4
loc_FFF17127:
  ; XREF IN: 0xFFF17134(Code_Near_Jump)
  FFF17127  5845              movu.b  [r4], r5
  FFF17129  755520            cmp     #20h, r5 ; ' '
  FFF1712C  1C                bne.s   loc_FFF17130  ; XREF OUT: 0xFFF17130:loc_FFF17130
  FFF1712D  F84400            mov.b   #0, [r4]
loc_FFF17130:
  ; XREF IN: 0xFFF1712C(Code_Near_Jump)
  FFF17130  6214              add     #1, r4
  FFF17132  6013              sub     #1, r3
  FFF17134  21F3              bne.b   loc_FFF17127  ; XREF OUT: 0xFFF17127:loc_FFF17127
loc_FFF17136:
  ; XREF IN: 0xFFF17121(Code_Near_Jump)
  FFF17136  E008              mov.l   4+var_4[sp], [r8]
  FFF17138  38D500            bra.w   loc_FFF1720D  ; XREF OUT: 0xFFF1720D:loc_FFF1720D
loc_FFF1713B:
  ; XREF IN: 0xFFF17084(Code_Near_Jump)
  FFF1713B  6125              cmp     #2, r5
  FFF1713D  2505              bleu.b  loc_FFF17142  ; XREF OUT: 0xFFF17142:loc_FFF17142
  FFF1713F  388800            bra.w   loc_FFF171C7  ; XREF OUT: 0xFFF171C7:loc_FFF171C7
loc_FFF17142:
  ; XREF IN: 0xFFF1713D(Code_Near_Jump)
  FFF17142  EF01              mov.l   sp, r1
  FFF17144  6633              mov.l   #3, r3
  FFF17146  EF82              mov.l   r8, r2
  FFF17148  7F8F              smovf
  FFF1714A  6107              cmp     #0, r7
  FFF1714C  1C                bne.s   loc_FFF17150  ; XREF OUT: 0xFFF17150:loc_FFF17150
  FFF1714D  3C0200            mov.b   #0, 4+var_2[sp]
loc_FFF17150:
  ; XREF IN: 0xFFF1714C(Code_Near_Jump)
  FFF17150  6624              mov.l   #2, r4
  FFF17152  0F                bra.s   loc_FFF17159  ; XREF OUT: 0xFFF17159:loc_FFF17159
loc_FFF17153:
  ; XREF IN: 0xFFF17161(Code_Near_Jump)
  FFF17153  6104              cmp     #0, r4
  FFF17155  200E              beq.b   loc_FFF17163  ; XREF OUT: 0xFFF17163:loc_FFF17163
  FFF17157  6014              sub     #1, r4
loc_FFF17159:
  ; XREF IN: 0xFFF17152(Code_Near_Jump)
  FFF17159  5B44              movu.b  r4, r4
  FFF1715B  FEC405            movu.b  [r4, sp], r5
  FFF1715E  755520            cmp     #20h, r5 ; ' '
  FFF17161  20F2              beq.b   loc_FFF17153  ; XREF OUT: 0xFFF17153:loc_FFF17153
loc_FFF17163:
  ; XREF IN: 0xFFF17155(Code_Near_Jump)
  FFF17163  6124              cmp     #2, r4
  FFF17165  211E              bne.b   loc_FFF17183  ; XREF OUT: 0xFFF17183:loc_FFF17183
  FFF17167  5805              movu.b  4+var_4[sp], r5
  FFF17169  6105              cmp     #0, r5
  FFF1716B  2023              beq.b   loc_FFF1718E  ; XREF OUT: 0xFFF1718E:loc_FFF1718E
  FFF1716D  755520            cmp     #20h, r5 ; ' '
  FFF17170  2021              beq.b   loc_FFF17191  ; XREF OUT: 0xFFF17191:loc_FFF17191
  FFF17172  755520            cmp     #20h, r5 ; ' '
  FFF17175  2031              beq.b   loc_FFF171A6  ; XREF OUT: 0xFFF171A6:loc_FFF171A6
  FFF17177  B00D              movu.b  4+var_3[sp], r5
  FFF17179  755520            cmp     #20h, r5 ; ' '
  FFF1717C  212A              bne.b   loc_FFF171A6  ; XREF OUT: 0xFFF171A6:loc_FFF171A6
  FFF1717E  3C0100            mov.b   #0, 4+var_3[sp]
  FFF17181  2E25              bra.b   loc_FFF171A6  ; XREF OUT: 0xFFF171A6:loc_FFF171A6
loc_FFF17183:
  ; XREF IN: 0xFFF17165(Code_Near_Jump)
  FFF17183  6114              cmp     #1, r4
  FFF17185  2117              bne.b   loc_FFF1719C  ; XREF OUT: 0xFFF1719C:loc_FFF1719C
  FFF17187  C5000102          mov.b   4+var_3[sp], 4+var_2[sp]
  FFF1718B  C40001            mov.b   4+var_4[sp], 4+var_3[sp]
loc_FFF1718E:
  ; XREF IN: 0xFFF1716B(Code_Near_Jump)
  FFF1718E  F80420            mov.b   #20h, 4+var_4[sp] ; ' '
loc_FFF17191:
  ; XREF IN: 0xFFF17170(Code_Near_Jump)
  FFF17191  B00D              movu.b  4+var_3[sp], r5
  FFF17193  6105              cmp     #0, r5
  FFF17195  2111              bne.b   loc_FFF171A6  ; XREF OUT: 0xFFF171A6:loc_FFF171A6
  FFF17197  3C0120            mov.b   #20h, 4+var_3[sp] ; ' '
  FFF1719A  2E0C              bra.b   loc_FFF171A6  ; XREF OUT: 0xFFF171A6:loc_FFF171A6
loc_FFF1719C:
  ; XREF IN: 0xFFF17185(Code_Near_Jump)
  FFF1719C  6104              cmp     #0, r4
  FFF1719E  18                bne.s   loc_FFF171A6  ; XREF OUT: 0xFFF171A6:loc_FFF171A6
  FFF1719F  C40002            mov.b   4+var_4[sp], 4+var_2[sp]
  FFF171A2  F8092020          mov.w   #2020h, 4+var_4[sp]
loc_FFF171A6:
  ; XREF IN: 0xFFF17175(Code_Near_Jump), 0xFFF1717C(Code_Near_Jump), 0xFFF17181(Code_Near_Jump), 0xFFF17195(Code_Near_Jump), 0xFFF1719A(Code_Near_Jump), 0xFFF1719E(Code_Near_Jump)
  FFF171A6  6126              cmp     #2, r6
  FFF171A8  2115              bne.b   loc_FFF171BD  ; XREF OUT: 0xFFF171BD:loc_FFF171BD
  FFF171AA  6633              mov.l   #3, r3
  FFF171AC  EF04              mov.l   sp, r4
loc_FFF171AE:
  ; XREF IN: 0xFFF171BB(Code_Near_Jump)
  FFF171AE  5845              movu.b  [r4], r5
  FFF171B0  755520            cmp     #20h, r5 ; ' '
  FFF171B3  1C                bne.s   loc_FFF171B7  ; XREF OUT: 0xFFF171B7:loc_FFF171B7
  FFF171B4  F84400            mov.b   #0, [r4]
loc_FFF171B7:
  ; XREF IN: 0xFFF171B3(Code_Near_Jump)
  FFF171B7  6214              add     #1, r4
  FFF171B9  6013              sub     #1, r3
  FFF171BB  21F3              bne.b   loc_FFF171AE  ; XREF OUT: 0xFFF171AE:loc_FFF171AE
loc_FFF171BD:
  ; XREF IN: 0xFFF171A8(Code_Near_Jump)
  FFF171BD  EF02              mov.l   sp, r2
  FFF171BF  6633              mov.l   #3, r3
  FFF171C1  EF81              mov.l   r8, r1
  FFF171C3  7F8F              smovf
  FFF171C5  2E48              bra.b   loc_FFF1720D  ; XREF OUT: 0xFFF1720D:loc_FFF1720D
loc_FFF171C7:
  ; XREF IN: 0xFFF1713F(Code_Near_Jump)
  FFF171C7  D080              mov.w   [r8], 4+var_4[sp]
  FFF171C9  6107              cmp     #0, r7
  FFF171CB  1C                bne.s   loc_FFF171CF  ; XREF OUT: 0xFFF171CF:loc_FFF171CF
  FFF171CC  3C0100            mov.b   #0, 4+var_3[sp]
loc_FFF171CF:
  ; XREF IN: 0xFFF171CB(Code_Near_Jump)
  FFF171CF  6614              mov.l   #1, r4
  FFF171D1  0F                bra.s   loc_FFF171D8  ; XREF OUT: 0xFFF171D8:loc_FFF171D8
loc_FFF171D2:
  ; XREF IN: 0xFFF171E0(Code_Near_Jump)
  FFF171D2  6104              cmp     #0, r4
  FFF171D4  200E              beq.b   loc_FFF171E2  ; XREF OUT: 0xFFF171E2:loc_FFF171E2
  FFF171D6  6014              sub     #1, r4
loc_FFF171D8:
  ; XREF IN: 0xFFF171D1(Code_Near_Jump)
  FFF171D8  5B44              movu.b  r4, r4
  FFF171DA  FEC405            movu.b  [r4, sp], r5
  FFF171DD  755520            cmp     #20h, r5 ; ' '
  FFF171E0  20F2              beq.b   loc_FFF171D2  ; XREF OUT: 0xFFF171D2:loc_FFF171D2
loc_FFF171E2:
  ; XREF IN: 0xFFF171D4(Code_Near_Jump)
  FFF171E2  6114              cmp     #1, r4
  FFF171E4  1F                bne.s   loc_FFF171EB  ; XREF OUT: 0xFFF171EB:loc_FFF171EB
  FFF171E5  5805              movu.b  4+var_4[sp], r5
  FFF171E7  6105              cmp     #0, r5
  FFF171E9  10                beq.s   loc_FFF171F1  ; XREF OUT: 0xFFF171F1:loc_FFF171F1
  FFF171EA  0A                bra.s   loc_FFF171F4  ; XREF OUT: 0xFFF171F4:loc_FFF171F4
loc_FFF171EB:
  ; XREF IN: 0xFFF171E4(Code_Near_Jump)
  FFF171EB  6104              cmp     #0, r4
  FFF171ED  1F                bne.s   loc_FFF171F4  ; XREF OUT: 0xFFF171F4:loc_FFF171F4
  FFF171EE  C40001            mov.b   4+var_4[sp], 4+var_3[sp]
loc_FFF171F1:
  ; XREF IN: 0xFFF171E9(Code_Near_Jump)
  FFF171F1  F80420            mov.b   #20h, 4+var_4[sp] ; ' '
loc_FFF171F4:
  ; XREF IN: 0xFFF171EA(Code_Near_Jump), 0xFFF171ED(Code_Near_Jump)
  FFF171F4  6126              cmp     #2, r6
  FFF171F6  2115              bne.b   loc_FFF1720B  ; XREF OUT: 0xFFF1720B:loc_FFF1720B
  FFF171F8  6623              mov.l   #2, r3
  FFF171FA  EF04              mov.l   sp, r4
loc_FFF171FC:
  ; XREF IN: 0xFFF17209(Code_Near_Jump)
  FFF171FC  5845              movu.b  [r4], r5
  FFF171FE  755520            cmp     #20h, r5 ; ' '
  FFF17201  1C                bne.s   loc_FFF17205  ; XREF OUT: 0xFFF17205:loc_FFF17205
  FFF17202  F84400            mov.b   #0, [r4]
loc_FFF17205:
  ; XREF IN: 0xFFF17201(Code_Near_Jump)
  FFF17205  6214              add     #1, r4
  FFF17207  6013              sub     #1, r3
  FFF17209  21F3              bne.b   loc_FFF171FC  ; XREF OUT: 0xFFF171FC:loc_FFF171FC
loc_FFF1720B:
  ; XREF IN: 0xFFF171F6(Code_Near_Jump)
  FFF1720B  D008              mov.w   4+var_4[sp], [r8]
loc_FFF1720D:
  ; XREF IN: 0xFFF17073(Code_Near_Jump), 0xFFF17138(Code_Near_Jump), 0xFFF171C5(Code_Near_Jump)
  FFF1720D  EF91              mov.l   r9, r1
  FFF1720F  3F6905            rtsd    #14h, r6-r9
