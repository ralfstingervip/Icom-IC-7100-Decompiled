; ============================================================================
; Function: sub_FFF74BA4
; Address:  0xFFF74BA4 - 0xFFF74EB4 (size=784 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF75130 (sub_FFF74EB4) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF7A5B1 (sub_FFF7A5B1) [Code_Near_Call]
;   -> 0xFFF74A9C (sub_FFF74A9C) [Code_Near_Call]
;   -> 0xFFF749EB (sub_FFF749EB) [Code_Near_Call]
;   -> 0xFFF73E6E (sub_FFF73E6E) [Code_Near_Call]
;   -> 0xFFF7A5C2 (sub_FFF7A5C2) [Code_Near_Call]
;   -> 0xFFF748B9 (sub_FFF748B9) [Code_Near_Call]
;   -> 0xFFF74B29 (sub_FFF74B29) [Code_Near_Call]
;   -> 0xFFF75337 (sub_FFF75337) [Code_Near_Call]
;   -> 0xFFF77733 (sub_FFF77733) [Code_Near_Call]
;   -> 0xFFF7248E (sub_FFF7248E) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF74BA4:
  ; XREF IN: 0xFFF75130(Code_Near_Call)
  FFF74BA4  6E6D              pushm   r6-r13
  FFF74BA6  720050FE          add     #-1B0h, sp, sp
  FFF74BAA  660D              mov.l   #0, r13
  FFF74BAC  ED067A            mov.l   1B0h+arg_14[sp], r6
  FFF74BAF  E5100D66          mov.l   34h[r1], 1B0h+var_18[sp]
  FFF74BB3  E70D60            mov.l   r13, 1B0h+var_30[sp]
  FFF74BB6  EC6B              mov.l   [r6], r11
  FFF74BB8  E70465            mov.l   r4, 1B0h+var_1C[sp]
  FFF74BBB  E70364            mov.l   r3, 1B0h+var_20[sp]
  FFF74BBE  EF2C              mov.l   r2, r12
  FFF74BC0  E70163            mov.l   r1, 1B0h+var_24[sp]
  FFF74BC3  F86600            mov.l   #0, [r6]
  FFF74BC6  610B              cmp     #0, r11
  FFF74BC8  2012              beq.b   loc_FFF74BDA  ; XREF OUT: 0xFFF74BDA:loc_FFF74BDA
  FFF74BCA  E1B006            mov.l   18h[r11], 1B0h+var_1B0[sp]
  FFF74BCD  E5B00767          mov.l   1Ch[r11], 1B0h+var_14[sp]
  FFF74BD1  E5B00868          mov.l   20h[r11], 1B0h+var_10[sp]
  FFF74BD5  EDB705            mov.l   14h[r11], r7
  FFF74BD8  2E2D              bra.b   loc_FFF74C05  ; XREF OUT: 0xFFF74C05:loc_FFF74C05
loc_FFF74BDA:
  ; XREF IN: 0xFFF74BC8(Code_Near_Jump)
  FFF74BDA  EF01              mov.l   sp, r1
  FFF74BDC  05D55900          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF74BE0  EC03              mov.l   1B0h+var_1B0[sp], r3
  FFF74BE2  ED0475            mov.l   1B0h+arg_0[sp], r4
  FFF74BE5  E70368            mov.l   r3, 1B0h+var_10[sp]
  FFF74BE8  E70367            mov.l   r3, 1B0h+var_14[sp]
  FFF74BEB  6607              mov.l   #0, r7
  FFF74BED  6124              cmp     #2, r4
  FFF74BEF  2116              bne.b   loc_FFF74C05  ; XREF OUT: 0xFFF74C05:loc_FFF74C05
  FFF74BF1  ED0163            mov.l   1B0h+var_24[sp], r1
  FFF74BF4  ED0265            mov.l   1B0h+var_1C[sp], r2
  FFF74BF7  ED0477            mov.l   1B0h+arg_8[sp], r4
  FFF74BFA  39A2FE            bsr.w   sub_FFF74A9C  ; XREF OUT: 0xFFF74A9C:sub_FFF74A9C
  FFF74BFD  711600            add     #0, r1, r6
  FFF74C00  2805              bge.b   loc_FFF74C05  ; XREF OUT: 0xFFF74C05:loc_FFF74C05
  FFF74C02  386302            bra.w   loc_FFF74E65  ; XREF OUT: 0xFFF74E65:loc_FFF74E65
loc_FFF74C05:
  ; XREF IN: 0xFFF74BD8(Code_Near_Jump), 0xFFF74BEF(Code_Near_Jump), 0xFFF74C00(Code_Near_Jump)
  FFF74C05  ED0864            mov.l   1B0h+var_20[sp], r8
  FFF74C08  710404            add     #1B0h+var_1AC, sp, r4
  FFF74C0B  6858              shlr    #5, r8
  FFF74C0D  6018              sub     #1, r8
  FFF74C0F  6C58              shll    #5, r8
  FFF74C11  ED0565            mov.l   1B0h+var_1C[sp], r5
  FFF74C14  4B84              add     r8, r4
  FFF74C16  E70469            mov.l   r4, 1B0h+var_C[sp]
  FFF74C19  742500000080      and     #80000000h, r5
  FFF74C1F  E7056A            mov.l   r5, 1B0h+var_8[sp]
  FFF74C22  1D                bne.s   loc_FFF74C27  ; XREF OUT: 0xFFF74C27:loc_FFF74C27
  FFF74C23  ED0365            mov.l   1B0h+var_1C[sp], r3
  FFF74C26  0B                bra.s   loc_FFF74C29  ; XREF OUT: 0xFFF74C29:loc_FFF74C29
loc_FFF74C27:
  ; XREF IN: 0xFFF74C22(Code_Near_Jump)
  FFF74C27  6603              mov.l   #0, r3
loc_FFF74C29:
  ; XREF IN: 0xFFF74C26(Code_Near_Jump)
  FFF74C29  F50A66            push.l  1B0h+var_18[sp]
  FFF74C2C  7EA7              push.l  r7
  FFF74C2E  F50A6A            push.l  1B8h+var_10[sp]
  FFF74C31  F50A6A            push.l  1BCh+var_14[sp]
  FFF74C34  F50A04            push.l  1C0h+var_1B0[sp]
  FFF74C37  ED066E            mov.l   1C4h+var_C[sp], r6
  FFF74C3A  ED047C            mov.l   1C4h+arg_8[sp], r4
  FFF74C3D  ED027D            mov.l   1C4h+arg_C[sp], r2
  FFF74C40  EF61              mov.l   r6, r1
  FFF74C42  39A9FD            bsr.w   sub_FFF749EB  ; XREF OUT: 0xFFF749EB:sub_FFF749EB
  FFF74C45  710014            add     #14h, sp, sp
  FFF74C48  EF61              mov.l   r6, r1
  FFF74C4A  3924F2            bsr.w   sub_FFF73E6E  ; XREF OUT: 0xFFF73E6E:sub_FFF73E6E
  FFF74C4D  ED0A79            mov.l   1B0h+arg_10[sp], r10
  FFF74C50  E7016B            mov.l   r1, 1B0h+var_4[sp]
  FFF74C53  7168E0            add     #-20h, r6, r8
  FFF74C56  389100            bra.w   loc_FFF74CE7  ; XREF OUT: 0xFFF74CE7:loc_FFF74CE7
loc_FFF74C59:
  ; XREF IN: 0xFFF74CEE(Code_Near_Jump)
  FFF74C59  72066401          add     #1B0h+var_4C, sp, r6
  FFF74C5D  6607              mov.l   #0, r7
  FFF74C5F  66D9              mov.l   #0Dh, r9
loc_FFF74C61:
  ; XREF IN: 0xFFF74C83(Code_Near_Jump)
  FFF74C61  72028801          add     #1B0h+var_28, sp, r2
  FFF74C65  EFA1              mov.l   r10, r1
  FFF74C67  055B5900          bsr.a   sub_FFF7A5C2  ; XREF OUT: 0xFFF7A5C2:sub_FFF7A5C2
  FFF74C6B  6101              cmp     #0, r1
  FFF74C6D  2B18              ble.b   loc_FFF74C85  ; XREF OUT: 0xFFF74C85:loc_FFF74C85
  FFF74C6F  ED0562            mov.l   1B0h+var_28[sp], r5
  FFF74C72  4B1A              add     r1, r10
  FFF74C74  FD2065            mov.b   r5, [r6+]
  FFF74C77  ED0562            mov.l   1B0h+var_28[sp], r5
  FFF74C7A  6217              add     #1, r7
  FFF74C7C  6885              shlr    #8, r5
  FFF74C7E  FD2065            mov.b   r5, [r6+]
  FFF74C81  6019              sub     #1, r9
  FFF74C83  21DE              bne.b   loc_FFF74C61  ; XREF OUT: 0xFFF74C61:loc_FFF74C61
loc_FFF74C85:
  ; XREF IN: 0xFFF74C6D(Code_Near_Jump)
  FFF74C85  EF75              mov.l   r7, r5
  FFF74C87  6217              add     #1, r7
  FFF74C89  61D5              cmp     #0Dh, r5
  FFF74C8B  280A              bge.b   loc_FFF74C95  ; XREF OUT: 0xFFF74C95:loc_FFF74C95
  FFF74C8D  660F              mov.l   #0, r15
  FFF74C8F  FD206F            mov.b   r15, [r6+]
  FFF74C92  FD206F            mov.b   r15, [r6+]
loc_FFF74C95:
  ; XREF IN: 0xFFF74C8B(Code_Near_Jump), 0xFFF74CA4(Code_Near_Jump)
  FFF74C95  61D7              cmp     #0Dh, r7
  FFF74C97  280F              bge.b   loc_FFF74CA6  ; XREF OUT: 0xFFF74CA6:loc_FFF74CA6
  FFF74C99  7545FF            mov.l   #-1, r5
  FFF74C9C  FD2065            mov.b   r5, [r6+]
  FFF74C9F  FD2065            mov.b   r5, [r6+]
  FFF74CA2  6217              add     #1, r7
  FFF74CA4  2EF1              bra.b   loc_FFF74C95  ; XREF OUT: 0xFFF74C95:loc_FFF74C95
loc_FFF74CA6:
  ; XREF IN: 0xFFF74C97(Code_Near_Jump)
  FFF74CA6  718101            add     #1, r8, r1
  FFF74CA9  66A3              mov.l   #0Ah, r3
  FFF74CAB  72026401          add     #1B0h+var_4C, sp, r2
  FFF74CAF  7F8F              smovf
  FFF74CB1  72066E01          add     #1B0h+var_42, sp, r6
  FFF74CB5  71810E            add     #0Eh, r8, r1
  FFF74CB8  66C3              mov.l   #0Ch, r3
  FFF74CBA  EF62              mov.l   r6, r2
  FFF74CBC  7F8F              smovf
  FFF74CBE  621D              add     #1, r13
  FFF74CC0  E5680307          mov.l   0Ch[r6], 1Ch[r8]
  FFF74CC4  ED056B            mov.l   1B0h+var_4[sp], r5
  FFF74CC7  F9840B0F          mov.b   #0Fh, 0Bh[r8]
  FFF74CCB  C7850D            mov.b   r5, 0Dh[r8]
  FFF74CCE  710504            add     #1B0h+var_1AC, sp, r5
  FFF74CD1  EFD4              mov.l   r13, r4
  FFF74CD3  C38D              mov.b   r13, [r8]
  FFF74CD5  4758              cmp     r5, r8
  FFF74CD7  1D                bne.s   loc_FFF74CDC  ; XREF OUT: 0xFFF74CDC:loc_FFF74CDC
  FFF74CD8  7864              bset    #6, r4
  FFF74CDA  C384              mov.b   r4, [r8]
loc_FFF74CDC:
  ; XREF IN: 0xFFF74CD7(Code_Near_Jump)
  FFF74CDC  660F              mov.l   #0, r15
  FFF74CDE  C78F0C            mov.b   r15, 0Ch[r8]
  FFF74CE1  D78F0D            mov.w   r15, 1Ah[r8]
  FFF74CE4  7188E0            add     #-20h, r8, r8
loc_FFF74CE7:
  ; XREF IN: 0xFFF74C56(Code_Near_Jump)
  FFF74CE7  710504            add     #1B0h+var_1AC, sp, r5
  FFF74CEA  4758              cmp     r5, r8
  FFF74CEC  2305              bltu.b  loc_FFF74CF1  ; XREF OUT: 0xFFF74CF1:loc_FFF74CF1
  FFF74CEE  386BFF            bra.w   loc_FFF74C59  ; XREF OUT: 0xFFF74C59:loc_FFF74C59
loc_FFF74CF1:
  ; XREF IN: 0xFFF74CEC(Code_Near_Jump)
  FFF74CF1  72058001          add     #1B0h+var_30, sp, r5
  FFF74CF5  7EA5              push.l  r5
  FFF74CF7  72058801          add     #1B4h+var_2C, sp, r5
  FFF74CFB  7EA5              push.l  r5
  FFF74CFD  FB52E049F7FF      mov.l   #sub_FFF749E0, r5  ; XREF OUT: 0xFFF749E0:sub_FFF749E0
  FFF74D03  7EA5              push.l  r5
  FFF74D05  ED0667            mov.l   1BCh+var_20[sp], r6
  FFF74D08  ED0166            mov.l   1BCh+var_24[sp], r1
  FFF74D0B  710310            add     #1BCh+var_1AC, sp, r3
  FFF74D0E  EFC2              mov.l   r12, r2
  FFF74D10  EF64              mov.l   r6, r4
  FFF74D12  39A7FB            bsr.w   sub_FFF748B9  ; XREF OUT: 0xFFF748B9:sub_FFF748B9
  FFF74D15  62C0              add     #0Ch, sp
  FFF74D17  4761              cmp     r6, r1
  FFF74D19  3B4201            bne.w   loc_FFF74E5B  ; XREF OUT: 0xFFF74E5B:loc_FFF74E5B
  FFF74D1C  610B              cmp     #0, r11
  FFF74D1E  204D              beq.b   loc_FFF74D6B  ; XREF OUT: 0xFFF74D6B:loc_FFF74D6B
  FFF74D20  ED067A            mov.l   1B0h+arg_14[sp], r6
  FFF74D23  ED0463            mov.l   1B0h+var_24[sp], r4
  FFF74D26  E36B              mov.l   r11, [r6]
  FFF74D28  EDB70E            mov.l   38h[r11], r7
  FFF74D2B  A8F5              mov.l   8[r7], r5
  FFF74D2D  E5470402          mov.l   10h[r4], 8[r7]
  FFF74D31  E5076103          mov.l   1B0h+var_2C[sp], 0Ch[r7]
  FFF74D35  E77C04            mov.l   r12, 10h[r7]
  FFF74D38  06890C64          add     1B0h+var_20[sp].l, r12
  FFF74D3C  ED0475            mov.l   1B0h+arg_0[sp], r4
  FFF74D3F  E77C05            mov.l   r12, 14h[r7]
  FFF74D42  6124              cmp     #2, r4
  FFF74D44  3B1201            bne.w   loc_FFF74E56  ; XREF OUT: 0xFFF74E56:loc_FFF74E56
  FFF74D47  ED0463            mov.l   1B0h+var_24[sp], r4
  FFF74D4A  A943              mov.l   10h[r4], r3
  FFF74D4C  4735              cmp     r3, r5
  FFF74D4E  3A0801            beq.w   loc_FFF74E56  ; XREF OUT: 0xFFF74E56:loc_FFF74E56
  FFF74D51  ED0265            mov.l   1B0h+var_1C[sp], r2
  FFF74D54  ED0166            mov.l   1B0h+var_18[sp], r1
  FFF74D57  39D2FD            bsr.w   sub_FFF74B29  ; XREF OUT: 0xFFF74B29:sub_FFF74B29
  FFF74D5A  711600            add     #0, r1, r6
  FFF74D5D  3A3A01            beq.w   loc_FFF74E97  ; XREF OUT: 0xFFF74E97:loc_FFF74E97
  FFF74D60  ED0163            mov.l   1B0h+var_24[sp], r1
  FFF74D63  EF72              mov.l   r7, r2
  FFF74D65  39D205            bsr.w   sub_FFF75337  ; XREF OUT: 0xFFF75337:sub_FFF75337
  FFF74D68  382F01            bra.w   loc_FFF74E97  ; XREF OUT: 0xFFF74E97:loc_FFF74E97
loc_FFF74D6B:
  ; XREF IN: 0xFFF74D1E(Code_Near_Jump)
  FFF74D6B  ED067A            mov.l   1B0h+arg_14[sp], r6
  FFF74D6E  ED0265            mov.l   1B0h+var_1C[sp], r2
  FFF74D71  ED0166            mov.l   1B0h+var_18[sp], r1
  FFF74D74  6613              mov.l   #1, r3
  FFF74D76  EF64              mov.l   r6, r4
  FFF74D78  05BB2900          bsr.a   sub_FFF77733  ; XREF OUT: 0xFFF77733:sub_FFF77733
  FFF74D7C  EC67              mov.l   [r6], r7
  FFF74D7E  6101              cmp     #0, r1
  FFF74D80  12                beq.s   loc_FFF74D8A  ; XREF OUT: 0xFFF74D8A:loc_FFF74D8A
  FFF74D81  FB6AF7B9          mov.l   #-4609h, r6
  FFF74D85  6107              cmp     #0, r7
  FFF74D87  3ADE00            beq.w   loc_FFF74E65  ; XREF OUT: 0xFFF74E65:loc_FFF74E65
loc_FFF74D8A:
  ; XREF IN: 0xFFF74D80(Code_Near_Jump)
  FFF74D8A  ABF6              mov.l   38h[r7], r6
  FFF74D8C  6106              cmp     #0, r6
  FFF74D8E  212D              bne.b   loc_FFF74DBB  ; XREF OUT: 0xFFF74DBB:loc_FFF74DBB
  FFF74D90  ED056A            mov.l   1B0h+var_8[sp], r5
  FFF74D93  6105              cmp     #0, r5
  FFF74D95  2112              bne.b   loc_FFF74DA7  ; XREF OUT: 0xFFF74DA7:loc_FFF74DA7
  FFF74D97  ED0563            mov.l   1B0h+var_24[sp], r5
  FFF74D9A  A8D9              mov.l   0Ch[r5], r1
  FFF74D9C  39F2D6            bsr.w   sub_FFF7248E  ; XREF OUT: 0xFFF7248E:sub_FFF7248E
  FFF74D9F  711600            add     #0, r1, r6
  FFF74DA2  3AFA00            beq.w   loc_FFF74E9C  ; XREF OUT: 0xFFF74E9C:loc_FFF74E9C
  FFF74DA5  2E16              bra.b   loc_FFF74DBB  ; XREF OUT: 0xFFF74DBB:loc_FFF74DBB
loc_FFF74DA7:
  ; XREF IN: 0xFFF74D95(Code_Near_Jump)
  FFF74DA7  FB42D82B0000      mov.l   #byte_2BD8, r4  ; XREF OUT: 0x00002BD8:byte_2BD8
  FFF74DAD  EC45              mov.l   [r4], r5
  FFF74DAF  EC56              mov.l   [r5], r6
  FFF74DB1  ED0565            mov.l   1B0h+var_1C[sp], r5
  FFF74DB4  7BF5              bclr    #1Fh, r5
  FFF74DB6  751530            mul     #30h, r5 ; '0'
  FFF74DB9  4B56              add     r5, r6
loc_FFF74DBB:
  ; XREF IN: 0xFFF74D8E(Code_Near_Jump), 0xFFF74DA5(Code_Near_Jump)
  FFF74DBB  3E7500            mov.l   #0, 14h[r7]
  FFF74DBE  E40706            mov.l   1B0h+var_1B0[sp], 18h[r7]
  FFF74DC1  E5076707          mov.l   1B0h+var_14[sp], 1Ch[r7]
  FFF74DC5  E5076808          mov.l   1B0h+var_10[sp], 20h[r7]
  FFF74DC9  ED0577            mov.l   1B0h+arg_8[sp], r5
  FFF74DCC  ED0475            mov.l   1B0h+arg_0[sp], r4
  FFF74DCF  ED0276            mov.l   1B0h+arg_4[sp], r2
  FFF74DD2  A27D              mov.l   r5, 24h[r7]
  FFF74DD4  C374              mov.b   r4, [r7]
  FFF74DD6  A07A              mov.l   r2, 4[r7]
  FFF74DD8  5875              movu.b  [r7], r5
  FFF74DDA  6115              cmp     #1, r5
  FFF74DDC  215E              bne.b   loc_FFF74E3A  ; XREF OUT: 0xFFF74E3A:loc_FFF74E3A
  FFF74DDE  ED0369            mov.l   1B0h+var_C[sp], r3
  FFF74DE1  B234              movu.b  8[r3], r4
  FFF74DE3  755445            cmp     #45h, r4 ; 'E'
  FFF74DE6  210F              bne.b   loc_FFF74DF5  ; XREF OUT: 0xFFF74DF5:loc_FFF74DF5
  FFF74DE8  B23D              movu.b  9[r3], r5
  FFF74DEA  755558            cmp     #58h, r5 ; 'X'
  FFF74DED  18                bne.s   loc_FFF74DF5  ; XREF OUT: 0xFFF74DF5:loc_FFF74DF5
  FFF74DEE  B2B5              movu.b  0Ah[r3], r5
  FFF74DF0  755545            cmp     #45h, r5 ; 'E'
  FFF74DF3  2039              beq.b   loc_FFF74E2C  ; XREF OUT: 0xFFF74E2C:loc_FFF74E2C
loc_FFF74DF5:
  ; XREF IN: 0xFFF74DE6(Code_Near_Jump), 0xFFF74DED(Code_Near_Jump)
  FFF74DF5  755443            cmp     #43h, r4 ; 'C'
  FFF74DF8  210F              bne.b   loc_FFF74E07  ; XREF OUT: 0xFFF74E07:loc_FFF74E07
  FFF74DFA  B23D              movu.b  9[r3], r5
  FFF74DFC  75554F            cmp     #4Fh, r5 ; 'O'
  FFF74DFF  18                bne.s   loc_FFF74E07  ; XREF OUT: 0xFFF74E07:loc_FFF74E07
  FFF74E00  B2B5              movu.b  0Ah[r3], r5
  FFF74E02  75554D            cmp     #4Dh, r5 ; 'M'
  FFF74E05  2027              beq.b   loc_FFF74E2C  ; XREF OUT: 0xFFF74E2C:loc_FFF74E2C
loc_FFF74E07:
  ; XREF IN: 0xFFF74DF8(Code_Near_Jump), 0xFFF74DFF(Code_Near_Jump)
  FFF74E07  755444            cmp     #44h, r4 ; 'D'
  FFF74E0A  210F              bne.b   loc_FFF74E19  ; XREF OUT: 0xFFF74E19:loc_FFF74E19
  FFF74E0C  B23D              movu.b  9[r3], r5
  FFF74E0E  75554C            cmp     #4Ch, r5 ; 'L'
  FFF74E11  18                bne.s   loc_FFF74E19  ; XREF OUT: 0xFFF74E19:loc_FFF74E19
  FFF74E12  B2B5              movu.b  0Ah[r3], r5
  FFF74E14  75554C            cmp     #4Ch, r5 ; 'L'
  FFF74E17  2015              beq.b   loc_FFF74E2C  ; XREF OUT: 0xFFF74E2C:loc_FFF74E2C
loc_FFF74E19:
  ; XREF IN: 0xFFF74E0A(Code_Near_Jump), 0xFFF74E11(Code_Near_Jump)
  FFF74E19  755442            cmp     #42h, r4 ; 'B'
  FFF74E1C  211E              bne.b   loc_FFF74E3A  ; XREF OUT: 0xFFF74E3A:loc_FFF74E3A
  FFF74E1E  B23D              movu.b  9[r3], r5
  FFF74E20  755541            cmp     #41h, r5 ; 'A'
  FFF74E23  2117              bne.b   loc_FFF74E3A  ; XREF OUT: 0xFFF74E3A:loc_FFF74E3A
  FFF74E25  B2B5              movu.b  0Ah[r3], r5
  FFF74E27  755554            cmp     #54h, r5 ; 'T'
  FFF74E2A  2110              bne.b   loc_FFF74E3A  ; XREF OUT: 0xFFF74E3A:loc_FFF74E3A
loc_FFF74E2C:
  ; XREF IN: 0xFFF74DF3(Code_Near_Jump), 0xFFF74E05(Code_Near_Jump), 0xFFF74E17(Code_Near_Jump)
  FFF74E2C  ED0577            mov.l   1B0h+arg_8[sp], r5
  FFF74E2F  7C15              btst    #1, r5
  FFF74E31  1D                bne.s   loc_FFF74E36  ; XREF OUT: 0xFFF74E36:loc_FFF74E36
  FFF74E32  753249            or      #49h, r2 ; 'I'
  FFF74E35  0B                bra.s   loc_FFF74E38  ; XREF OUT: 0xFFF74E38:loc_FFF74E38
loc_FFF74E36:
  ; XREF IN: 0xFFF74E31(Code_Near_Jump)
  FFF74E36  7862              bset    #6, r2
loc_FFF74E38:
  ; XREF IN: 0xFFF74E35(Code_Near_Jump)
  FFF74E38  A07A              mov.l   r2, 4[r7]
loc_FFF74E3A:
  ; XREF IN: 0xFFF74DDC(Code_Near_Jump), 0xFFF74E1C(Code_Near_Jump), 0xFFF74E23(Code_Near_Jump), 0xFFF74E2A(Code_Near_Jump)
  FFF74E3A  716518            add     #18h, r6, r5
  FFF74E3D  A375              mov.l   r5, 30h[r7]
  FFF74E3F  ED0563            mov.l   1B0h+var_24[sp], r5
  FFF74E42  A3F6              mov.l   r6, 38h[r7]
  FFF74E44  E5560402          mov.l   10h[r5], 8[r6]
  FFF74E48  E5066103          mov.l   1B0h+var_2C[sp], 0Ch[r6]
  FFF74E4C  E76C04            mov.l   r12, 10h[r6]
  FFF74E4F  06890C64          add     1B0h+var_20[sp].l, r12
  FFF74E53  E76C05            mov.l   r12, 14h[r6]
loc_FFF74E56:
  ; XREF IN: 0xFFF74D44(Code_Near_Jump), 0xFFF74D4E(Code_Near_Jump)
  FFF74E56  6601              mov.l   #0, r1
  FFF74E58  3F6D74            rtsd    #1D0h, r6-r13
loc_FFF74E5B:
  ; XREF IN: 0xFFF74D19(Code_Near_Jump)
  FFF74E5B  EF16              mov.l   r1, r6
  FFF74E5D  6101              cmp     #0, r1
  FFF74E5F  2906              blt.b   loc_FFF74E65  ; XREF OUT: 0xFFF74E65:loc_FFF74E65
  FFF74E61  FB6AFDB9          mov.l   #-4603h, r6
loc_FFF74E65:
  ; XREF IN: 0xFFF74C02(Code_Near_Jump), 0xFFF74D87(Code_Near_Jump), 0xFFF74E5F(Code_Near_Jump)
  FFF74E65  ED0360            mov.l   1B0h+var_30[sp], r3
  FFF74E68  6103              cmp     #0, r3
  FFF74E6A  202D              beq.b   loc_FFF74E97  ; XREF OUT: 0xFFF74E97:loc_FFF74E97
  FFF74E6C  710104            add     #1B0h+var_1AC, sp, r1
  FFF74E6F  6602              mov.l   #0, r2
  FFF74E71  7F88              sstr.b
  FFF74E73  72058001          add     #1B0h+var_30, sp, r5
  FFF74E77  7EA5              push.l  r5
  FFF74E79  72058801          add     #1B4h+var_2C, sp, r5
  FFF74E7D  7EA5              push.l  r5
  FFF74E7F  FB52E049F7FF      mov.l   #sub_FFF749E0, r5  ; XREF OUT: 0xFFF749E0:sub_FFF749E0
  FFF74E85  7EA5              push.l  r5
  FFF74E87  ED0166            mov.l   1BCh+var_24[sp], r1
  FFF74E8A  ED0463            mov.l   1BCh+var_30[sp], r4
  FFF74E8D  710310            add     #1BCh+var_1AC, sp, r3
  FFF74E90  EFC2              mov.l   r12, r2
  FFF74E92  3927FA            bsr.w   sub_FFF748B9  ; XREF OUT: 0xFFF748B9:sub_FFF748B9
  FFF74E95  62C0              add     #0Ch, sp
loc_FFF74E97:
  ; XREF IN: 0xFFF74D5D(Code_Near_Jump), 0xFFF74D68(Code_Near_Jump), 0xFFF74E6A(Code_Near_Jump)
  FFF74E97  EF61              mov.l   r6, r1
  FFF74E99  3F6D74            rtsd    #1D0h, r6-r13
loc_FFF74E9C:
  ; XREF IN: 0xFFF74DA2(Code_Near_Jump)
  FFF74E9C  ED067A            mov.l   1B0h+arg_14[sp], r6
  FFF74E9F  6632              mov.l   #3, r2
  FFF74EA1  F86600            mov.l   #0, [r6]
  FFF74EA4  F17002            bset    #0, 2[r7].b
  FFF74EA7  EF71              mov.l   r7, r1
  FFF74EA9  057F2700          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF74EAD  FB1AF7B9          mov.l   #-4609h, r1
  FFF74EB1  3F6D74            rtsd    #1D0h, r6-r13
