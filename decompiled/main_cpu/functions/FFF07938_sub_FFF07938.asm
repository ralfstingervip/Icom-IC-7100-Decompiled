; ============================================================================
; Function: sub_FFF07938
; Address:  0xFFF07938 - 0xFFF07B3A (size=514 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0A6D8 (sub_FFF0A686) [Code_Near_Call]
; Callees (16):
;   -> 0xFFF1AABF (sub_FFF1AABF) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF0E4BE (sub_FFF0E4BE) [Code_Near_Call]
;   -> 0xFFF20503 (sub_FFF20503) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF05884 (sub_FFF05884) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3ED23 (sub_FFF3ED23) [Code_Near_Call]
;   -> 0xFFF205B8 (sub_FFF205B8) [Code_Near_Call]
;   -> 0xFFF3EED3 (sub_FFF3EED3) [Code_Near_Call]
;   -> 0xFFF299C5 (sub_FFF299C5) [Code_Near_Call]
;   -> 0xFFF3EEE5 (sub_FFF3EEE5) [Code_Near_Call]
;   -> 0xFFF3C4FD (sub_FFF3C4FD) [Code_Near_Call]
;   -> 0xFFF3C50C (sub_FFF3C50C) [Code_Near_Call]
; ============================================================================

sub_FFF07938:
  ; XREF IN: 0xFFF7D504(Data_Offset)
  FFF07938  6604              mov.l   #0, r4
  FFF0793A  EF43              mov.l   r4, r3
  FFF0793C  6612              mov.l   #1, r2
  FFF0793E  5B11              movu.b  r1, r1
  FFF07940  09                bra.s   loc_FFF07949  ; XREF OUT: 0xFFF07949:loc_FFF07949
loc_FFF07941:
  ; XREF IN: 0xFFF7D554(Data_Offset)
  FFF07941  6603              mov.l   #0, r3
  FFF07943  6614              mov.l   #1, r4
  FFF07945  EF32              mov.l   r3, r2
  FFF07947  5B11              movu.b  r1, r1
loc_FFF07949:
  ; XREF IN: 0xFFF07940(Code_Near_Jump), 0xFFF0A6D8(Code_Near_Call)
  FFF07949  6E6C              pushm   r6-r12
  FFF0794B  6080              sub     #8, sp
  FFF0794D  FB52AED50000      mov.l   #byte_D5AE, r5  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF07953  C303              mov.b   r3, 24h+var_24[sp]
  FFF07955  5853              movu.b  [r5], r3
  FFF07957  5B2C              movu.b  r2, r12
  FFF07959  660B              mov.l   #0, r11
  FFF0795B  FB22ADD50000      mov.l   #byte_D5AD, r2  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF07961  662A              mov.l   #2, r10
  FFF07963  C70B04            mov.b   r11, 24h+var_20[sp]
  FFF07966  4423              cmp     [r2], r3
  FFF07968  14                beq.s   loc_FFF0796C  ; XREF OUT: 0xFFF0796C:loc_FFF0796C
  FFF07969  713B01            add     #1, r3, r11
loc_FFF0796C:
  ; XREF IN: 0xFFF07968(Code_Near_Jump)
  FFF0796C  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF07972  6607              mov.l   #0, r7
  FFF07974  5B11              movu.b  r1, r1
  FFF07976  B0D6              movu.b  2[r5], r6
  FFF07978  EF79              mov.l   r7, r9
  FFF0797A  6121              cmp     #2, r1
  FFF0797C  2134              bne.b   loc_FFF079B0  ; XREF OUT: 0xFFF079B0:loc_FFF079B0
  FFF0797E  B0DF              movu.b  3[r5], r7
  FFF07980  6124              cmp     #2, r4
  FFF07982  202C              beq.b   loc_FFF079AE  ; XREF OUT: 0xFFF079AE:loc_FFF079AE
  FFF07984  6156              cmp     #5, r6
  FFF07986  2128              bne.b   loc_FFF079AE  ; XREF OUT: 0xFFF079AE:loc_FFF079AE
  FFF07988  6107              cmp     #0, r7
  FFF0798A  2124              bne.b   loc_FFF079AE  ; XREF OUT: 0xFFF079AE:loc_FFF079AE
  FFF0798C  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07992  3C0401            mov.b   #1, 24h+var_20[sp]
  FFF07995  6606              mov.l   #0, r6
  FFF07997  F457              btst    #7, [r5].b
  FFF07999  2117              bne.b   loc_FFF079B0  ; XREF OUT: 0xFFF079B0:loc_FFF079B0
  FFF0799B  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF079A1  EC45              mov.l   [r4], r5
  FFF079A3  740580969800      cmp     #989680h, r5
  FFF079A9  2307              bltu.b  loc_FFF079B0  ; XREF OUT: 0xFFF079B0:loc_FFF079B0
  FFF079AB  6616              mov.l   #1, r6
  FFF079AD  0B                bra.s   loc_FFF079B0  ; XREF OUT: 0xFFF079B0:loc_FFF079B0
loc_FFF079AE:
  ; XREF IN: 0xFFF07982(Code_Near_Jump), 0xFFF07986(Code_Near_Jump), 0xFFF0798A(Code_Near_Jump)
  FFF079AE  6619              mov.l   #1, r9
loc_FFF079B0:
  ; XREF IN: 0xFFF0797C(Code_Near_Jump), 0xFFF07999(Code_Near_Jump), 0xFFF079A9(Code_Near_Jump), 0xFFF079AD(Code_Near_Jump)
  FFF079B0  EF61              mov.l   r6, r1
  FFF079B2  050D3101          bsr.a   sub_FFF1AABF  ; XREF OUT: 0xFFF1AABF:sub_FFF1AABF
  FFF079B6  6608              mov.l   #0, r8
  FFF079B8  6101              cmp     #0, r1
  FFF079BA  2079              beq.b   loc_FFF07A33  ; XREF OUT: 0xFFF07A33:loc_FFF07A33
  FFF079BC  EF61              mov.l   r6, r1
  FFF079BE  059A2F01          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF079C2  EF16              mov.l   r1, r6
  FFF079C4  755111            cmp     #11h, r1
  FFF079C7  246C              bgtu.b  loc_FFF07A33  ; XREF OUT: 0xFFF07A33:loc_FFF07A33
  FFF079C9  FB525181F9FF      mov.l   #unk_FFF98151, r5  ; XREF OUT: 0xFFF98151:unk_FFF98151
  FFF079CF  FEC656            movu.b  [r6, r5], r6
  FFF079D2  7556FF            cmp     #-1, r6
  FFF079D5  205E              beq.b   loc_FFF07A33  ; XREF OUT: 0xFFF07A33:loc_FFF07A33
  FFF079D7  5805              movu.b  24h+var_24[sp], r5
  FFF079D9  6125              cmp     #2, r5
  FFF079DB  2858              bge.b   loc_FFF07A33  ; XREF OUT: 0xFFF07A33:loc_FFF07A33
  FFF079DD  6105              cmp     #0, r5
  FFF079DF  200C              beq.b   loc_FFF079EB  ; XREF OUT: 0xFFF079EB:loc_FFF079EB
  FFF079E1  EF61              mov.l   r6, r1
  FFF079E3  05DB6A00          bsr.a   sub_FFF0E4BE  ; XREF OUT: 0xFFF0E4BE:sub_FFF0E4BE
  FFF079E7  6101              cmp     #0, r1
  FFF079E9  204A              beq.b   loc_FFF07A33  ; XREF OUT: 0xFFF07A33:loc_FFF07A33
loc_FFF079EB:
  ; XREF IN: 0xFFF079DF(Code_Near_Jump)
  FFF079EB  6109              cmp     #0, r9
  FFF079ED  2116              bne.b   loc_FFF07A03  ; XREF OUT: 0xFFF07A03:loc_FFF07A03
  FFF079EF  6607              mov.l   #0, r7
  FFF079F1  610C              cmp     #0, r12
  FFF079F3  213E              bne.b   loc_FFF07A31  ; XREF OUT: 0xFFF07A31:loc_FFF07A31
  FFF079F5  5802              movu.b  24h+var_24[sp], r2
  FFF079F7  5BB3              movu.b  r11, r3
  FFF079F9  EF61              mov.l   r6, r1
  FFF079FB  05088B01          bsr.a   sub_FFF20503  ; XREF OUT: 0xFFF20503:sub_FFF20503
  FFF079FF  EF17              mov.l   r1, r7
  FFF07A01  2E30              bra.b   loc_FFF07A31  ; XREF OUT: 0xFFF07A31:loc_FFF07A31
loc_FFF07A03:
  ; XREF IN: 0xFFF079ED(Code_Near_Jump)
  FFF07A03  EF71              mov.l   r7, r1
  FFF07A05  05BA3001          bsr.a   sub_FFF1AABF  ; XREF OUT: 0xFFF1AABF:sub_FFF1AABF
  FFF07A09  6101              cmp     #0, r1
  FFF07A0B  2028              beq.b   loc_FFF07A33  ; XREF OUT: 0xFFF07A33:loc_FFF07A33
  FFF07A0D  610C              cmp     #0, r12
  FFF07A0F  11                beq.s   loc_FFF07A18  ; XREF OUT: 0xFFF07A18:loc_FFF07A18
  FFF07A10  FD745703          min     #3, r7
  FFF07A14  FD744701          max     #1, r7
loc_FFF07A18:
  ; XREF IN: 0xFFF07A0F(Code_Near_Jump)
  FFF07A18  6196              cmp     #9, r6
  FFF07A1A  1F                bne.s   loc_FFF07A21  ; XREF OUT: 0xFFF07A21:loc_FFF07A21
  FFF07A1B  5B77              movu.b  r7, r7
  FFF07A1D  6117              cmp     #1, r7
  FFF07A1F  2010              beq.b   loc_FFF07A2F  ; XREF OUT: 0xFFF07A2F:loc_FFF07A2F
loc_FFF07A21:
  ; XREF IN: 0xFFF07A1A(Code_Near_Jump)
  FFF07A21  6196              cmp     #9, r6
  FFF07A23  2010              beq.b   loc_FFF07A33  ; XREF OUT: 0xFFF07A33:loc_FFF07A33
  FFF07A25  5B77              movu.b  r7, r7
  FFF07A27  6117              cmp     #1, r7
  FFF07A29  290A              blt.b   loc_FFF07A33  ; XREF OUT: 0xFFF07A33:loc_FFF07A33
  FFF07A2B  6137              cmp     #3, r7
  FFF07A2D  2A06              bgt.b   loc_FFF07A33  ; XREF OUT: 0xFFF07A33:loc_FFF07A33
loc_FFF07A2F:
  ; XREF IN: 0xFFF07A1F(Code_Near_Jump)
  FFF07A2F  6017              sub     #1, r7
loc_FFF07A31:
  ; XREF IN: 0xFFF079F3(Code_Near_Jump), 0xFFF07A01(Code_Near_Jump)
  FFF07A31  6618              mov.l   #1, r8
loc_FFF07A33:
  ; XREF IN: 0xFFF079BA(Code_Near_Jump), 0xFFF079C7(Code_Near_Jump), 0xFFF079D5(Code_Near_Jump), 0xFFF079DB(Code_Near_Jump), 0xFFF079E9(Code_Near_Jump), 0xFFF07A0B(Code_Near_Jump), 0xFFF07A23(Code_Near_Jump), 0xFFF07A29(Code_Near_Jump), ... (+1)
  FFF07A33  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF07A39  5A45B105          movu.b  5B1h[r4], r5
  FFF07A3D  6105              cmp     #0, r5
  FFF07A3F  16                beq.s   loc_FFF07A45  ; XREF OUT: 0xFFF07A45:loc_FFF07A45
  FFF07A40  6186              cmp     #8, r6
  FFF07A42  13                beq.s   loc_FFF07A45  ; XREF OUT: 0xFFF07A45:loc_FFF07A45
  FFF07A43  6608              mov.l   #0, r8
loc_FFF07A45:
  ; XREF IN: 0xFFF07A3F(Code_Near_Jump), 0xFFF07A42(Code_Near_Jump)
  FFF07A45  5BBB              movu.b  r11, r11
  FFF07A47  610B              cmp     #0, r11
  FFF07A49  2118              bne.b   loc_FFF07A61  ; XREF OUT: 0xFFF07A61:loc_FFF07A61
  FFF07A4B  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF07A51  F457              btst    #7, [r5].b
  FFF07A53  200E              beq.b   loc_FFF07A61  ; XREF OUT: 0xFFF07A61:loc_FFF07A61
  FFF07A55  05885C01          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF07A59  6151              cmp     #5, r1
  FFF07A5B  1E                bne.s   loc_FFF07A61  ; XREF OUT: 0xFFF07A61:loc_FFF07A61
  FFF07A5C  6186              cmp     #8, r6
  FFF07A5E  13                beq.s   loc_FFF07A61  ; XREF OUT: 0xFFF07A61:loc_FFF07A61
  FFF07A5F  6608              mov.l   #0, r8
loc_FFF07A61:
  ; XREF IN: 0xFFF07A49(Code_Near_Jump), 0xFFF07A53(Code_Near_Jump), 0xFFF07A5B(Code_Near_Jump), 0xFFF07A5E(Code_Near_Jump)
  FFF07A61  0549BB03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF07A65  6101              cmp     #0, r1
  FFF07A67  3BCE00            bne.w   loc_FFF07B35  ; XREF OUT: 0xFFF07B35:loc_FFF07B35
  FFF07A6A  6108              cmp     #0, r8
  FFF07A6C  3AC900            beq.w   loc_FFF07B35  ; XREF OUT: 0xFFF07B35:loc_FFF07B35
  FFF07A6F  610B              cmp     #0, r11
  FFF07A71  2113              bne.b   loc_FFF07A84  ; XREF OUT: 0xFFF07A84:loc_FFF07A84
  FFF07A73  0511DEFF          bsr.a   sub_FFF05884  ; XREF OUT: 0xFFF05884:sub_FFF05884
  FFF07A77  6101              cmp     #0, r1
  FFF07A79  2011              beq.b   loc_FFF07A8A  ; XREF OUT: 0xFFF07A8A:loc_FFF07A8A
  FFF07A7B  05B96E03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF07A7F  05936F03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF07A83  0F                bra.s   loc_FFF07A8A  ; XREF OUT: 0xFFF07A8A:loc_FFF07A8A
loc_FFF07A84:
  ; XREF IN: 0xFFF07A71(Code_Near_Jump)
  FFF07A84  6611              mov.l   #1, r1
  FFF07A86  059D7203          bsr.a   sub_FFF3ED23  ; XREF OUT: 0xFFF3ED23:sub_FFF3ED23
loc_FFF07A8A:
  ; XREF IN: 0xFFF07A79(Code_Near_Jump), 0xFFF07A83(Code_Near_Jump)
  FFF07A8A  EFB1              mov.l   r11, r1
  FFF07A8C  052C8B01          bsr.a   sub_FFF205B8  ; XREF OUT: 0xFFF205B8:sub_FFF205B8
  FFF07A90  FB22C1D50000      mov.l   #byte_D5C1, r2  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF07A96  B125              movu.b  4[r2], r5
  FFF07A98  EF64              mov.l   r6, r4
  FFF07A9A  7625F000          and     #0F0h, r5
  FFF07A9E  64F4              and     #0Fh, r4
  FFF07AA0  5754              or      r5, r4
  FFF07AA2  EF75              mov.l   r7, r5
  FFF07AA4  64F5              and     #0Fh, r5
  FFF07AA6  64F4              and     #0Fh, r4
  FFF07AA8  6C45              shll    #4, r5
  FFF07AAA  5754              or      r5, r4
  FFF07AAC  8124              mov.b   r4, 4[r2]
  FFF07AAE  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07AB4  F400              btst    #0, [sp].b
  FFF07AB6  FCFD2205          bmgeu   #7, 5[r2].b
  FFF07ABA  F447              btst    #7, [r4].b
  FFF07ABC  210E              bne.b   loc_FFF07ACA  ; XREF OUT: 0xFFF07ACA:loc_FFF07ACA
  FFF07ABE  EFB1              mov.l   r11, r1
  FFF07AC0  05F88A01          bsr.a   sub_FFF205B8  ; XREF OUT: 0xFFF205B8:sub_FFF205B8
  FFF07AC4  050F7403          bsr.a   sub_FFF3EED3  ; XREF OUT: 0xFFF3EED3:sub_FFF3EED3
  FFF07AC8  2E5A              bra.b   loc_FFF07B22  ; XREF OUT: 0xFFF07B22:loc_FFF07B22
loc_FFF07ACA:
  ; XREF IN: 0xFFF07ABC(Code_Near_Jump)
  FFF07ACA  F04F              bclr    #7, [r4].b
  FFF07ACC  FB121FAF0000      mov.l   #byte_AF1F, r1  ; XREF OUT: 0x0000AF1F:byte_AF1F
  FFF07AD2  05F31E02          bsr.a   sub_FFF299C5  ; XREF OUT: 0xFFF299C5:sub_FFF299C5
  FFF07AD6  FB3220AF0000      mov.l   #byte_AF20, r3  ; XREF OUT: 0x0000AF20:byte_AF20
  FFF07ADC  EC35              mov.l   [r3], r5
  FFF07ADE  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF07AE4  E345              mov.l   r5, [r4]
  FFF07AE6  B104              movu.b  24h+var_20[sp], r4
  FFF07AE8  6104              cmp     #0, r4
  FFF07AEA  2026              beq.b   loc_FFF07B10  ; XREF OUT: 0xFFF07B10:loc_FFF07B10
  FFF07AEC  6106              cmp     #0, r6
  FFF07AEE  2122              bne.b   loc_FFF07B10  ; XREF OUT: 0xFFF07B10:loc_FFF07B10
  FFF07AF0  740580969800      cmp     #989680h, r5
  FFF07AF6  231A              bltu.b  loc_FFF07B10  ; XREF OUT: 0xFFF07B10:loc_FFF07B10
  FFF07AF8  FB22C1D50000      mov.l   #byte_D5C1, r2  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF07AFE  B123              movu.b  4[r2], r3
  FFF07B00  64F7              and     #0Fh, r7
  FFF07B02  7623F000          and     #0F0h, r3
  FFF07B06  7803              bset    #0, r3
  FFF07B08  64F3              and     #0Fh, r3
  FFF07B0A  6C47              shll    #4, r7
  FFF07B0C  5773              or      r7, r3
  FFF07B0E  8123              mov.b   r3, 4[r2]
loc_FFF07B10:
  ; XREF IN: 0xFFF07AEA(Code_Near_Jump), 0xFFF07AEE(Code_Near_Jump), 0xFFF07AF6(Code_Near_Jump)
  FFF07B10  EFB1              mov.l   r11, r1
  FFF07B12  05A68A01          bsr.a   sub_FFF205B8  ; XREF OUT: 0xFFF205B8:sub_FFF205B8
  FFF07B16  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07B1C  F047              bset    #7, [r4].b
  FFF07B1E  05C77303          bsr.a   sub_FFF3EEE5  ; XREF OUT: 0xFFF3EEE5:sub_FFF3EEE5
loc_FFF07B22:
  ; XREF IN: 0xFFF07AC8(Code_Near_Jump)
  FFF07B22  610B              cmp     #0, r11
  FFF07B24  17                beq.s   loc_FFF07B2B  ; XREF OUT: 0xFFF07B2B:loc_FFF07B2B
  FFF07B25  6601              mov.l   #0, r1
  FFF07B27  05FC7103          bsr.a   sub_FFF3ED23  ; XREF OUT: 0xFFF3ED23:sub_FFF3ED23
loc_FFF07B2B:
  ; XREF IN: 0xFFF07B24(Code_Near_Jump)
  FFF07B2B  05D24903          bsr.a   sub_FFF3C4FD  ; XREF OUT: 0xFFF3C4FD:sub_FFF3C4FD
  FFF07B2F  05DD4903          bsr.a   sub_FFF3C50C  ; XREF OUT: 0xFFF3C50C:sub_FFF3C50C
  FFF07B33  660A              mov.l   #0, r10
loc_FFF07B35:
  ; XREF IN: 0xFFF07A67(Code_Near_Jump), 0xFFF07A6C(Code_Near_Jump)
  FFF07B35  EFA1              mov.l   r10, r1
  FFF07B37  3F6C09            rtsd    #24h, r6-r12
