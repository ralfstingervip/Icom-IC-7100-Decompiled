; ============================================================================
; Function: sub_FFF14BFD
; Address:  0xFFF14BFD - 0xFFF15617 (size=2586 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF14194 (sub_FFF14194) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF14AEA (sub_FFF14AEA) [Code_Near_Call]
;   -> 0xFFF14B4E (sub_FFF14B4E) [Code_Near_Call]
;   -> 0xFFF14B34 (sub_FFF14B34) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; Strings referenced (15):
;   0xFFF9DE15: '(M )'
;   0xFFF9DE1A: '(RT )'
;   0xFFF9DE20: '(MY )'
;   0xFFF9DE26: '(d )'
;   0xFFF9DE2B: '(T )'
;   0xFFF9DE3C: '        '
;   0xFFF9DE69: 'ab12    '
;   0xFFF9DE72: 'AB12    '
;   0xFFF9DE9B: 'SYMB  '
;   0xFFF9DE86: 'CQ    '
;   0xFFF9DE8D: 'GW    '
;   0xFFF9DEA2: '<>    '
;   0xFFF9DEA9: ' MHz'
;   0xFFF9DEB5: 'N/S   '
;   0xFFF9DEBC: 'E/W   '
; ============================================================================

sub_FFF14BFD:
  ; XREF IN: 0xFFF81854(Data_Offset), 0xFFF81BEC(Data_Offset), 0xFFF81BF4(Data_Offset), 0xFFF81BFC(Data_Offset), 0xFFF81C04(Data_Offset), 0xFFF81C0C(Data_Offset), 0xFFF81C14(Data_Offset), 0xFFF81C1C(Data_Offset), ... (+30)
  FFF14BFD  6E6D              pushm   r6-r13
  FFF14BFF  7100F0            add     #-10h, sp, sp
  FFF14C02  051F7201          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF14C06  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF14C0C  B94D              movu.w  0Ah[r4], r5
  FFF14C0E  FB9217B20000      mov.l   #byte_B217, r9  ; XREF OUT: 0x0000B217:byte_B217
  FFF14C14  7152DB            add     #-25h, r5, r2
  FFF14C17  EF1A              mov.l   r1, r10
  FFF14C19  EF91              mov.l   r9, r1
  FFF14C1B  5F22              movu.w  r2, r2
  FFF14C1D  719707            add     #7, r9, r7
  FFF14C20  05979A01          bsr.a   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF14C24  EF71              mov.l   r7, r1
  FFF14C26  754346            mov.l   #46h, r3 ; 'F'
  FFF14C29  754220            mov.l   #20h, r2 ; ' '
  FFF14C2C  E70902            mov.l   r9, 10h+var_8[sp]
  FFF14C2F  7F88              sstr.b
  FFF14C31  719C4E            add     #4Eh, r9, r12 ; 'N'
  FFF14C34  EFC6              mov.l   r12, r6
  FFF14C36  754810            mov.l   #10h, r8
loc_FFF14C39:
  ; XREF IN: 0xFFF14C46(Code_Near_Jump)
  FFF14C39  EF61              mov.l   r6, r1
  FFF14C3B  6683              mov.l   #8, r3
  FFF14C3D  754220            mov.l   #20h, r2 ; ' '
  FFF14C40  7F88              sstr.b
  FFF14C42  6286              add     #8, r6
  FFF14C44  6018              sub     #1, r8
  FFF14C46  21F3              bne.b   loc_FFF14C39  ; XREF OUT: 0xFFF14C39:loc_FFF14C39
  FFF14C48  729DAF00          add     #0AFh, r9, r13
  FFF14C4C  EFD1              mov.l   r13, r1
  FFF14C4E  6663              mov.l   #6, r3
  FFF14C50  754220            mov.l   #20h, r2 ; ' '
  FFF14C53  7F88              sstr.b
  FFF14C55  729BB500          add     #0B5h, r9, r11
  FFF14C59  EFB1              mov.l   r11, r1
  FFF14C5B  6663              mov.l   #6, r3
  FFF14C5D  754220            mov.l   #20h, r2 ; ' '
  FFF14C60  7F88              sstr.b
  FFF14C62  F994BD00          mov.b   #0, 0BDh[r9]
  FFF14C66  FB6240050000      mov.l   #byte_540, r6  ; XREF OUT: 0x00000540:byte_540
  FFF14C6C  B0E5              movu.b  2[r6], r5
  FFF14C6E  6105              cmp     #0, r5
  FFF14C70  3B7304            bne.w   loc_FFF150E3  ; XREF OUT: 0xFFF150E3:loc_FFF150E3
  FFF14C73  FB62FBB10000      mov.l   #byte_B1FB, r6  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF14C79  EF61              mov.l   r6, r1
  FFF14C7B  754314            mov.l   #14h, r3
  FFF14C7E  754220            mov.l   #20h, r2 ; ' '
  FFF14C81  7F88              sstr.b
  FFF14C83  FB8240050000      mov.l   #byte_540, r8  ; XREF OUT: 0x00000540:byte_540
  FFF14C89  5885              movu.b  [r8], r5
  FFF14C8B  755526            cmp     #26h, r5 ; '&'
  FFF14C8E  2018              beq.b   loc_FFF14CA6  ; XREF OUT: 0xFFF14CA6:loc_FFF14CA6
  FFF14C90  755527            cmp     #27h, r5 ; '''
  FFF14C93  2025              beq.b   loc_FFF14CB8  ; XREF OUT: 0xFFF14CB8:loc_FFF14CB8
  FFF14C95  755512            cmp     #12h, r5
  FFF14C98  202E              beq.b   loc_FFF14CC6  ; XREF OUT: 0xFFF14CC6:loc_FFF14CC6
  FFF14C9A  75551A            cmp     #1Ah, r5
  FFF14C9D  2045              beq.b   loc_FFF14CE2  ; XREF OUT: 0xFFF14CE2:loc_FFF14CE2
  FFF14C9F  755529            cmp     #29h, r5 ; ')'
  FFF14CA2  2067              beq.b   loc_FFF14D09  ; XREF OUT: 0xFFF14D09:loc_FFF14D09
  FFF14CA4  2E75              bra.b   loc_FFF14D19  ; XREF OUT: 0xFFF14D19:loc_FFF14D19
loc_FFF14CA6:
  ; XREF IN: 0xFFF14C8E(Code_Near_Jump)
  FFF14CA6  FB4215DEF9FF      mov.l   #aM_0, r4; "(M )"  ; XREF OUT: 0xFFF9DE15:aM_0
  FFF14CAC  E046              mov.l   [r4], [r6]
  FFF14CAE  598401            movu.b  1[r8], r4
  FFF14CB1  6A14              shar    #1, r4
  FFF14CB3  714531            add     #31h, r4, r5 ; '1'
  FFF14CB6  2E61              bra.b   loc_FFF14D17  ; XREF OUT: 0xFFF14D17:loc_FFF14D17
loc_FFF14CB8:
  ; XREF IN: 0xFFF14C93(Code_Near_Jump)
  FFF14CB8  EF61              mov.l   r6, r1
  FFF14CBA  FB221ADEF9FF      mov.l   #aRt, r2; "(RT )"  ; XREF OUT: 0xFFF9DE1A:aRt
  FFF14CC0  6653              mov.l   #5, r3
  FFF14CC2  7F8F              smovf
  FFF14CC4  2E0E              bra.b   loc_FFF14CD2  ; XREF OUT: 0xFFF14CD2:loc_FFF14CD2
loc_FFF14CC6:
  ; XREF IN: 0xFFF14C98(Code_Near_Jump)
  FFF14CC6  EF61              mov.l   r6, r1
  FFF14CC8  FB2220DEF9FF      mov.l   #aMy, r2; "(MY )"  ; XREF OUT: 0xFFF9DE20:aMy
  FFF14CCE  6653              mov.l   #5, r3
  FFF14CD0  7F8F              smovf
loc_FFF14CD2:
  ; XREF IN: 0xFFF14CC4(Code_Near_Jump)
  FFF14CD2  FB8240050000      mov.l   #byte_540, r8  ; XREF OUT: 0x00000540:byte_540
  FFF14CD8  598401            movu.b  1[r8], r4
  FFF14CDB  714531            add     #31h, r4, r5 ; '1'
  FFF14CDE  80ED              mov.b   r5, 3[r6]
  FFF14CE0  2E39              bra.b   loc_FFF14D19  ; XREF OUT: 0xFFF14D19:loc_FFF14D19
loc_FFF14CE2:
  ; XREF IN: 0xFFF14C9D(Code_Near_Jump)
  FFF14CE2  FB4226DEF9FF      mov.l   #aD_0, r4; "(d )"  ; XREF OUT: 0xFFF9DE26:aD_0
  FFF14CE8  E046              mov.l   [r4], [r6]
  FFF14CEA  FB2241050000      mov.l   #byte_541, r2  ; XREF OUT: 0x00000541:byte_541
  FFF14CF0  716102            add     #2, r6, r1
  FFF14CF3  6613              mov.l   #1, r3
  FFF14CF5  059FF4FF          bsr.a   sub_FFF14194  ; XREF OUT: 0xFFF14194:sub_FFF14194
  FFF14CF9  EF61              mov.l   r6, r1
  FFF14CFB  66F4              mov.l   #0Fh, r4
  FFF14CFD  754330            mov.l   #30h, r3 ; '0'
  FFF14D00  754214            mov.l   #14h, r2
  FFF14D03  05503301          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF14D07  2E12              bra.b   loc_FFF14D19  ; XREF OUT: 0xFFF14D19:loc_FFF14D19
loc_FFF14D09:
  ; XREF IN: 0xFFF14CA2(Code_Near_Jump)
  FFF14D09  FB422BDEF9FF      mov.l   #aT_0, r4; "(T )"  ; XREF OUT: 0xFFF9DE2B:aT_0
  FFF14D0F  E046              mov.l   [r4], [r6]
  FFF14D11  598401            movu.b  1[r8], r4
  FFF14D14  714531            add     #31h, r4, r5 ; '1'
loc_FFF14D17:
  ; XREF IN: 0xFFF14CB6(Code_Near_Jump)
  FFF14D17  80E5              mov.b   r5, 2[r6]
loc_FFF14D19:
  ; XREF IN: 0xFFF14CA4(Code_Near_Jump), 0xFFF14CE0(Code_Near_Jump), 0xFFF14D07(Code_Near_Jump)
  FFF14D19  FB62E4050000      mov.l   #byte_5E4, r6  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14D1F  B0ED              movu.b  3[r6], r5
  FFF14D21  6165              cmp     #6, r5
  FFF14D23  2117              bne.b   loc_FFF14D3A  ; XREF OUT: 0xFFF14D3A:loc_FFF14D3A
  FFF14D25  F9940202          mov.b   #2, 2[r9]
  FFF14D29  FB8240050000      mov.l   #byte_540, r8  ; XREF OUT: 0x00000540:byte_540
  FFF14D2F  5885              movu.b  [r8], r5
  FFF14D31  75551B            cmp     #1Bh, r5
  FFF14D34  1A                bne.s   loc_FFF14D3E  ; XREF OUT: 0xFFF14D3E:loc_FFF14D3E
  FFF14D35  F994BD01          mov.b   #1, 0BDh[r9]
  FFF14D39  09                bra.s   loc_FFF14D42  ; XREF OUT: 0xFFF14D42:loc_FFF14D42
loc_FFF14D3A:
  ; XREF IN: 0xFFF14D23(Code_Near_Jump)
  FFF14D3A  F9940200          mov.b   #0, 2[r9]
loc_FFF14D3E:
  ; XREF IN: 0xFFF14D34(Code_Near_Jump)
  FFF14D3E  F994BD00          mov.b   #0, 0BDh[r9]
loc_FFF14D42:
  ; XREF IN: 0xFFF14D39(Code_Near_Jump)
  FFF14D42  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14D48  C4E94D            mov.b   [r14], 4Dh[r9]
  FFF14D4B  FB8240050000      mov.l   #byte_540, r8  ; XREF OUT: 0x00000540:byte_540
  FFF14D51  5885              movu.b  [r8], r5
  FFF14D53  755512            cmp     #12h, r5
  FFF14D56  2134              bne.b   loc_FFF14D8A  ; XREF OUT: 0xFFF14D8A:loc_FFF14D8A
  FFF14D58  EF71              mov.l   r7, r1
  FFF14D5A  FB2254050000      mov.l   #byte_554, r2  ; XREF OUT: 0x00000554:byte_554
  FFF14D60  6683              mov.l   #8, r3
  FFF14D62  7F8F              smovf
  FFF14D64  FB3230DEF9FF      mov.l   #asc_FFF9DE30, r3; "/"  ; XREF OUT: 0xFFF9DE30:asc_FFF9DE30
  FFF14D6A  C43708            mov.b   [r3], 8[r7]
  FFF14D6D  FB2254050000      mov.l   #byte_554, r2  ; XREF OUT: 0x00000554:byte_554
  FFF14D73  E5290204          mov.l   8[r2], 10h[r9]
  FFF14D77  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14D7D  59E401            movu.b  1[r14], r4
  FFF14D80  6184              cmp     #8, r4
  FFF14D82  2304              bltu.b  loc_FFF14D86  ; XREF OUT: 0xFFF14D86:loc_FFF14D86
  FFF14D84  6214              add     #1, r4
loc_FFF14D86:
  ; XREF IN: 0xFFF14D82(Code_Near_Jump)
  FFF14D86  C304              mov.b   r4, 10h+var_10[sp]
  FFF14D88  2E2E              bra.b   loc_FFF14DB6  ; XREF OUT: 0xFFF14DB6:loc_FFF14DB6
loc_FFF14D8A:
  ; XREF IN: 0xFFF14D56(Code_Near_Jump)
  FFF14D8A  6115              cmp     #1, r5
  FFF14D8C  2139              bne.b   loc_FFF14DC5  ; XREF OUT: 0xFFF14DC5:loc_FFF14DC5
  FFF14D8E  FB62E4050000      mov.l   #byte_5E4, r6  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14D94  5863              movu.b  [r6], r3
  FFF14D96  EF71              mov.l   r7, r1
  FFF14D98  FB2254050000      mov.l   #byte_554, r2  ; XREF OUT: 0x00000554:byte_554
  FFF14D9E  7F8F              smovf
  FFF14DA0  EF03              mov.l   sp, r3
  FFF14DA2  C46004            mov.b   [r6], 10h+var_C[sp]
  FFF14DA5  C16001            mov.b   1[r6], 10h+var_10[sp]
  FFF14DA8  710204            add     #10h+var_C, sp, r2
  FFF14DAB  EF71              mov.l   r7, r1
  FFF14DAD  393DFD            bsr.w   sub_FFF14AEA  ; XREF OUT: 0xFFF14AEA:sub_FFF14AEA
  FFF14DB0  B104              movu.b  10h+var_C[sp], r4
  FFF14DB2  4464              cmp     [r6], r4
  FFF14DB4  2B57              ble.b   loc_FFF14E0B  ; XREF OUT: 0xFFF14E0B:loc_FFF14E0B
loc_FFF14DB6:
  ; XREF IN: 0xFFF14D88(Code_Near_Jump)
  FFF14DB6  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14DBC  58E4              movu.b  [r14], r4
  FFF14DBE  6214              add     #1, r4
  FFF14DC0  C7944D            mov.b   r4, 4Dh[r9]
  FFF14DC3  2E48              bra.b   loc_FFF14E0B  ; XREF OUT: 0xFFF14E0B:loc_FFF14E0B
loc_FFF14DC5:
  ; XREF IN: 0xFFF14D8C(Code_Near_Jump)
  FFF14DC5  59E50D            movu.b  0Dh[r14], r5
  FFF14DC8  6603              mov.l   #0, r3
  FFF14DCA  61F5              cmp     #0Fh, r5
  FFF14DCC  2010              beq.b   loc_FFF14DDC  ; XREF OUT: 0xFFF14DDC:loc_FFF14DDC
  FFF14DCE  58E3              movu.b  [r14], r3
  FFF14DD0  EF71              mov.l   r7, r1
  FFF14DD2  FB2254050000      mov.l   #byte_554, r2  ; XREF OUT: 0x00000554:byte_554
  FFF14DD8  7F8F              smovf
  FFF14DDA  2E28              bra.b   loc_FFF14E02  ; XREF OUT: 0xFFF14E02:loc_FFF14E02
loc_FFF14DDC:
  ; XREF IN: 0xFFF14DCC(Code_Near_Jump), 0xFFF14E00(Code_Near_Jump)
  FFF14DDC  5B33              movu.b  r3, r3
  FFF14DDE  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14DE4  44E3              cmp     [r14], r3
  FFF14DE6  281C              bge.b   loc_FFF14E02  ; XREF OUT: 0xFFF14E02:loc_FFF14E02
  FFF14DE8  FB4254050000      mov.l   #byte_554, r4  ; XREF OUT: 0x00000554:byte_554
  FFF14DEE  FEC345            movu.b  [r3, r4], r5
  FFF14DF1  FF2237            add     r3, r7, r2
  FFF14DF4  755530            cmp     #30h, r5 ; '0'
  FFF14DF7  1D                bne.s   loc_FFF14DFC  ; XREF OUT: 0xFFF14DFC:loc_FFF14DFC
  FFF14DF8  F8240F            mov.b   #0Fh, [r2]
  FFF14DFB  0B                bra.s   loc_FFF14DFE  ; XREF OUT: 0xFFF14DFE:loc_FFF14DFE
loc_FFF14DFC:
  ; XREF IN: 0xFFF14DF7(Code_Near_Jump)
  FFF14DFC  C325              mov.b   r5, [r2]
loc_FFF14DFE:
  ; XREF IN: 0xFFF14DFB(Code_Near_Jump)
  FFF14DFE  6213              add     #1, r3
  FFF14E00  2EDC              bra.b   loc_FFF14DDC  ; XREF OUT: 0xFFF14DDC:loc_FFF14DDC
loc_FFF14E02:
  ; XREF IN: 0xFFF14DDA(Code_Near_Jump), 0xFFF14DE6(Code_Near_Jump)
  FFF14E02  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14E08  C1E001            mov.b   1[r14], 10h+var_10[sp]
loc_FFF14E0B:
  ; XREF IN: 0xFFF14DB4(Code_Near_Jump), 0xFFF14DC3(Code_Near_Jump)
  FFF14E0B  C40904            mov.b   10h+var_10[sp], 4[r9]
  FFF14E0E  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF14E14  F457              btst    #7, [r5].b
  FFF14E16  FCDB52            scgeu.l r5
  FFF14E19  FB221CA80000      mov.l   #byte_A81C, r2  ; XREF OUT: 0x0000A81C:byte_A81C
  FFF14E1F  4425              cmp     [r2], r5
  FFF14E21  2118              bne.b   loc_FFF14E39  ; XREF OUT: 0xFFF14E39:loc_FFF14E39
  FFF14E23  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14E29  59E502            movu.b  2[r14], r5
  FFF14E2C  6105              cmp     #0, r5
  FFF14E2E  16                beq.s   loc_FFF14E34  ; XREF OUT: 0xFFF14E34:loc_FFF14E34
  FFF14E2F  F9940302          mov.b   #2, 3[r9]
  FFF14E33  0A                bra.s   loc_FFF14E3D  ; XREF OUT: 0xFFF14E3D:loc_FFF14E3D
loc_FFF14E34:
  ; XREF IN: 0xFFF14E2E(Code_Near_Jump)
  FFF14E34  F9940301          mov.b   #1, 3[r9]
  FFF14E38  0D                bra.s   loc_FFF14E3D  ; XREF OUT: 0xFFF14E3D:loc_FFF14E3D
loc_FFF14E39:
  ; XREF IN: 0xFFF14E21(Code_Near_Jump)
  FFF14E39  F9940300          mov.b   #0, 3[r9]
loc_FFF14E3D:
  ; XREF IN: 0xFFF14E33(Code_Near_Jump), 0xFFF14E38(Code_Near_Jump)
  FFF14E3D  611A              cmp     #1, r10
  FFF14E3F  2116              bne.b   loc_FFF14E55  ; XREF OUT: 0xFFF14E55:loc_FFF14E55
  FFF14E41  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14E47  59E50D            movu.b  0Dh[r14], r5
  FFF14E4A  6185              cmp     #8, r5
  FFF14E4C  2A09              bgt.b   loc_FFF14E55  ; XREF OUT: 0xFFF14E55:loc_FFF14E55
  FFF14E4E  F19E05            bclr    #6, 5[r9].b
  FFF14E51  F19F05            bclr    #7, 5[r9].b
  FFF14E54  0F                bra.s   loc_FFF14E5B  ; XREF OUT: 0xFFF14E5B:loc_FFF14E5B
loc_FFF14E55:
  ; XREF IN: 0xFFF14E3F(Code_Near_Jump), 0xFFF14E4C(Code_Near_Jump)
  FFF14E55  F19605            bset    #6, 5[r9].b
  FFF14E58  F19705            bset    #7, 5[r9].b
loc_FFF14E5B:
  ; XREF IN: 0xFFF14E54(Code_Near_Jump)
  FFF14E5B  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14E61  59E40D            movu.b  0Dh[r14], r4
  FFF14E64  61F4              cmp     #0Fh, r4
  FFF14E66  205D              beq.b   loc_FFF14EC3  ; XREF OUT: 0xFFF14EC3:loc_FFF14EC3
  FFF14E68  FB3232DEF9FF      mov.l   #unk_FFF9DE32, r3  ; XREF OUT: 0xFFF9DE32:unk_FFF9DE32
  FFF14E6E  D43953            mov.w   [r3], 0A6h[r9]
  FFF14E71  66B8              mov.l   #0Bh, r8
  FFF14E73  FB7213ADF9FF      mov.l   #unk_FFF9AD13, r7  ; XREF OUT: 0xFFF9AD13:unk_FFF9AD13
  FFF14E79  6606              mov.l   #0, r6
loc_FFF14E7B:
  ; XREF IN: 0xFFF14EB8(Code_Near_Jump)
  FFF14E7B  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14E81  59E40D            movu.b  0Dh[r14], r4
  FFF14E84  FBF2FCEAF7FF      mov.l   #unk_FFF7EAFC, r15  ; XREF OUT: 0xFFF7EAFC:unk_FFF7EAFC
  FFF14E8A  EF45              mov.l   r4, r5
  FFF14E8C  751560            mul     #60h, r5 ; '`'
  FFF14E8F  4B65              add     r6, r5
  FFF14E91  4B5F              add     r5, r15
  FFF14E93  6104              cmp     #0, r4
  FFF14E95  2010              beq.b   loc_FFF14EA5  ; XREF OUT: 0xFFF14EA5:loc_FFF14EA5
  FFF14E97  6114              cmp     #1, r4
  FFF14E99  200C              beq.b   loc_FFF14EA5  ; XREF OUT: 0xFFF14EA5:loc_FFF14EA5
  FFF14E9B  6184              cmp     #8, r4
  FFF14E9D  1C                bne.s   loc_FFF14EA1  ; XREF OUT: 0xFFF14EA1:loc_FFF14EA1
  FFF14E9E  6613              mov.l   #1, r3
  FFF14EA0  0F                bra.s   loc_FFF14EA7  ; XREF OUT: 0xFFF14EA7:loc_FFF14EA7
loc_FFF14EA1:
  ; XREF IN: 0xFFF14E9D(Code_Near_Jump)
  FFF14EA1  59F301            movu.b  1[r15], r3
  FFF14EA4  0B                bra.s   loc_FFF14EA7  ; XREF OUT: 0xFFF14EA7:loc_FFF14EA7
loc_FFF14EA5:
  ; XREF IN: 0xFFF14E95(Code_Near_Jump), 0xFFF14E99(Code_Near_Jump)
  FFF14EA5  6623              mov.l   #2, r3
loc_FFF14EA7:
  ; XREF IN: 0xFFF14EA0(Code_Near_Jump), 0xFFF14EA4(Code_Near_Jump)
  FFF14EA7  FD3875            movu.b  [r7+], r5
  FFF14EAA  EDF201            mov.l   4[r15], r2
  FFF14EAD  FDC351            shll    #3, r5, r1
  FFF14EB0  4BC1              add     r12, r1
  FFF14EB2  7F8F              smovf
  FFF14EB4  6286              add     #8, r6
  FFF14EB6  6018              sub     #1, r8
  FFF14EB8  21C3              bne.b   loc_FFF14E7B  ; XREF OUT: 0xFFF14E7B:loc_FFF14E7B
  FFF14EBA  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14EC0  59E40D            movu.b  0Dh[r14], r4
loc_FFF14EC3:
  ; XREF IN: 0xFFF14E66(Code_Near_Jump)
  FFF14EC3  6124              cmp     #2, r4
  FFF14EC5  200C              beq.b   loc_FFF14ED1  ; XREF OUT: 0xFFF14ED1:loc_FFF14ED1
  FFF14EC7  6134              cmp     #3, r4
  FFF14EC9  10                beq.s   loc_FFF14ED1  ; XREF OUT: 0xFFF14ED1:loc_FFF14ED1
  FFF14ECA  6154              cmp     #5, r4
  FFF14ECC  15                beq.s   loc_FFF14ED1  ; XREF OUT: 0xFFF14ED1:loc_FFF14ED1
  FFF14ECD  6164              cmp     #6, r4
  FFF14ECF  2148              bne.b   loc_FFF14F17  ; XREF OUT: 0xFFF14F17:loc_FFF14F17
loc_FFF14ED1:
  ; XREF IN: 0xFFF14EC5(Code_Near_Jump), 0xFFF14EC9(Code_Near_Jump), 0xFFF14ECC(Code_Near_Jump)
  FFF14ED1  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14ED7  59E502            movu.b  2[r14], r5
  FFF14EDA  6105              cmp     #0, r5
  FFF14EDC  201D              beq.b   loc_FFF14EF9  ; XREF OUT: 0xFFF14EF9:loc_FFF14EF9
  FFF14EDE  59E50F            movu.b  0Fh[r14], r5
  FFF14EE1  6105              cmp     #0, r5
  FFF14EE3  2016              beq.b   loc_FFF14EF9  ; XREF OUT: 0xFFF14EF9:loc_FFF14EF9
  FFF14EE5  61B5              cmp     #0Bh, r5
  FFF14EE7  2012              beq.b   loc_FFF14EF9  ; XREF OUT: 0xFFF14EF9:loc_FFF14EF9
  FFF14EE9  72919E00          add     #9Eh, r9, r1
  FFF14EED  FB2235DEF9FF      mov.l   #unk_FFF9DE35, r2  ; XREF OUT: 0xFFF9DE35:unk_FFF9DE35
  FFF14EF3  6663              mov.l   #6, r3
  FFF14EF5  7F8F              smovf
  FFF14EF7  2E17              bra.b   loc_FFF14F0E  ; XREF OUT: 0xFFF14F0E:loc_FFF14F0E
loc_FFF14EF9:
  ; XREF IN: 0xFFF14EDC(Code_Near_Jump), 0xFFF14EE3(Code_Near_Jump), 0xFFF14EE7(Code_Near_Jump)
  FFF14EF9  6124              cmp     #2, r4
  FFF14EFB  15                beq.s   loc_FFF14F00  ; XREF OUT: 0xFFF14F00:loc_FFF14F00
  FFF14EFC  6134              cmp     #3, r4
  FFF14EFE  2119              bne.b   loc_FFF14F17  ; XREF OUT: 0xFFF14F17:loc_FFF14F17
loc_FFF14F00:
  ; XREF IN: 0xFFF14EFB(Code_Near_Jump)
  FFF14F00  72919E00          add     #9Eh, r9, r1
  FFF14F04  FB223CDEF9FF      mov.l   #asc_FFF9DE3C, r2; "        "  ; XREF OUT: 0xFFF9DE3C:asc_FFF9DE3C
  FFF14F0A  6683              mov.l   #8, r3
  FFF14F0C  7F8F              smovf
loc_FFF14F0E:
  ; XREF IN: 0xFFF14EF7(Code_Near_Jump)
  FFF14F0E  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14F14  59E40D            movu.b  0Dh[r14], r4
loc_FFF14F17:
  ; XREF IN: 0xFFF14ECF(Code_Near_Jump), 0xFFF14EFE(Code_Near_Jump)
  FFF14F17  61F4              cmp     #0Fh, r4
  FFF14F19  2505              bleu.b  loc_FFF14F1E  ; XREF OUT: 0xFFF14F1E:loc_FFF14F1E
  FFF14F1B  38D300            bra.w   loc_FFF14FEE  ; XREF OUT: 0xFFF14FEE:loc_FFF14FEE
loc_FFF14F1E:
  ; XREF IN: 0xFFF14F19(Code_Near_Jump)
  FFF14F1E  FBE204FBF9FF      mov.l   #unk_FFF9FB04, r14  ; XREF OUT: 0xFFF9FB04:unk_FFF9FB04
  FFF14F24  FE54EE            mov.w   [r4, r14], r14
  FFF14F27  7F4E              bra.l   r14
  FFF14F29  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14F2F  59E502            movu.b  2[r14], r5
  FFF14F32  6105              cmp     #0, r5
  FFF14F34  2026              beq.b   loc_FFF14F5A  ; XREF OUT: 0xFFF14F5A:loc_FFF14F5A
  FFF14F36  59E50F            movu.b  0Fh[r14], r5
  FFF14F39  6145              cmp     #4, r5
  FFF14F3B  201F              beq.b   loc_FFF14F5A  ; XREF OUT: 0xFFF14F5A:loc_FFF14F5A
  FFF14F3D  6165              cmp     #6, r5
  FFF14F3F  201B              beq.b   loc_FFF14F5A  ; XREF OUT: 0xFFF14F5A:loc_FFF14F5A
  FFF14F41  6185              cmp     #8, r5
  FFF14F43  2017              beq.b   loc_FFF14F5A  ; XREF OUT: 0xFFF14F5A:loc_FFF14F5A
  FFF14F45  61B5              cmp     #0Bh, r5
  FFF14F47  2013              beq.b   loc_FFF14F5A  ; XREF OUT: 0xFFF14F5A:loc_FFF14F5A
  FFF14F49  72919600          add     #96h, r9, r1
  FFF14F4D  FB2245DEF9FF      mov.l   #unk_FFF9DE45, r2  ; XREF OUT: 0xFFF9DE45:unk_FFF9DE45
  FFF14F53  6683              mov.l   #8, r3
  FFF14F55  7F8F              smovf
  FFF14F57  389700            bra.w   loc_FFF14FEE  ; XREF OUT: 0xFFF14FEE:loc_FFF14FEE
loc_FFF14F5A:
  ; XREF IN: 0xFFF14F34(Code_Near_Jump), 0xFFF14F3B(Code_Near_Jump), 0xFFF14F3F(Code_Near_Jump), 0xFFF14F43(Code_Near_Jump), 0xFFF14F47(Code_Near_Jump)
  FFF14F5A  72919600          add     #96h, r9, r1
  FFF14F5E  FB224EDEF9FF      mov.l   #unk_FFF9DE4E, r2  ; XREF OUT: 0xFFF9DE4E:unk_FFF9DE4E
  FFF14F64  6683              mov.l   #8, r3
  FFF14F66  7F8F              smovf
  FFF14F68  388600            bra.w   loc_FFF14FEE  ; XREF OUT: 0xFFF14FEE:loc_FFF14FEE
  FFF14F6B  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14F71  59E502            movu.b  2[r14], r5
  FFF14F74  6105              cmp     #0, r5
  FFF14F76  2019              beq.b   loc_FFF14F8F  ; XREF OUT: 0xFFF14F8F:loc_FFF14F8F
  FFF14F78  59E511            movu.b  11h[r14], r5
  FFF14F7B  6105              cmp     #0, r5
  FFF14F7D  2112              bne.b   loc_FFF14F8F  ; XREF OUT: 0xFFF14F8F:loc_FFF14F8F
  FFF14F7F  72919600          add     #96h, r9, r1
  FFF14F83  FB2257DEF9FF      mov.l   #unk_FFF9DE57, r2  ; XREF OUT: 0xFFF9DE57:unk_FFF9DE57
  FFF14F89  6683              mov.l   #8, r3
  FFF14F8B  7F8F              smovf
  FFF14F8D  2E61              bra.b   loc_FFF14FEE  ; XREF OUT: 0xFFF14FEE:loc_FFF14FEE
loc_FFF14F8F:
  ; XREF IN: 0xFFF14F76(Code_Near_Jump), 0xFFF14F7D(Code_Near_Jump)
  FFF14F8F  72919600          add     #96h, r9, r1
  FFF14F93  FB2260DEF9FF      mov.l   #unk_FFF9DE60, r2  ; XREF OUT: 0xFFF9DE60:unk_FFF9DE60
  FFF14F99  6683              mov.l   #8, r3
  FFF14F9B  7F8F              smovf
  FFF14F9D  2E51              bra.b   loc_FFF14FEE  ; XREF OUT: 0xFFF14FEE:loc_FFF14FEE
  FFF14F9F  72919600          add     #96h, r9, r1
  FFF14FA3  FB2269DEF9FF      mov.l   #aAb12_1, r2; "ab12    "  ; XREF OUT: 0xFFF9DE69:aAb12_1
  FFF14FA9  6683              mov.l   #8, r3
  FFF14FAB  7F8F              smovf
  FFF14FAD  2E41              bra.b   loc_FFF14FEE  ; XREF OUT: 0xFFF14FEE:loc_FFF14FEE
  FFF14FAF  72919600          add     #96h, r9, r1
  FFF14FB3  FB2272DEF9FF      mov.l   #aAb12_2, r2; "AB12    "  ; XREF OUT: 0xFFF9DE72:aAb12_2
  FFF14FB9  6683              mov.l   #8, r3
  FFF14FBB  7F8F              smovf
  FFF14FBD  2E31              bra.b   loc_FFF14FEE  ; XREF OUT: 0xFFF14FEE:loc_FFF14FEE
  FFF14FBF  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF14FC5  59E514            movu.b  14h[r14], r5
  FFF14FC8  6135              cmp     #3, r5
  FFF14FCA  2016              beq.b   loc_FFF14FE0  ; XREF OUT: 0xFFF14FE0:loc_FFF14FE0
  FFF14FCC  6165              cmp     #6, r5
  FFF14FCE  2012              beq.b   loc_FFF14FE0  ; XREF OUT: 0xFFF14FE0:loc_FFF14FE0
  FFF14FD0  72919600          add     #96h, r9, r1
  FFF14FD4  FB2272DEF9FF      mov.l   #aAb12_2, r2; "AB12    "  ; XREF OUT: 0xFFF9DE72:aAb12_2
  FFF14FDA  6683              mov.l   #8, r3
  FFF14FDC  7F8F              smovf
  FFF14FDE  2E10              bra.b   loc_FFF14FEE  ; XREF OUT: 0xFFF14FEE:loc_FFF14FEE
loc_FFF14FE0:
  ; XREF IN: 0xFFF14FCA(Code_Near_Jump), 0xFFF14FCE(Code_Near_Jump)
  FFF14FE0  72919600          add     #96h, r9, r1
  FFF14FE4  FB2269DEF9FF      mov.l   #aAb12_1, r2; "ab12    "  ; XREF OUT: 0xFFF9DE69:aAb12_1
  FFF14FEA  6683              mov.l   #8, r3
  FFF14FEC  7F8F              smovf
loc_FFF14FEE:
  ; XREF IN: 0xFFF14F1B(Code_Near_Jump), 0xFFF14F57(Code_Near_Jump), 0xFFF14F68(Code_Near_Jump), 0xFFF14F8D(Code_Near_Jump), 0xFFF14F9D(Code_Near_Jump), 0xFFF14FAD(Code_Near_Jump), 0xFFF14FBD(Code_Near_Jump), 0xFFF14FDE(Code_Near_Jump)
  FFF14FEE  F197AE            bset    #7, 0AEh[r9].b
  FFF14FF1  F19DAE            bclr    #5, 0AEh[r9].b
  FFF14FF4  EFD1              mov.l   r13, r1
  FFF14FF6  FB227BDEF9FF      mov.l   #unk_FFF9DE7B, r2  ; XREF OUT: 0xFFF9DE7B:unk_FFF9DE7B
  FFF14FFC  6633              mov.l   #3, r3
  FFF14FFE  7F8F              smovf
  FFF15000  F994BB01          mov.b   #1, 0BBh[r9]
  FFF15004  F196AE            bset    #6, 0AEh[r9].b
  FFF15007  F19CAE            bclr    #4, 0AEh[r9].b
  FFF1500A  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF15010  59E50D            movu.b  0Dh[r14], r5
  FFF15013  6185              cmp     #8, r5
  FFF15015  2A4A              bgt.b   loc_FFF1505F  ; XREF OUT: 0xFFF1505F:loc_FFF1505F
  FFF15017  F994BC00          mov.b   #0, 0BCh[r9]
  FFF1501B  FB62E4050000      mov.l   #byte_5E4, r6  ; XREF OUT: 0x000005E4:byte_5E4
  FFF15021  B36B              movu.b  0Dh[r6], r3
  FFF15023  FB425CF1F7FF      mov.l   #unk_FFF7F15C, r4  ; XREF OUT: 0xFFF7F15C:unk_FFF7F15C
  FFF15029  6C33              shll    #3, r3
  FFF1502B  4B34              add     r3, r4
  FFF1502D  A84A              mov.l   4[r4], r2
  FFF1502F  5843              movu.b  [r4], r3
  FFF15031  EFB1              mov.l   r11, r1
  FFF15033  7F8F              smovf
  FFF15035  F193AE            bset    #3, 0AEh[r9].b
  FFF15038  B36D              movu.b  0Dh[r6], r5
  FFF1503A  6105              cmp     #0, r5
  FFF1503C  3BCC05            bne.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
  FFF1503F  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF15045  59E502            movu.b  2[r14], r5
  FFF15048  6105              cmp     #0, r5
  FFF1504A  3ABE05            beq.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
  FFF1504D  EFB1              mov.l   r11, r1
  FFF1504F  FB227FDEF9FF      mov.l   #unk_FFF9DE7F, r2  ; XREF OUT: 0xFFF9DE7F:unk_FFF9DE7F
  FFF15055  6663              mov.l   #6, r3
  FFF15057  7F8F              smovf
  FFF15059  F19BAE            bclr    #3, 0AEh[r9].b
  FFF1505C  38AC05            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF1505F:
  ; XREF IN: 0xFFF15015(Code_Near_Jump)
  FFF1505F  6195              cmp     #9, r5
  FFF15061  2044              beq.b   loc_FFF150A5  ; XREF OUT: 0xFFF150A5:loc_FFF150A5
  FFF15063  61A5              cmp     #0Ah, r5
  FFF15065  2040              beq.b   loc_FFF150A5  ; XREF OUT: 0xFFF150A5:loc_FFF150A5
  FFF15067  61B5              cmp     #0Bh, r5
  FFF15069  2012              beq.b   loc_FFF1507B  ; XREF OUT: 0xFFF1507B:loc_FFF1507B
  FFF1506B  61C5              cmp     #0Ch, r5
  FFF1506D  200E              beq.b   loc_FFF1507B  ; XREF OUT: 0xFFF1507B:loc_FFF1507B
  FFF1506F  61D5              cmp     #0Dh, r5
  FFF15071  12                beq.s   loc_FFF1507B  ; XREF OUT: 0xFFF1507B:loc_FFF1507B
  FFF15072  61E5              cmp     #0Eh, r5
  FFF15074  17                beq.s   loc_FFF1507B  ; XREF OUT: 0xFFF1507B:loc_FFF1507B
  FFF15075  F19EAE            bclr    #6, 0AEh[r9].b
  FFF15078  389005            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF1507B:
  ; XREF IN: 0xFFF15069(Code_Near_Jump), 0xFFF1506D(Code_Near_Jump), 0xFFF15071(Code_Near_Jump), 0xFFF15074(Code_Near_Jump)
  FFF1507B  EFB1              mov.l   r11, r1
  FFF1507D  611A              cmp     #1, r10
  FFF1507F  2112              bne.b   loc_FFF15091  ; XREF OUT: 0xFFF15091:loc_FFF15091
  FFF15081  FB2294DEF9FF      mov.l   #unk_FFF9DE94, r2  ; XREF OUT: 0xFFF9DE94:unk_FFF9DE94
  FFF15087  6663              mov.l   #6, r3
  FFF15089  7F8F              smovf
  FFF1508B  F994BC00          mov.b   #0, 0BCh[r9]
  FFF1508F  2E10              bra.b   loc_FFF1509F  ; XREF OUT: 0xFFF1509F:loc_FFF1509F
loc_FFF15091:
  ; XREF IN: 0xFFF1507F(Code_Near_Jump)
  FFF15091  FB229BDEF9FF      mov.l   #aSymb, r2; "SYMB  "  ; XREF OUT: 0xFFF9DE9B:aSymb
  FFF15097  6663              mov.l   #6, r3
  FFF15099  7F8F              smovf
  FFF1509B  F994BC01          mov.b   #1, 0BCh[r9]
loc_FFF1509F:
  ; XREF IN: 0xFFF1508F(Code_Near_Jump)
  FFF1509F  F19BAE            bclr    #3, 0AEh[r9].b
  FFF150A2  386605            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF150A5:
  ; XREF IN: 0xFFF15061(Code_Near_Jump), 0xFFF15065(Code_Near_Jump)
  FFF150A5  F994BC01          mov.b   #1, 0BCh[r9]
  FFF150A9  FB8240050000      mov.l   #byte_540, r8  ; XREF OUT: 0x00000540:byte_540
  FFF150AF  5885              movu.b  [r8], r5
  FFF150B1  61F5              cmp     #0Fh, r5
  FFF150B3  2114              bne.b   loc_FFF150C7  ; XREF OUT: 0xFFF150C7:loc_FFF150C7
  FFF150B5  EFB1              mov.l   r11, r1
  FFF150B7  FB2286DEF9FF      mov.l   #aCq, r2; "CQ    "  ; XREF OUT: 0xFFF9DE86:aCq
  FFF150BD  6663              mov.l   #6, r3
  FFF150BF  7F8F              smovf
  FFF150C1  F19BAE            bclr    #3, 0AEh[r9].b
  FFF150C4  384405            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF150C7:
  ; XREF IN: 0xFFF150B3(Code_Near_Jump)
  FFF150C7  6175              cmp     #7, r5
  FFF150C9  2114              bne.b   loc_FFF150DD  ; XREF OUT: 0xFFF150DD:loc_FFF150DD
  FFF150CB  EFB1              mov.l   r11, r1
  FFF150CD  FB228DDEF9FF      mov.l   #aGw, r2; "GW    "  ; XREF OUT: 0xFFF9DE8D:aGw
  FFF150D3  6663              mov.l   #6, r3
  FFF150D5  7F8F              smovf
  FFF150D7  F19BAE            bclr    #3, 0AEh[r9].b
  FFF150DA  382E05            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF150DD:
  ; XREF IN: 0xFFF150C9(Code_Near_Jump)
  FFF150DD  F19EAE            bclr    #6, 0AEh[r9].b
  FFF150E0  382805            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF150E3:
  ; XREF IN: 0xFFF14C70(Code_Near_Jump)
  FFF150E3  F19605            bset    #6, 5[r9].b
  FFF150E6  F19705            bset    #7, 5[r9].b
  FFF150E9  F9940200          mov.b   #0, 2[r9]
  FFF150ED  F19F06            bclr    #7, 6[r9].b
  FFF150F0  F19E06            bclr    #6, 6[r9].b
  FFF150F3  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF150F9  F457              btst    #7, [r5].b
  FFF150FB  FCDB52            scgeu.l r5
  FFF150FE  FB221CA80000      mov.l   #byte_A81C, r2  ; XREF OUT: 0x0000A81C:byte_A81C
  FFF15104  4425              cmp     [r2], r5
  FFF15106  1E                bne.s   loc_FFF1510C  ; XREF OUT: 0xFFF1510C:loc_FFF1510C
  FFF15107  F9940302          mov.b   #2, 3[r9]
  FFF1510B  0D                bra.s   loc_FFF15110  ; XREF OUT: 0xFFF15110:loc_FFF15110
loc_FFF1510C:
  ; XREF IN: 0xFFF15106(Code_Near_Jump)
  FFF1510C  F9940300          mov.b   #0, 3[r9]
loc_FFF15110:
  ; XREF IN: 0xFFF1510B(Code_Near_Jump)
  FFF15110  F19EAE            bclr    #6, 0AEh[r9].b
  FFF15113  FB62E4050000      mov.l   #byte_5E4, r6  ; XREF OUT: 0x000005E4:byte_5E4
  FFF15119  59656D            movu.b  6Dh[r6], r5
  FFF1511C  A08F              mov.l   r7, 10h+var_4[sp]
  FFF1511E  6115              cmp     #1, r5
  FFF15120  2028              beq.b   loc_FFF15148  ; XREF OUT: 0xFFF15148:loc_FFF15148
  FFF15122  6125              cmp     #2, r5
  FFF15124  3AFB00            beq.w   loc_FFF1521F  ; XREF OUT: 0xFFF1521F:loc_FFF1521F
  FFF15127  6135              cmp     #3, r5
  FFF15129  3A4A01            beq.w   loc_FFF15273  ; XREF OUT: 0xFFF15273:loc_FFF15273
  FFF1512C  6155              cmp     #5, r5
  FFF1512E  3A9901            beq.w   loc_FFF152C7  ; XREF OUT: 0xFFF152C7:loc_FFF152C7
  FFF15131  6145              cmp     #4, r5
  FFF15133  3AEF01            beq.w   loc_FFF15322  ; XREF OUT: 0xFFF15322:loc_FFF15322
  FFF15136  6165              cmp     #6, r5
  FFF15138  3AC902            beq.w   loc_FFF15401  ; XREF OUT: 0xFFF15401:loc_FFF15401
  FFF1513B  6175              cmp     #7, r5
  FFF1513D  3A7003            beq.w   loc_FFF154AD  ; XREF OUT: 0xFFF154AD:loc_FFF154AD
  FFF15140  6185              cmp     #8, r5
  FFF15142  3A2B04            beq.w   loc_FFF1556D  ; XREF OUT: 0xFFF1556D:loc_FFF1556D
  FFF15145  38C304            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF15148:
  ; XREF IN: 0xFFF15120(Code_Near_Jump)
  FFF15148  F9944D17          mov.b   #17h, 4Dh[r9]
  FFF1514C  F19F05            bclr    #7, 5[r9].b
  FFF1514F  6612              mov.l   #1, r2
  FFF15151  EF21              mov.l   r2, r1
  FFF15153  39FBF9            bsr.w   sub_FFF14B4E  ; XREF OUT: 0xFFF14B4E:sub_FFF14B4E
  FFF15156  F9940201          mov.b   #1, 2[r9]
  FFF1515A  6608              mov.l   #0, r8
loc_FFF1515C:
  ; XREF IN: 0xFFF1518A(Code_Near_Jump)
  FFF1515C  EF85              mov.l   r8, r5
  FFF1515E  FD748503          div     #3, r5
  FFF15162  6335              mul     #3, r5
  FFF15164  717601            add     #1, r7, r6
  FFF15167  FF0458            sub     r5, r8, r4
  FFF1516A  210C              bne.b   loc_FFF15176  ; XREF OUT: 0xFFF15176:loc_FFF15176
  FFF1516C  6108              cmp     #0, r8
  FFF1516E  10                beq.s   loc_FFF15176  ; XREF OUT: 0xFFF15176:loc_FFF15176
  FFF1516F  F8742E            mov.b   #2Eh, [r7] ; '.'
  FFF15172  EF67              mov.l   r6, r7
  FFF15174  6216              add     #1, r6
loc_FFF15176:
  ; XREF IN: 0xFFF1516A(Code_Near_Jump), 0xFFF1516E(Code_Near_Jump)
  FFF15176  FB320C060000      mov.l   #byte_60C, r3  ; XREF OUT: 0x0000060C:byte_60C
  FFF1517C  FEC832            movu.b  [r8, r3], r2
  FFF1517F  EF71              mov.l   r7, r1
  FFF15181  6218              add     #1, r8
  FFF15183  39B1F9            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF15186  EF67              mov.l   r6, r7
  FFF15188  6198              cmp     #9, r8
  FFF1518A  29D2              blt.b   loc_FFF1515C  ; XREF OUT: 0xFFF1515C:loc_FFF1515C
  FFF1518C  75452D            mov.l   #2Dh, r5 ; '-'
  FFF1518F  FD2075            mov.b   r5, [r7+]
  FFF15192  6608              mov.l   #0, r8
loc_FFF15194:
  ; XREF IN: 0xFFF151C2(Code_Near_Jump)
  FFF15194  EF85              mov.l   r8, r5
  FFF15196  FD748503          div     #3, r5
  FFF1519A  6335              mul     #3, r5
  FFF1519C  717601            add     #1, r7, r6
  FFF1519F  FF0458            sub     r5, r8, r4
  FFF151A2  210C              bne.b   loc_FFF151AE  ; XREF OUT: 0xFFF151AE:loc_FFF151AE
  FFF151A4  6108              cmp     #0, r8
  FFF151A6  10                beq.s   loc_FFF151AE  ; XREF OUT: 0xFFF151AE:loc_FFF151AE
  FFF151A7  F8742E            mov.b   #2Eh, [r7] ; '.'
  FFF151AA  EF67              mov.l   r6, r7
  FFF151AC  6216              add     #1, r6
loc_FFF151AE:
  ; XREF IN: 0xFFF151A2(Code_Near_Jump), 0xFFF151A6(Code_Near_Jump)
  FFF151AE  FB322A060000      mov.l   #byte_62A, r3  ; XREF OUT: 0x0000062A:byte_62A
  FFF151B4  FEC832            movu.b  [r8, r3], r2
  FFF151B7  EF71              mov.l   r7, r1
  FFF151B9  6218              add     #1, r8
  FFF151BB  3979F9            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF151BE  EF67              mov.l   r6, r7
  FFF151C0  6198              cmp     #9, r8
  FFF151C2  29D2              blt.b   loc_FFF15194  ; XREF OUT: 0xFFF15194:loc_FFF15194
  FFF151C4  FBE2E4050000      mov.l   #byte_5E4, r14  ; XREF OUT: 0x000005E4:byte_5E4
  FFF151CA  59E56C            movu.b  6Ch[r14], r5
  FFF151CD  A08F              mov.l   r7, 10h+var_4[sp]
  FFF151CF  6105              cmp     #0, r5
  FFF151D1  2118              bne.b   loc_FFF151E9  ; XREF OUT: 0xFFF151E9:loc_FFF151E9
  FFF151D3  59E469            movu.b  69h[r14], r4
  FFF151D6  EF45              mov.l   r4, r5
  FFF151D8  FD748503          div     #3, r5
  FFF151DC  4B45              add     r4, r5
  FFF151DE  C79504            mov.b   r5, 4[r9]
  FFF151E1  F19706            bset    #7, 6[r9].b
  FFF151E4  F19E06            bclr    #6, 6[r9].b
  FFF151E7  2E1F              bra.b   loc_FFF15206  ; XREF OUT: 0xFFF15206:loc_FFF15206
loc_FFF151E9:
  ; XREF IN: 0xFFF151D1(Code_Near_Jump)
  FFF151E9  FBB24C060000      mov.l   #byte_64C, r11  ; XREF OUT: 0x0000064C:byte_64C
  FFF151EF  59B401            movu.b  1[r11], r4
  FFF151F2  EF45              mov.l   r4, r5
  FFF151F4  FD748503          div     #3, r5
  FFF151F8  4B45              add     r4, r5
  FFF151FA  A884              mov.l   10h+var_8[sp], r4
  FFF151FC  62C5              add     #0Ch, r5
  FFF151FE  8145              mov.b   r5, 4[r4]
  FFF15200  F14F06            bclr    #7, 6[r4].b
  FFF15203  F14606            bset    #6, 6[r4].b
loc_FFF15206:
  ; XREF IN: 0xFFF151E7(Code_Near_Jump)
  FFF15206  A885              mov.l   10h+var_8[sp], r5
  FFF15208  FB22A2DEF9FF      mov.l   #asc_FFF9DEA2, r2; "<>    "  ; XREF OUT: 0xFFF9DEA2:asc_FFF9DEA2
  FFF1520E  F157AE            bset    #7, 0AEh[r5].b
  FFF15211  F15DAE            bclr    #5, 0AEh[r5].b
  FFF15214  7251AF00          add     #0AFh, r5, r1
  FFF15218  6663              mov.l   #6, r3
  FFF1521A  7F8F              smovf
  FFF1521C  38EC03            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF1521F:
  ; XREF IN: 0xFFF15124(Code_Near_Jump)
  FFF1521F  FBB24C060000      mov.l   #byte_64C, r11  ; XREF OUT: 0x0000064C:byte_64C
  FFF15225  58B5              movu.b  [r11], r5
  FFF15227  ED0A02            mov.l   10h+var_8[sp], r10
  FFF1522A  6225              add     #2, r5
  FFF1522C  6612              mov.l   #1, r2
  FFF1522E  C7A54D            mov.b   r5, 4Dh[r10]
  FFF15231  EF21              mov.l   r2, r1
  FFF15233  391BF9            bsr.w   sub_FFF14B4E  ; XREF OUT: 0xFFF14B4E:sub_FFF14B4E
  FFF15236  A889              mov.l   10h+var_4[sp], r1
  FFF15238  6606              mov.l   #0, r6
loc_FFF1523A:
  ; XREF IN: 0xFFF15266(Code_Near_Jump)
  FFF1523A  EF65              mov.l   r6, r5
  FFF1523C  FD748503          div     #3, r5
  FFF15240  6335              mul     #3, r5
  FFF15242  711701            add     #1, r1, r7
  FFF15245  FF0456            sub     r5, r6, r4
  FFF15248  210C              bne.b   loc_FFF15254  ; XREF OUT: 0xFFF15254:loc_FFF15254
  FFF1524A  6106              cmp     #0, r6
  FFF1524C  10                beq.s   loc_FFF15254  ; XREF OUT: 0xFFF15254:loc_FFF15254
  FFF1524D  F8142E            mov.b   #2Eh, [r1] ; '.'
  FFF15250  EF71              mov.l   r7, r1
  FFF15252  6217              add     #1, r7
loc_FFF15254:
  ; XREF IN: 0xFFF15248(Code_Near_Jump), 0xFFF1524C(Code_Near_Jump)
  FFF15254  FB320C060000      mov.l   #byte_60C, r3  ; XREF OUT: 0x0000060C:byte_60C
  FFF1525A  FEC632            movu.b  [r6, r3], r2
  FFF1525D  6216              add     #1, r6
  FFF1525F  39D5F8            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF15262  EF71              mov.l   r7, r1
  FFF15264  61A6              cmp     #0Ah, r6
  FFF15266  29D4              blt.b   loc_FFF1523A  ; XREF OUT: 0xFFF1523A:loc_FFF1523A
  FFF15268  59B401            movu.b  1[r11], r4
  FFF1526B  EF45              mov.l   r4, r5
  FFF1526D  FD748503          div     #3, r5
  FFF15271  2E52              bra.b   loc_FFF152C3  ; XREF OUT: 0xFFF152C3:loc_FFF152C3
loc_FFF15273:
  ; XREF IN: 0xFFF15129(Code_Near_Jump)
  FFF15273  FBB24C060000      mov.l   #byte_64C, r11  ; XREF OUT: 0x0000064C:byte_64C
  FFF15279  58B5              movu.b  [r11], r5
  FFF1527B  ED0A02            mov.l   10h+var_8[sp], r10
  FFF1527E  6225              add     #2, r5
  FFF15280  6612              mov.l   #1, r2
  FFF15282  C7A54D            mov.b   r5, 4Dh[r10]
  FFF15285  EF21              mov.l   r2, r1
  FFF15287  39C7F8            bsr.w   sub_FFF14B4E  ; XREF OUT: 0xFFF14B4E:sub_FFF14B4E
  FFF1528A  A889              mov.l   10h+var_4[sp], r1
  FFF1528C  6608              mov.l   #0, r8
  FFF1528E  66A9              mov.l   #0Ah, r9
  FFF15290  FB620C060000      mov.l   #byte_60C, r6  ; XREF OUT: 0x0000060C:byte_60C
loc_FFF15296:
  ; XREF IN: 0xFFF152B2(Code_Near_Jump)
  FFF15296  711701            add     #1, r1, r7
  FFF15299  6148              cmp     #4, r8
  FFF1529B  14                beq.s   loc_FFF1529F  ; XREF OUT: 0xFFF1529F:loc_FFF1529F
  FFF1529C  6178              cmp     #7, r8
  FFF1529E  18                bne.s   loc_FFF152A6  ; XREF OUT: 0xFFF152A6:loc_FFF152A6
loc_FFF1529F:
  ; XREF IN: 0xFFF1529B(Code_Near_Jump)
  FFF1529F  F8142E            mov.b   #2Eh, [r1] ; '.'
  FFF152A2  EF71              mov.l   r7, r1
  FFF152A4  6217              add     #1, r7
loc_FFF152A6:
  ; XREF IN: 0xFFF1529E(Code_Near_Jump)
  FFF152A6  FD3862            movu.b  [r6+], r2
  FFF152A9  6218              add     #1, r8
  FFF152AB  3989F8            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF152AE  EF71              mov.l   r7, r1
  FFF152B0  6019              sub     #1, r9
  FFF152B2  21E4              bne.b   loc_FFF15296  ; XREF OUT: 0xFFF15296:loc_FFF15296
  FFF152B4  59B401            movu.b  1[r11], r4
  FFF152B7  6605              mov.l   #0, r5
  FFF152B9  6104              cmp     #0, r4
  FFF152BB  10                beq.s   loc_FFF152C3  ; XREF OUT: 0xFFF152C3:loc_FFF152C3
  FFF152BC  7145FF            add     #-1, r4, r5
  FFF152BF  FD748503          div     #3, r5
loc_FFF152C3:
  ; XREF IN: 0xFFF15271(Code_Near_Jump), 0xFFF152BB(Code_Near_Jump)
  FFF152C3  4B45              add     r4, r5
  FFF152C5  2E57              bra.b   loc_FFF1531C  ; XREF OUT: 0xFFF1531C:loc_FFF1531C
loc_FFF152C7:
  ; XREF IN: 0xFFF1512E(Code_Near_Jump)
  FFF152C7  FBB24C060000      mov.l   #byte_64C, r11  ; XREF OUT: 0x0000064C:byte_64C
  FFF152CD  58B5              movu.b  [r11], r5
  FFF152CF  ED0A02            mov.l   10h+var_8[sp], r10
  FFF152D2  6225              add     #2, r5
  FFF152D4  6612              mov.l   #1, r2
  FFF152D6  C7A54D            mov.b   r5, 4Dh[r10]
  FFF152D9  EF21              mov.l   r2, r1
  FFF152DB  3973F8            bsr.w   sub_FFF14B4E  ; XREF OUT: 0xFFF14B4E:sub_FFF14B4E
  FFF152DE  A889              mov.l   10h+var_4[sp], r1
  FFF152E0  6606              mov.l   #0, r6
  FFF152E2  2E22              bra.b   loc_FFF15304  ; XREF OUT: 0xFFF15304:loc_FFF15304
loc_FFF152E4:
  ; XREF IN: 0xFFF15308(Code_Near_Jump)
  FFF152E4  711701            add     #1, r1, r7
  FFF152E7  6126              cmp     #2, r6
  FFF152E9  14                beq.s   loc_FFF152ED  ; XREF OUT: 0xFFF152ED:loc_FFF152ED
  FFF152EA  6156              cmp     #5, r6
  FFF152EC  18                bne.s   loc_FFF152F4  ; XREF OUT: 0xFFF152F4:loc_FFF152F4
loc_FFF152ED:
  ; XREF IN: 0xFFF152E9(Code_Near_Jump)
  FFF152ED  F8142E            mov.b   #2Eh, [r1] ; '.'
  FFF152F0  EF71              mov.l   r7, r1
  FFF152F2  6217              add     #1, r7
loc_FFF152F4:
  ; XREF IN: 0xFFF152EC(Code_Near_Jump)
  FFF152F4  FB520C060000      mov.l   #byte_60C, r5  ; XREF OUT: 0x0000060C:byte_60C
  FFF152FA  FEC652            movu.b  [r6, r5], r2
  FFF152FD  6216              add     #1, r6
  FFF152FF  3935F8            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF15302  EF71              mov.l   r7, r1
loc_FFF15304:
  ; XREF IN: 0xFFF152E2(Code_Near_Jump)
  FFF15304  5B66              movu.b  r6, r6
  FFF15306  44B6              cmp     [r11], r6
  FFF15308  29DC              blt.b   loc_FFF152E4  ; XREF OUT: 0xFFF152E4:loc_FFF152E4
  FFF1530A  59B401            movu.b  1[r11], r4
  FFF1530D  6625              mov.l   #2, r5
  FFF1530F  6154              cmp     #5, r4
  FFF15311  11                beq.s   loc_FFF1531A  ; XREF OUT: 0xFFF1531A:loc_FFF1531A
  FFF15312  6605              mov.l   #0, r5
  FFF15314  6124              cmp     #2, r4
  FFF15316  2904              blt.b   loc_FFF1531A  ; XREF OUT: 0xFFF1531A:loc_FFF1531A
  FFF15318  6615              mov.l   #1, r5
loc_FFF1531A:
  ; XREF IN: 0xFFF15311(Code_Near_Jump), 0xFFF15316(Code_Near_Jump)
  FFF1531A  4B45              add     r4, r5
loc_FFF1531C:
  ; XREF IN: 0xFFF152C5(Code_Near_Jump)
  FFF1531C  C7A504            mov.b   r5, 4[r10]
  FFF1531F  38DC00            bra.w   loc_FFF153FB  ; XREF OUT: 0xFFF153FB:loc_FFF153FB
loc_FFF15322:
  ; XREF IN: 0xFFF15133(Code_Near_Jump)
  FFF15322  FBB24C060000      mov.l   #byte_64C, r11  ; XREF OUT: 0x0000064C:byte_64C
  FFF15328  58B5              movu.b  [r11], r5
  FFF1532A  ED0A02            mov.l   10h+var_8[sp], r10
  FFF1532D  6265              add     #6, r5
  FFF1532F  6612              mov.l   #1, r2
  FFF15331  C7A54D            mov.b   r5, 4Dh[r10]
  FFF15334  EF21              mov.l   r2, r1
  FFF15336  3918F8            bsr.w   sub_FFF14B4E  ; XREF OUT: 0xFFF14B4E:sub_FFF14B4E
  FFF15339  FB8240050000      mov.l   #byte_540, r8  ; XREF OUT: 0x00000540:byte_540
  FFF1533F  5885              movu.b  [r8], r5
  FFF15341  755522            cmp     #22h, r5 ; '"'
  FFF15344  2117              bne.b   loc_FFF1535B  ; XREF OUT: 0xFFF1535B:loc_FFF1535B
  FFF15346  59B506            movu.b  6[r11], r5
  FFF15349  6105              cmp     #0, r5
  FFF1534B  1F                bne.s   loc_FFF15352  ; XREF OUT: 0xFFF15352:loc_FFF15352
  FFF1534C  A88D              mov.l   10h+var_4[sp], r5
  FFF1534E  F8542B            mov.b   #2Bh, [r5] ; '+'
  FFF15351  0E                bra.s   loc_FFF15357  ; XREF OUT: 0xFFF15357:loc_FFF15357
loc_FFF15352:
  ; XREF IN: 0xFFF1534B(Code_Near_Jump)
  FFF15352  A88D              mov.l   10h+var_4[sp], r5
  FFF15354  F85414            mov.b   #14h, [r5]
loc_FFF15357:
  ; XREF IN: 0xFFF15351(Code_Near_Jump)
  FFF15357  6215              add     #1, r5
  FFF15359  A08D              mov.l   r5, 10h+var_4[sp]
loc_FFF1535B:
  ; XREF IN: 0xFFF15344(Code_Near_Jump)
  FFF1535B  6606              mov.l   #0, r6
  FFF1535D  A889              mov.l   10h+var_4[sp], r1
  FFF1535F  2E2F              bra.b   loc_FFF1538E  ; XREF OUT: 0xFFF1538E:loc_FFF1538E
loc_FFF15361:
  ; XREF IN: 0xFFF15392(Code_Near_Jump)
  FFF15361  711701            add     #1, r1, r7
  FFF15364  6116              cmp     #1, r6
  FFF15366  18                bne.s   loc_FFF1536E  ; XREF OUT: 0xFFF1536E:loc_FFF1536E
  FFF15367  F8142E            mov.b   #2Eh, [r1] ; '.'
  FFF1536A  EF71              mov.l   r7, r1
  FFF1536C  6217              add     #1, r7
loc_FFF1536E:
  ; XREF IN: 0xFFF15366(Code_Near_Jump)
  FFF1536E  5885              movu.b  [r8], r5
  FFF15370  6195              cmp     #9, r5
  FFF15372  210C              bne.b   loc_FFF1537E  ; XREF OUT: 0xFFF1537E:loc_FFF1537E
  FFF15374  6146              cmp     #4, r6
  FFF15376  18                bne.s   loc_FFF1537E  ; XREF OUT: 0xFFF1537E:loc_FFF1537E
  FFF15377  F8142E            mov.b   #2Eh, [r1] ; '.'
  FFF1537A  EF71              mov.l   r7, r1
  FFF1537C  6217              add     #1, r7
loc_FFF1537E:
  ; XREF IN: 0xFFF15372(Code_Near_Jump), 0xFFF15376(Code_Near_Jump)
  FFF1537E  FB520C060000      mov.l   #byte_60C, r5  ; XREF OUT: 0x0000060C:byte_60C
  FFF15384  FEC652            movu.b  [r6, r5], r2
  FFF15387  6216              add     #1, r6
  FFF15389  39ABF7            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF1538C  EF71              mov.l   r7, r1
loc_FFF1538E:
  ; XREF IN: 0xFFF1535F(Code_Near_Jump)
  FFF1538E  5B66              movu.b  r6, r6
  FFF15390  44B6              cmp     [r11], r6
  FFF15392  29CF              blt.b   loc_FFF15361  ; XREF OUT: 0xFFF15361:loc_FFF15361
  FFF15394  5884              movu.b  [r8], r4
  FFF15396  755422            cmp     #22h, r4 ; '"'
  FFF15399  16                beq.s   loc_FFF1539F  ; XREF OUT: 0xFFF1539F:loc_FFF1539F
  FFF1539A  755421            cmp     #21h, r4 ; '!'
  FFF1539D  210C              bne.b   loc_FFF153A9  ; XREF OUT: 0xFFF153A9:loc_FFF153A9
loc_FFF1539F:
  ; XREF IN: 0xFFF15399(Code_Near_Jump)
  FFF1539F  FB42A9DEF9FF      mov.l   #aMhz, r4; " MHz"  ; XREF OUT: 0xFFF9DEA9:aMhz
  FFF153A5  E041              mov.l   [r4], [r1]
  FFF153A7  5884              movu.b  [r8], r4
loc_FFF153A9:
  ; XREF IN: 0xFFF1539D(Code_Near_Jump)
  FFF153A9  755422            cmp     #22h, r4 ; '"'
  FFF153AC  210D              bne.b   loc_FFF153B9  ; XREF OUT: 0xFFF153B9:loc_FFF153B9
  FFF153AE  59B501            movu.b  1[r11], r5
  FFF153B1  6616              mov.l   #1, r6
  FFF153B3  6115              cmp     #1, r5
  FFF153B5  2904              blt.b   loc_FFF153B9  ; XREF OUT: 0xFFF153B9:loc_FFF153B9
  FFF153B7  6626              mov.l   #2, r6
loc_FFF153B9:
  ; XREF IN: 0xFFF153AC(Code_Near_Jump), 0xFFF153B5(Code_Near_Jump)
  FFF153B9  6194              cmp     #9, r4
  FFF153BB  2110              bne.b   loc_FFF153CB  ; XREF OUT: 0xFFF153CB:loc_FFF153CB
  FFF153BD  59B501            movu.b  1[r11], r5
  FFF153C0  6145              cmp     #4, r5
  FFF153C2  1C                bne.s   loc_FFF153C6  ; XREF OUT: 0xFFF153C6:loc_FFF153C6
  FFF153C3  6626              mov.l   #2, r6
  FFF153C5  0E                bra.s   loc_FFF153CB  ; XREF OUT: 0xFFF153CB:loc_FFF153CB
loc_FFF153C6:
  ; XREF IN: 0xFFF153C2(Code_Near_Jump)
  FFF153C6  6115              cmp     #1, r5
  FFF153C8  FCDB68            scge.l  r6
loc_FFF153CB:
  ; XREF IN: 0xFFF153BB(Code_Near_Jump), 0xFFF153C5(Code_Near_Jump)
  FFF153CB  755421            cmp     #21h, r4 ; '!'
  FFF153CE  19                bne.s   loc_FFF153D7  ; XREF OUT: 0xFFF153D7:loc_FFF153D7
  FFF153CF  59B501            movu.b  1[r11], r5
  FFF153D2  6115              cmp     #1, r5
  FFF153D4  FCDB68            scge.l  r6
loc_FFF153D7:
  ; XREF IN: 0xFFF153CE(Code_Near_Jump)
  FFF153D7  49B601            add     1[r11], r6
  FFF153DA  C7A604            mov.b   r6, 4[r10]
  FFF153DD  5885              movu.b  [r8], r5
  FFF153DF  755522            cmp     #22h, r5 ; '"'
  FFF153E2  2119              bne.b   loc_FFF153FB  ; XREF OUT: 0xFFF153FB:loc_FFF153FB
  FFF153E4  F1A7AE            bset    #7, 0AEh[r10].b
  FFF153E7  F1A5AE            bset    #5, 0AEh[r10].b
  FFF153EA  72A1AF00          add     #0AFh, r10, r1
  FFF153EE  FB22AEDEF9FF      mov.l   #unk_FFF9DEAE, r2  ; XREF OUT: 0xFFF9DEAE:unk_FFF9DEAE
  FFF153F4  6663              mov.l   #6, r3
  FFF153F6  7F8F              smovf
  FFF153F8  381002            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF153FB:
  ; XREF IN: 0xFFF1531F(Code_Near_Jump), 0xFFF153E2(Code_Near_Jump)
  FFF153FB  F1AFAE            bclr    #7, 0AEh[r10].b
  FFF153FE  380A02            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF15401:
  ; XREF IN: 0xFFF15138(Code_Near_Jump)
  FFF15401  FBB24C060000      mov.l   #byte_64C, r11  ; XREF OUT: 0x0000064C:byte_64C
  FFF15407  58B5              movu.b  [r11], r5
  FFF15409  A883              mov.l   10h+var_8[sp], r3
  FFF1540B  6245              add     #4, r5
  FFF1540D  C7354D            mov.b   r5, 4Dh[r3]
  FFF15410  6622              mov.l   #2, r2
  FFF15412  6611              mov.l   #1, r1
  FFF15414  393AF7            bsr.w   sub_FFF14B4E  ; XREF OUT: 0xFFF14B4E:sub_FFF14B4E
  FFF15417  FB720C060000      mov.l   #byte_60C, r7  ; XREF OUT: 0x0000060C:byte_60C
  FFF1541D  A88E              mov.l   10h+var_4[sp], r6
  FFF1541F  5872              movu.b  [r7], r2
  FFF15421  EF61              mov.l   r6, r1
  FFF15423  3911F7            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF15426  6216              add     #1, r6
  FFF15428  B07A              movu.b  1[r7], r2
  FFF1542A  EF61              mov.l   r6, r1
  FFF1542C  3908F7            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF1542F  6216              add     #1, r6
  FFF15431  754513            mov.l   #13h, r5
  FFF15434  FD2065            mov.b   r5, [r6+]
  FFF15437  B0F2              movu.b  2[r7], r2
  FFF15439  EF61              mov.l   r6, r1
  FFF1543B  39F9F6            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF1543E  6216              add     #1, r6
  FFF15440  B0FA              movu.b  3[r7], r2
  FFF15442  EF61              mov.l   r6, r1
  FFF15444  39F0F6            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF15447  FB8240050000      mov.l   #byte_540, r8  ; XREF OUT: 0x00000540:byte_540
  FFF1544D  598501            movu.b  1[r8], r5
  FFF15450  6216              add     #1, r6
  FFF15452  6105              cmp     #0, r5
  FFF15454  15                beq.s   loc_FFF15459  ; XREF OUT: 0xFFF15459:loc_FFF15459
  FFF15455  F86427            mov.b   #27h, [r6] ; '''
  FFF15458  0C                bra.s   loc_FFF1545C  ; XREF OUT: 0xFFF1545C:loc_FFF1545C
loc_FFF15459:
  ; XREF IN: 0xFFF15454(Code_Near_Jump)
  FFF15459  F8642E            mov.b   #2Eh, [r6] ; '.'
loc_FFF1545C:
  ; XREF IN: 0xFFF15458(Code_Near_Jump)
  FFF1545C  6216              add     #1, r6
  FFF1545E  B172              movu.b  4[r7], r2
  FFF15460  EF61              mov.l   r6, r1
  FFF15462  39D2F6            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF15465  6216              add     #1, r6
  FFF15467  B17A              movu.b  5[r7], r2
  FFF15469  EF61              mov.l   r6, r1
  FFF1546B  39C9F6            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF1546E  598501            movu.b  1[r8], r5
  FFF15471  6216              add     #1, r6
  FFF15473  6105              cmp     #0, r5
  FFF15475  15                beq.s   loc_FFF1547A  ; XREF OUT: 0xFFF1547A:loc_FFF1547A
  FFF15476  F86422            mov.b   #22h, [r6] ; '"'
  FFF15479  0C                bra.s   loc_FFF1547D  ; XREF OUT: 0xFFF1547D:loc_FFF1547D
loc_FFF1547A:
  ; XREF IN: 0xFFF15475(Code_Near_Jump)
  FFF1547A  F86427            mov.b   #27h, [r6] ; '''
loc_FFF1547D:
  ; XREF IN: 0xFFF15479(Code_Near_Jump)
  FFF1547D  59B506            movu.b  6[r11], r5
  FFF15480  6125              cmp     #2, r5
  FFF15482  1D                bne.s   loc_FFF15487  ; XREF OUT: 0xFFF15487:loc_FFF15487
  FFF15483  3C614E            mov.b   #4Eh, 1[r6] ; 'N'
  FFF15486  0C                bra.s   loc_FFF1548A  ; XREF OUT: 0xFFF1548A:loc_FFF1548A
loc_FFF15487:
  ; XREF IN: 0xFFF15482(Code_Near_Jump)
  FFF15487  3C6153            mov.b   #53h, 1[r6] ; 'S'
loc_FFF1548A:
  ; XREF IN: 0xFFF15486(Code_Near_Jump)
  FFF1548A  59B401            movu.b  1[r11], r4
  FFF1548D  A883              mov.l   10h+var_8[sp], r3
  FFF1548F  FDA145            shar    #1, r4, r5
  FFF15492  4B45              add     r4, r5
  FFF15494  8135              mov.b   r5, 4[r3]
  FFF15496  F137AE            bset    #7, 0AEh[r3].b
  FFF15499  F135AE            bset    #5, 0AEh[r3].b
  FFF1549C  7231AF00          add     #0AFh, r3, r1
  FFF154A0  FB22B5DEF9FF      mov.l   #aNS, r2; "N/S   "  ; XREF OUT: 0xFFF9DEB5:aNS
  FFF154A6  6663              mov.l   #6, r3
  FFF154A8  7F8F              smovf
  FFF154AA  385E01            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF154AD:
  ; XREF IN: 0xFFF1513D(Code_Near_Jump)
  FFF154AD  FBB24C060000      mov.l   #byte_64C, r11  ; XREF OUT: 0x0000064C:byte_64C
  FFF154B3  58B5              movu.b  [r11], r5
  FFF154B5  A883              mov.l   10h+var_8[sp], r3
  FFF154B7  6245              add     #4, r5
  FFF154B9  C7354D            mov.b   r5, 4Dh[r3]
  FFF154BC  6622              mov.l   #2, r2
  FFF154BE  6611              mov.l   #1, r1
  FFF154C0  398EF6            bsr.w   sub_FFF14B4E  ; XREF OUT: 0xFFF14B4E:sub_FFF14B4E
  FFF154C3  FB720C060000      mov.l   #byte_60C, r7  ; XREF OUT: 0x0000060C:byte_60C
  FFF154C9  A88E              mov.l   10h+var_4[sp], r6
  FFF154CB  5872              movu.b  [r7], r2
  FFF154CD  EF61              mov.l   r6, r1
  FFF154CF  3965F6            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF154D2  6216              add     #1, r6
  FFF154D4  B07A              movu.b  1[r7], r2
  FFF154D6  EF61              mov.l   r6, r1
  FFF154D8  395CF6            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF154DB  6216              add     #1, r6
  FFF154DD  B0F2              movu.b  2[r7], r2
  FFF154DF  EF61              mov.l   r6, r1
  FFF154E1  3953F6            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF154E4  6216              add     #1, r6
  FFF154E6  754513            mov.l   #13h, r5
  FFF154E9  FD2065            mov.b   r5, [r6+]
  FFF154EC  B0FA              movu.b  3[r7], r2
  FFF154EE  EF61              mov.l   r6, r1
  FFF154F0  3944F6            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF154F3  6216              add     #1, r6
  FFF154F5  B172              movu.b  4[r7], r2
  FFF154F7  EF61              mov.l   r6, r1
  FFF154F9  393BF6            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF154FC  FB8240050000      mov.l   #byte_540, r8  ; XREF OUT: 0x00000540:byte_540
  FFF15502  598501            movu.b  1[r8], r5
  FFF15505  6216              add     #1, r6
  FFF15507  6105              cmp     #0, r5
  FFF15509  15                beq.s   loc_FFF1550E  ; XREF OUT: 0xFFF1550E:loc_FFF1550E
  FFF1550A  F86427            mov.b   #27h, [r6] ; '''
  FFF1550D  0C                bra.s   loc_FFF15511  ; XREF OUT: 0xFFF15511:loc_FFF15511
loc_FFF1550E:
  ; XREF IN: 0xFFF15509(Code_Near_Jump)
  FFF1550E  F8642E            mov.b   #2Eh, [r6] ; '.'
loc_FFF15511:
  ; XREF IN: 0xFFF1550D(Code_Near_Jump)
  FFF15511  6216              add     #1, r6
  FFF15513  B17A              movu.b  5[r7], r2
  FFF15515  EF61              mov.l   r6, r1
  FFF15517  391DF6            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF1551A  6216              add     #1, r6
  FFF1551C  B1F2              movu.b  6[r7], r2
  FFF1551E  EF61              mov.l   r6, r1
  FFF15520  3914F6            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF15523  598501            movu.b  1[r8], r5
  FFF15526  6216              add     #1, r6
  FFF15528  6105              cmp     #0, r5
  FFF1552A  15                beq.s   loc_FFF1552F  ; XREF OUT: 0xFFF1552F:loc_FFF1552F
  FFF1552B  F86422            mov.b   #22h, [r6] ; '"'
  FFF1552E  0C                bra.s   loc_FFF15532  ; XREF OUT: 0xFFF15532:loc_FFF15532
loc_FFF1552F:
  ; XREF IN: 0xFFF1552A(Code_Near_Jump)
  FFF1552F  F86427            mov.b   #27h, [r6] ; '''
loc_FFF15532:
  ; XREF IN: 0xFFF1552E(Code_Near_Jump)
  FFF15532  59B506            movu.b  6[r11], r5
  FFF15535  6145              cmp     #4, r5
  FFF15537  1D                bne.s   loc_FFF1553C  ; XREF OUT: 0xFFF1553C:loc_FFF1553C
  FFF15538  3C6145            mov.b   #45h, 1[r6] ; 'E'
  FFF1553B  0C                bra.s   loc_FFF1553F  ; XREF OUT: 0xFFF1553F:loc_FFF1553F
loc_FFF1553C:
  ; XREF IN: 0xFFF15537(Code_Near_Jump)
  FFF1553C  3C6157            mov.b   #57h, 1[r6] ; 'W'
loc_FFF1553F:
  ; XREF IN: 0xFFF1553B(Code_Near_Jump)
  FFF1553F  59B401            movu.b  1[r11], r4
  FFF15542  6625              mov.l   #2, r5
  FFF15544  6154              cmp     #5, r4
  FFF15546  280A              bge.b   loc_FFF15550  ; XREF OUT: 0xFFF15550:loc_FFF15550
  FFF15548  6605              mov.l   #0, r5
  FFF1554A  6134              cmp     #3, r4
  FFF1554C  2904              blt.b   loc_FFF15550  ; XREF OUT: 0xFFF15550:loc_FFF15550
  FFF1554E  6615              mov.l   #1, r5
loc_FFF15550:
  ; XREF IN: 0xFFF15546(Code_Near_Jump), 0xFFF1554C(Code_Near_Jump)
  FFF15550  A883              mov.l   10h+var_8[sp], r3
  FFF15552  4B45              add     r4, r5
  FFF15554  8135              mov.b   r5, 4[r3]
  FFF15556  F137AE            bset    #7, 0AEh[r3].b
  FFF15559  F135AE            bset    #5, 0AEh[r3].b
  FFF1555C  7231AF00          add     #0AFh, r3, r1
  FFF15560  FB22BCDEF9FF      mov.l   #aEW, r2; "E/W   "  ; XREF OUT: 0xFFF9DEBC:aEW
  FFF15566  6663              mov.l   #6, r3
  FFF15568  7F8F              smovf
  FFF1556A  389E00            bra.w   loc_FFF15608  ; XREF OUT: 0xFFF15608:loc_FFF15608
loc_FFF1556D:
  ; XREF IN: 0xFFF15142(Code_Near_Jump)
  FFF1556D  FBB24C060000      mov.l   #byte_64C, r11  ; XREF OUT: 0x0000064C:byte_64C
  FFF15573  58B5              movu.b  [r11], r5
  FFF15575  ED0F02            mov.l   10h+var_8[sp], r15
  FFF15578  6235              add     #3, r5
  FFF1557A  C7F54D            mov.b   r5, 4Dh[r15]
  FFF1557D  6622              mov.l   #2, r2
  FFF1557F  6611              mov.l   #1, r1
  FFF15581  39CDF5            bsr.w   sub_FFF14B4E  ; XREF OUT: 0xFFF14B4E:sub_FFF14B4E
  FFF15584  A88F              mov.l   10h+var_4[sp], r7
  FFF15586  59B503            movu.b  3[r11], r5
  FFF15589  717601            add     #1, r7, r6
  FFF1558C  6105              cmp     #0, r5
  FFF1558E  202D              beq.b   loc_FFF155BB  ; XREF OUT: 0xFFF155BB:loc_FFF155BB
  FFF15590  59B506            movu.b  6[r11], r5
  FFF15593  6115              cmp     #1, r5
  FFF15595  1D                bne.s   loc_FFF1559A  ; XREF OUT: 0xFFF1559A:loc_FFF1559A
  FFF15596  F87414            mov.b   #14h, [r7]
  FFF15599  0C                bra.s   loc_FFF1559D  ; XREF OUT: 0xFFF1559D:loc_FFF1559D
loc_FFF1559A:
  ; XREF IN: 0xFFF15595(Code_Near_Jump)
  FFF1559A  F8742B            mov.b   #2Bh, [r7] ; '+'
loc_FFF1559D:
  ; XREF IN: 0xFFF15599(Code_Near_Jump)
  FFF1559D  EF67              mov.l   r6, r7
  FFF1559F  6606              mov.l   #0, r6
loc_FFF155A1:
  ; XREF IN: 0xFFF155B9(Code_Near_Jump)
  FFF155A1  5B66              movu.b  r6, r6
  FFF155A3  44B6              cmp     [r11], r6
  FFF155A5  2826              bge.b   loc_FFF155CB  ; XREF OUT: 0xFFF155CB:loc_FFF155CB
  FFF155A7  FB520C060000      mov.l   #byte_60C, r5  ; XREF OUT: 0x0000060C:byte_60C
  FFF155AD  FEC652            movu.b  [r6, r5], r2
  FFF155B0  EF71              mov.l   r7, r1
  FFF155B2  3982F5            bsr.w   sub_FFF14B34  ; XREF OUT: 0xFFF14B34:sub_FFF14B34
  FFF155B5  6217              add     #1, r7
  FFF155B7  6216              add     #1, r6
  FFF155B9  2EE8              bra.b   loc_FFF155A1  ; XREF OUT: 0xFFF155A1:loc_FFF155A1
loc_FFF155BB:
  ; XREF IN: 0xFFF1558E(Code_Near_Jump)
  FFF155BB  F87404            mov.b   #4, [r7]
  FFF155BE  58B3              movu.b  [r11], r3
  FFF155C0  EF61              mov.l   r6, r1
  FFF155C2  754214            mov.l   #14h, r2
  FFF155C5  7F88              sstr.b
  FFF155C7  58B7              movu.b  [r11], r7
  FFF155C9  4B67              add     r6, r7
loc_FFF155CB:
  ; XREF IN: 0xFFF155A5(Code_Near_Jump)
  FFF155CB  FB8240050000      mov.l   #byte_540, r8  ; XREF OUT: 0x00000540:byte_540
  FFF155D1  598501            movu.b  1[r8], r5
  FFF155D4  6105              cmp     #0, r5
  FFF155D6  12                beq.s   loc_FFF155E0  ; XREF OUT: 0xFFF155E0:loc_FFF155E0
  FFF155D7  FB42C3DEF9FF      mov.l   #aFt, r4; "ft"  ; XREF OUT: 0xFFF9DEC3:aFt
  FFF155DD  D047              mov.w   [r4], [r7]
  FFF155DF  09                bra.s   loc_FFF155E8  ; XREF OUT: 0xFFF155E8:loc_FFF155E8
loc_FFF155E0:
  ; XREF IN: 0xFFF155D6(Code_Near_Jump)
  FFF155E0  FB42C6DEF9FF      mov.l   #aM_1, r4; "m"  ; XREF OUT: 0xFFF9DEC6:aM_1
  FFF155E6  C047              mov.b   [r4], [r7]
loc_FFF155E8:
  ; XREF IN: 0xFFF155DF(Code_Near_Jump)
  FFF155E8  59B401            movu.b  1[r11], r4
  FFF155EB  ED0F02            mov.l   10h+var_8[sp], r15
  FFF155EE  714501            add     #1, r4, r5
  FFF155F1  C7F504            mov.b   r5, 4[r15]
  FFF155F4  F1F7AE            bset    #7, 0AEh[r15].b
  FFF155F7  F1F5AE            bset    #5, 0AEh[r15].b
  FFF155FA  72F1AF00          add     #0AFh, r15, r1
  FFF155FE  FB22AEDEF9FF      mov.l   #unk_FFF9DEAE, r2  ; XREF OUT: 0xFFF9DEAE:unk_FFF9DEAE
  FFF15604  6663              mov.l   #6, r3
  FFF15606  7F8F              smovf
loc_FFF15608:
  ; XREF IN: 0xFFF1503C(Code_Near_Jump), 0xFFF1504A(Code_Near_Jump), 0xFFF1505C(Code_Near_Jump), 0xFFF15078(Code_Near_Jump), 0xFFF150A2(Code_Near_Jump), 0xFFF150C4(Code_Near_Jump), 0xFFF150DA(Code_Near_Jump), 0xFFF150E0(Code_Near_Jump), ... (+6)
  FFF15608  A885              mov.l   10h+var_8[sp], r5
  FFF1560A  6601              mov.l   #0, r1
  FFF1560C  7252BE00          add     #0BEh, r5, r2
  FFF15610  050FFA00          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF15614  3F6D0C            rtsd    #30h, r6-r13
