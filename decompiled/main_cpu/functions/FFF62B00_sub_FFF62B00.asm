; ============================================================================
; Function: sub_FFF62B00
; Address:  0xFFF62B00 - 0xFFF62D95 (size=661 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF647CA (sub_FFF64771) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF6B630 (sub_FFF6B630) [Code_Near_Call]
;   -> 0xFFF628AD (sub_FFF628AD) [Code_Near_Call]
;   -> 0xFFF6438C (sub_FFF6438C) [Code_Near_Call]
;   -> 0xFFF6462B (sub_FFF6462B) [Code_Near_Call]
;   -> 0xFFF62870 (sub_FFF62870) [Code_Near_Call]
;   -> 0xFFF628B7 (sub_FFF628B7) [Code_Near_Call]
; ============================================================================

sub_FFF62B00:
  ; XREF IN: 0xFFF647CA(Code_Near_Call)
  FFF62B00  6E6D              pushm   r6-r13
  FFF62B02  7100E0            add     #-20h, sp, sp
  FFF62B05  6608              mov.l   #0, r8
  FFF62B07  EF37              mov.l   r3, r7
  FFF62B09  A102              mov.l   r2, 20h+var_10[sp]
  FFF62B0B  A089              mov.l   r1, 20h+var_14[sp]
  FFF62B0D  FB12BF180100      mov.l   #byte_118BF, r1  ; XREF OUT: 0x000118BF:byte_118BF
  FFF62B13  75435E            mov.l   #5Eh, r3 ; '^'
  FFF62B16  EF82              mov.l   r8, r2
  FFF62B18  7F88              sstr.b
  FFF62B1A  FBD2BF180100      mov.l   #byte_118BF, r13  ; XREF OUT: 0x000118BF:byte_118BF
  FFF62B20  FB62EC180000      mov.l   #byte_18EC, r6  ; XREF OUT: 0x000018EC:byte_18EC
  FFF62B26  E76D02            mov.l   r13, 8[r6]
  FFF62B29  FBC2EB180100      mov.l   #byte_118EB, r12  ; XREF OUT: 0x000118EB:byte_118EB
  FFF62B2F  FBB254180100      mov.l   #byte_11854, r11  ; XREF OUT: 0x00011854:byte_11854
  FFF62B35  FB66FF            mov.l   #-1, r6
  FFF62B38  EFC1              mov.l   r12, r1
  FFF62B3A  EFB2              mov.l   r11, r2
  FFF62B3C  EF63              mov.l   r6, r3
  FFF62B3E  7F87              smovu
  FFF62B40  EFB1              mov.l   r11, r1
  FFF62B42  EF82              mov.l   r8, r2
  FFF62B44  EF63              mov.l   r6, r3
  FFF62B46  7F80              suntil.b
  FFF62B48  FB96FE            mov.l   #-2, r9
  FFF62B4B  FF0539            sub     r3, r9, r5
  FFF62B4E  75445C            mov.l   #5Ch, r4 ; '\'
  FFF62B51  FE05C4            mov.b   r4, [r5, r12]
  FFF62B54  EFB1              mov.l   r11, r1
  FFF62B56  EF82              mov.l   r8, r2
  FFF62B58  EF63              mov.l   r6, r3
  FFF62B5A  7F80              suntil.b
  FFF62B5C  71C601            add     #1, r12, r6
  FFF62B5F  4339              sub     r3, r9
  FFF62B61  A10E              mov.l   r6, 20h+var_C[sp]
  FFF62B63  FE0968            mov.b   r8, [r9, r6]
  FFF62B66  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62B6C  E46006            mov.l   [r6], 20h+var_8[sp]
  FFF62B6F  6107              cmp     #0, r7
  FFF62B71  11                beq.s   loc_FFF62B7A  ; XREF OUT: 0xFFF62B7A:loc_FFF62B7A
  FFF62B72  05BE8A00          bsr.a   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF62B76  6011              sub     #1, r1
  FFF62B78  E361              mov.l   r1, [r6]
loc_FFF62B7A:
  ; XREF IN: 0xFFF62B71(Code_Near_Jump)
  FFF62B7A  F90207EC180000    mov.l   #byte_18EC, 20h+var_4[sp]  ; XREF OUT: 0x000018EC:byte_18EC
  FFF62B81  FB92D5180100      mov.l   #byte_118D5, r9  ; XREF OUT: 0x000118D5:byte_118D5
  FFF62B87  A080              mov.l   sp, 20h+var_18[sp]
  FFF62B89  E70801            mov.l   r8, 20h+var_1C[sp]
  FFF62B8C  38E001            bra.w   loc_FFF62D6C  ; XREF OUT: 0xFFF62D6C:loc_FFF62D6C
loc_FFF62B8F:
  ; XREF IN: 0xFFF62D81(Code_Near_Jump)
  FFF62B8F  FBA21C78F8FF      mov.l   #unk_FFF8781C, r10  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF62B95  EDA40E            mov.l   38h[r10], r4
  FFF62B98  E365              mov.l   r5, [r6]
  FFF62B9A  6C35              shll    #3, r5
  FFF62B9C  4B54              add     r5, r4
  FFF62B9E  FB62EC180000      mov.l   #byte_18EC, r6  ; XREF OUT: 0x000018EC:byte_18EC
  FFF62BA4  E4460B            mov.l   [r4], 2Ch[r6]
  FFF62BA7  A889              mov.l   20h+var_14[sp], r1
  FFF62BA9  A98A              mov.l   20h+var_4[sp], r2
  FFF62BAB  3D6615            mov.w   #15h, 0Ch[r6]
  FFF62BAE  39FFFC            bsr.w   sub_FFF628AD  ; XREF OUT: 0xFFF628AD:sub_FFF628AD
  FFF62BB1  6101              cmp     #0, r1
  FFF62BB3  3BD101            bne.w   loc_FFF62D84  ; XREF OUT: 0xFFF62D84:loc_FFF62D84
  FFF62BB6  FB12EC180000      mov.l   #byte_18EC, r1  ; XREF OUT: 0x000018EC:byte_18EC
  FFF62BBC  B395              movu.b  0Eh[r1], r5
  FFF62BBE  B31E              movu.b  0Dh[r1], r6
  FFF62BC0  6135              cmp     #3, r5
  FFF62BC2  3B0A01            bne.w   loc_FFF62CCC  ; XREF OUT: 0xFFF62CCC:loc_FFF62CCC
  FFF62BC5  EF91              mov.l   r9, r1
  FFF62BC7  EFD2              mov.l   r13, r2
  FFF62BC9  EF63              mov.l   r6, r3
  FFF62BCB  7F8F              smovf
  FFF62BCD  FBF2EC180000      mov.l   #byte_18EC, r15  ; XREF OUT: 0x000018EC:byte_18EC
  FFF62BD3  E5FF0C0B          mov.l   30h[r15], 2Ch[r15]
  FFF62BD7  6605              mov.l   #0, r5
  FFF62BD9  A889              mov.l   20h+var_14[sp], r1
  FFF62BDB  A98A              mov.l   20h+var_4[sp], r2
  FFF62BDD  FE0695            mov.b   r5, [r6, r9]
  FFF62BE0  F9F50615          mov.w   #15h, 0Ch[r15]
  FFF62BE4  39C9FC            bsr.w   sub_FFF628AD  ; XREF OUT: 0xFFF628AD:sub_FFF628AD
  FFF62BE7  6101              cmp     #0, r1
  FFF62BE9  3B9B01            bne.w   loc_FFF62D84  ; XREF OUT: 0xFFF62D84:loc_FFF62D84
  FFF62BEC  FB42EC180000      mov.l   #byte_18EC, r4  ; XREF OUT: 0x000018EC:byte_18EC
  FFF62BF2  B3C5              movu.b  0Eh[r4], r5
  FFF62BF4  6115              cmp     #1, r5
  FFF62BF6  3B7601            bne.w   loc_FFF62D6C  ; XREF OUT: 0xFFF62D6C:loc_FFF62D6C
  FFF62BF9  755614            cmp     #14h, r6
  FFF62BFC  2905              blt.b   loc_FFF62C01  ; XREF OUT: 0xFFF62C01:loc_FFF62C01
  FFF62BFE  386E01            bra.w   loc_FFF62D6C  ; XREF OUT: 0xFFF62D6C:loc_FFF62D6C
loc_FFF62C01:
  ; XREF IN: 0xFFF62BFC(Code_Near_Jump)
  FFF62C01  6107              cmp     #0, r7
  FFF62C03  205A              beq.b   loc_FFF62C5D  ; XREF OUT: 0xFFF62C5D:loc_FFF62C5D
  FFF62C05  FB36FF            mov.l   #-1, r3
  FFF62C08  EF71              mov.l   r7, r1
  FFF62C0A  EFD2              mov.l   r13, r2
  FFF62C0C  7F83              scmpu
  FFF62C0E  200E              beq.b   loc_FFF62C1C  ; XREF OUT: 0xFFF62C1C:loc_FFF62C1C
  FFF62C10  FB36FF            mov.l   #-1, r3
  FFF62C13  EF71              mov.l   r7, r1
  FFF62C15  EF92              mov.l   r9, r2
  FFF62C17  7F83              scmpu
  FFF62C19  3B5301            bne.w   loc_FFF62D6C  ; XREF OUT: 0xFFF62D6C:loc_FFF62D6C
loc_FFF62C1C:
  ; XREF IN: 0xFFF62C0E(Code_Near_Jump)
  FFF62C1C  EFB1              mov.l   r11, r1
  FFF62C1E  6602              mov.l   #0, r2
  FFF62C20  FB36FF            mov.l   #-1, r3
  FFF62C23  7F80              suntil.b
  FFF62C25  FB56FE            mov.l   #-2, r5
  FFF62C28  A90E              mov.l   20h+var_C[sp], r6
  FFF62C2A  4335              sub     r3, r5
  FFF62C2C  6602              mov.l   #0, r2
  FFF62C2E  FE0562            mov.b   r2, [r5, r6]
  FFF62C31  EFC1              mov.l   r12, r1
  FFF62C33  FB36FF            mov.l   #-1, r3
  FFF62C36  7F80              suntil.b
  FFF62C38  EF92              mov.l   r9, r2
  FFF62C3A  6011              sub     #1, r1
  FFF62C3C  7F87              smovu
  FFF62C3E  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62C44  EC63              mov.l   [r6], r3
  FFF62C46  EDA40E            mov.l   38h[r10], r4
  FFF62C49  6C33              shll    #3, r3
  FFF62C4B  4B34              add     r3, r4
  FFF62C4D  EC43              mov.l   [r4], r3
  FFF62C4F  EF02              mov.l   sp, r2
  FFF62C51  EF91              mov.l   r9, r1
  FFF62C53  393917            bsr.w   sub_FFF6438C  ; XREF OUT: 0xFFF6438C:sub_FFF6438C
  FFF62C56  6101              cmp     #0, r1
  FFF62C58  3B2C01            bne.w   loc_FFF62D84  ; XREF OUT: 0xFFF62D84:loc_FFF62D84
  FFF62C5B  2E41              bra.b   loc_FFF62C9C  ; XREF OUT: 0xFFF62C9C:loc_FFF62C9C
loc_FFF62C5D:
  ; XREF IN: 0xFFF62C03(Code_Near_Jump)
  FFF62C5D  EFB1              mov.l   r11, r1
  FFF62C5F  6602              mov.l   #0, r2
  FFF62C61  FB36FF            mov.l   #-1, r3
  FFF62C64  7F80              suntil.b
  FFF62C66  FB56FE            mov.l   #-2, r5
  FFF62C69  A90E              mov.l   20h+var_C[sp], r6
  FFF62C6B  4335              sub     r3, r5
  FFF62C6D  6602              mov.l   #0, r2
  FFF62C6F  FE0562            mov.b   r2, [r5, r6]
  FFF62C72  EFC1              mov.l   r12, r1
  FFF62C74  FB36FF            mov.l   #-1, r3
  FFF62C77  7F80              suntil.b
  FFF62C79  EF92              mov.l   r9, r2
  FFF62C7B  6011              sub     #1, r1
  FFF62C7D  7F87              smovu
  FFF62C7F  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62C85  EC63              mov.l   [r6], r3
  FFF62C87  EDA40E            mov.l   38h[r10], r4
  FFF62C8A  6C33              shll    #3, r3
  FFF62C8C  4B34              add     r3, r4
  FFF62C8E  EC43              mov.l   [r4], r3
  FFF62C90  EF02              mov.l   sp, r2
  FFF62C92  EFD1              mov.l   r13, r1
  FFF62C94  39F816            bsr.w   sub_FFF6438C  ; XREF OUT: 0xFFF6438C:sub_FFF6438C
  FFF62C97  6101              cmp     #0, r1
  FFF62C99  3BEB00            bne.w   loc_FFF62D84  ; XREF OUT: 0xFFF62D84:loc_FFF62D84
loc_FFF62C9C:
  ; XREF IN: 0xFFF62C5B(Code_Near_Jump)
  FFF62C9C  EC01              mov.l   20h+var_20[sp], r1
  FFF62C9E  FB2249180000      mov.l   #byte_1849, r2  ; XREF OUT: 0x00001849:byte_1849
  FFF62CA4  6603              mov.l   #0, r3
  FFF62CA6  398519            bsr.w   sub_FFF6462B  ; XREF OUT: 0xFFF6462B:sub_FFF6462B
  FFF62CA9  EF16              mov.l   r1, r6
  FFF62CAB  EC01              mov.l   20h+var_20[sp], r1
  FFF62CAD  6602              mov.l   #0, r2
  FFF62CAF  CF66              mov.b   r6, r6
  FFF62CB1  39BFFB            bsr.w   sub_FFF62870  ; XREF OUT: 0xFFF62870:sub_FFF62870
  FFF62CB4  6106              cmp     #0, r6
  FFF62CB6  3AB600            beq.w   loc_FFF62D6C  ; XREF OUT: 0xFFF62D6C:loc_FFF62D6C
  FFF62CB9  FBF2EC180000      mov.l   #byte_18EC, r15  ; XREF OUT: 0x000018EC:byte_18EC
  FFF62CBF  7EAF              push.l  r15
  FFF62CC1  FB421C180000      mov.l   #byte_181C, r4  ; XREF OUT: 0x0000181C:byte_181C
  FFF62CC7  EF93              mov.l   r9, r3
  FFF62CC9  388200            bra.w   loc_FFF62D4B  ; XREF OUT: 0xFFF62D4B:loc_FFF62D4B
loc_FFF62CCC:
  ; XREF IN: 0xFFF62BC2(Code_Near_Jump)
  FFF62CCC  6115              cmp     #1, r5
  FFF62CCE  3B9E00            bne.w   loc_FFF62D6C  ; XREF OUT: 0xFFF62D6C:loc_FFF62D6C
  FFF62CD1  6107              cmp     #0, r7
  FFF62CD3  200E              beq.b   loc_FFF62CE1  ; XREF OUT: 0xFFF62CE1:loc_FFF62CE1
  FFF62CD5  FB36FF            mov.l   #-1, r3
  FFF62CD8  EF71              mov.l   r7, r1
  FFF62CDA  EFD2              mov.l   r13, r2
  FFF62CDC  7F83              scmpu
  FFF62CDE  3B8E00            bne.w   loc_FFF62D6C  ; XREF OUT: 0xFFF62D6C:loc_FFF62D6C
loc_FFF62CE1:
  ; XREF IN: 0xFFF62CD3(Code_Near_Jump)
  FFF62CE1  EFB1              mov.l   r11, r1
  FFF62CE3  6602              mov.l   #0, r2
  FFF62CE5  FB36FF            mov.l   #-1, r3
  FFF62CE8  7F80              suntil.b
  FFF62CEA  FB56FE            mov.l   #-2, r5
  FFF62CED  A90E              mov.l   20h+var_C[sp], r6
  FFF62CEF  4335              sub     r3, r5
  FFF62CF1  6602              mov.l   #0, r2
  FFF62CF3  FE0562            mov.b   r2, [r5, r6]
  FFF62CF6  EFC1              mov.l   r12, r1
  FFF62CF8  FB36FF            mov.l   #-1, r3
  FFF62CFB  7F80              suntil.b
  FFF62CFD  EFD2              mov.l   r13, r2
  FFF62CFF  6011              sub     #1, r1
  FFF62D01  7F87              smovu
  FFF62D03  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62D09  EC63              mov.l   [r6], r3
  FFF62D0B  EDA40E            mov.l   38h[r10], r4
  FFF62D0E  6C33              shll    #3, r3
  FFF62D10  4B34              add     r3, r4
  FFF62D12  EC43              mov.l   [r4], r3
  FFF62D14  EF02              mov.l   sp, r2
  FFF62D16  EFD1              mov.l   r13, r1
  FFF62D18  397416            bsr.w   sub_FFF6438C  ; XREF OUT: 0xFFF6438C:sub_FFF6438C
  FFF62D1B  6101              cmp     #0, r1
  FFF62D1D  2167              bne.b   loc_FFF62D84  ; XREF OUT: 0xFFF62D84:loc_FFF62D84
  FFF62D1F  EC01              mov.l   20h+var_20[sp], r1
  FFF62D21  FB2249180000      mov.l   #byte_1849, r2  ; XREF OUT: 0x00001849:byte_1849
  FFF62D27  6603              mov.l   #0, r3
  FFF62D29  390219            bsr.w   sub_FFF6462B  ; XREF OUT: 0xFFF6462B:sub_FFF6462B
  FFF62D2C  EF16              mov.l   r1, r6
  FFF62D2E  EC01              mov.l   20h+var_20[sp], r1
  FFF62D30  6602              mov.l   #0, r2
  FFF62D32  CF66              mov.b   r6, r6
  FFF62D34  393CFB            bsr.w   sub_FFF62870  ; XREF OUT: 0xFFF62870:sub_FFF62870
  FFF62D37  6106              cmp     #0, r6
  FFF62D39  2033              beq.b   loc_FFF62D6C  ; XREF OUT: 0xFFF62D6C:loc_FFF62D6C
  FFF62D3B  FBF2EC180000      mov.l   #byte_18EC, r15  ; XREF OUT: 0x000018EC:byte_18EC
  FFF62D41  7EAF              push.l  r15
  FFF62D43  FB421C180000      mov.l   #byte_181C, r4  ; XREF OUT: 0x0000181C:byte_181C
  FFF62D49  EFD3              mov.l   r13, r3
loc_FFF62D4B:
  ; XREF IN: 0xFFF62CC9(Code_Near_Jump)
  FFF62D4B  FB2222180100      mov.l   #byte_11822, r2  ; XREF OUT: 0x00011822:byte_11822
  FFF62D51  FB12A9180100      mov.l   #byte_118A9, r1  ; XREF OUT: 0x000118A9:byte_118A9
  FFF62D57  3960FB            bsr.w   sub_FFF628B7  ; XREF OUT: 0xFFF628B7:sub_FFF628B7
  FFF62D5A  6240              add     #4, sp
  FFF62D5C  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62D62  A904              mov.l   20h+var_10[sp], r4
  FFF62D64  EC65              mov.l   [r6], r5
  FFF62D66  6618              mov.l   #1, r8
  FFF62D68  D345              mov.w   r5, [r4]
  FFF62D6A  2E26              bra.b   loc_FFF62D90  ; XREF OUT: 0xFFF62D90:loc_FFF62D90
loc_FFF62D6C:
  ; XREF IN: 0xFFF62B8C(Code_Near_Jump), 0xFFF62BF6(Code_Near_Jump), 0xFFF62BFE(Code_Near_Jump), 0xFFF62C19(Code_Near_Jump), 0xFFF62CB6(Code_Near_Jump), 0xFFF62CCE(Code_Near_Jump), 0xFFF62CDE(Code_Near_Jump), 0xFFF62D39(Code_Near_Jump)
  FFF62D6C  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62D72  EC65              mov.l   [r6], r5
  FFF62D74  FBF22C140000      mov.l   #byte_142C, r15  ; XREF OUT: 0x0000142C:byte_142C
  FFF62D7A  6215              add     #1, r5
  FFF62D7C  0684F5            cmp     [r15].l, r5
  FFF62D7F  2805              bge.b   loc_FFF62D84  ; XREF OUT: 0xFFF62D84:loc_FFF62D84
  FFF62D81  380EFE            bra.w   loc_FFF62B8F  ; XREF OUT: 0xFFF62B8F:loc_FFF62B8F
loc_FFF62D84:
  ; XREF IN: 0xFFF62BB3(Code_Near_Jump), 0xFFF62BE9(Code_Near_Jump), 0xFFF62C58(Code_Near_Jump), 0xFFF62C99(Code_Near_Jump), 0xFFF62D1D(Code_Near_Jump), 0xFFF62D7F(Code_Near_Jump)
  FFF62D84  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62D8A  E10606            mov.l   20h+var_8[sp], [r6]
  FFF62D8D  ED0801            mov.l   20h+var_1C[sp], r8
loc_FFF62D90:
  ; XREF IN: 0xFFF62D6A(Code_Near_Jump)
  FFF62D90  5B81              movu.b  r8, r1
  FFF62D92  3F6D10            rtsd    #40h, r6-r13
