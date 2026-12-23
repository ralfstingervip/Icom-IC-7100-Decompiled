; ============================================================================
; Function: sub_223F0
; Address:  0x000223F0 - 0x00022943 (size=1363 bytes, chunks=1)
; Callers (1):
;   <- 0x00023C22 (sub_23BA2) [Code_Near_Call]
; Callees (5):
;   -> 0x0002211F (sub_2211F) [Code_Near_Call]
;   -> 0x000222F2 (sub_222F2) [Code_Near_Call]
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
;   -> 0x0002236C (sub_2236C) [Code_Near_Call]
;   -> 0x00028311 (sub_28311) [Code_Near_Call]
; Strings referenced (1):
;   0x000000C0: '1.00-0000'
; ============================================================================

sub_223F0:
  ; XREF IN: 0x00023C22(Code_Near_Call)
  000223F0  3876              psh     T3, T2
  000223F2  50D5              pshboth XAR5
  000223F4  76002A78          mov     #2Ah, T3
  000223F8  51F5              || pshboth XAR7
  000223FA  EC01DE            amar    *AR0, XAR5
  000223FD  51E5              || pshboth XAR6
  000223FF  4E9E              aadd    #-62h, SP
  00022401  ECA1BE            amar    *AR5, XAR3
  00022404  ECA1CE            amar    *AR5, XAR4
  00022407  EB90A5            mov     XAR2, dbl(DBIER1)  ; XREF OUT: 0x00000090:MMR_DBIER1
  0002240A  C498              mov     T0, SSP  ; XREF OUT: 0x00000098:MMR_SSP
  0002240C  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  0002240F  EB9495            mov     XAR1, dbl(IVPH)  ; XREF OUT: 0x00000094:MMR_IVPH
  00022412  ECA1AE            amar    *AR5, XAR2
  00022415  170039            || mov #3, BRC0
  00022418  8C9AB51403        mov     T1, SP  ; XREF OUT: 0x0000009A:MMR_SP
  0002241D  8D98C7            sub     SSP, T3  ; XREF OUT: 0x00000098:MMR_SSP
  00022420  1C772C            || aadd #2Ch, AR4
  00022423  1434A4            aadd    #34h, AR2
  00022426  4BA9              || rptblocal loc_22451  ; XREF OUT: 0x00022451:loc_22451
  00022428  A961              mov     *AR3, AR1
  0002242A  C973              mov     AR1, *(AR3+T1)
  0002242C  A97B              mov     -AR3, AR1
  0002242E  C97D              mov     AR1, *(AR3+T0B)
  00022430  A96D000A          mov     *AR3(#0Ah), AR1
  00022434  C96D000B          mov     AR1, *AR3(#0Bh)
  00022438  A96D000F          mov     *AR3(#0Fh), AR1
  0002243C  C96D0010          mov     AR1, *AR3(#10h)
  00022440  EC41FE            amar    *AR2, XAR7
  00022443  EC819E            amar    *AR4, XAR1
  00022446  4D07              || rpt #7
  00022448  802794            mov     *AR1+, *AR7+
  0002244B  1408C6            asub    #8, AR4
  0002244E  1408A6            asub    #8, AR2
loc_22451:
  ; XREF IN: 0x00022426(Data_Informational)
  00022451  B465              amar    *AR3-
  00022453  A5AD003C          mov     *AR5(#3Ch), T1
  00022457  ED908F            mov     dbl(DBIER1), XAR0  ; XREF OUT: 0x00000090:MMR_DBIER1
  0002245A  ED949F            mov     dbl(IVPH), XAR1  ; XREF OUT: 0x00000094:MMR_IVPH
  0002245D  A49A              mov     SP, T0  ; XREF OUT: 0x0000009A:MMR_SP
  0002245F  AA98              mov     SSP, AR2  ; XREF OUT: 0x00000098:MMR_SSP
  00022461  08FCBB            call    sub_2211F  ; XREF OUT: 0x0002211F:sub_2211F
  00022464  C49A              mov     T0, SP  ; XREF OUT: 0x0000009A:MMR_SP
  00022466  ED908F            mov     dbl(DBIER1), XAR0  ; XREF OUT: 0x00000090:MMR_DBIER1
  00022469  A498              mov     SSP, T0  ; XREF OUT: 0x00000098:MMR_SSP
  0002246B  08FE84            call    sub_222F2  ; XREF OUT: 0x000222F2:sub_222F2
  0002246E  A9AD003C          mov     *AR5(#3Ch), AR1
  00022472  AA9A              mov     SP, AR2  ; XREF OUT: 0x0000009A:MMR_SP
  00022474  1294A0            cmp     AR1 < AR2, TC1
  00022477  63E4              bcc     loc_22480, TC1  ; XREF OUT: 0x00022480:loc_22480
  00022479  229A              mov     AR1, AR2
  0002247B  D79AAA            sub     SP, AR2  ; XREF OUT: 0x0000009A:MMR_SP
  0002247E  4A04              b       loc_22484  ; XREF OUT: 0x00022484:loc_22484
loc_22480:
  ; XREF IN: 0x00022477(Code_Near_Jump)
  00022480  A99A              mov     SP, AR1  ; XREF OUT: 0x0000009A:MMR_SP
  00022482  279A              || sub AR1, AR2
loc_22484:
  ; XREF IN: 0x0002247E(Code_Near_Jump)
  00022484  C99E              mov     AR1, CDPH  ; XREF OUT: 0x0000009E:MMR_CDPH
  00022486  3D49              || mov #4, AR1
  00022488  129870            cmp     AR1 >= T3, TC1
  0002248B  CA9C              mov     AR2, SPH  ; XREF OUT: 0x0000009C:MMR_SPH
  0002248D  3D01              || mov #0, AC1
  0002248F  046434            bcc     loc_224C6, TC1  ; XREF OUT: 0x000224C6:loc_224C6
  00022492  7C000597          sub     #5, T3, AR1
  00022496  529E              mov     AR1, BRC0
  00022498  EC04CE            amar    ST0_55, XAR4  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002249B  ED94BF            mov     dbl(IVPH), XAR3  ; XREF OUT: 0x00000094:MMR_IVPH
  0002249E  7C000467          sub     #4, T3, T2
  000224A2  1470B2            asub    T3, AR3
  000224A5  1430B4            aadd    #30h, AR3
  000224A8  4B97              || rptblocal loc_224C1  ; XREF OUT: 0x000224C1:loc_224C1
  000224AA  3C00              mov     #0, AC0
  000224AC  EC61AE            amar    *AR3, XAR2
  000224AF  4C0E              rpt     #0Eh
  000224B1  8D41A6            add     *AR2, AC0
  000224B4  1C0018            || aadd #18h, AR2
  000224B7  A99C              mov     SPH, AR1  ; XREF OUT: 0x0000009C:MMR_SPH
  000224B9  3495              neg     AR1, T1
  000224BB  2401              add     AC0, AC1
  000224BD  B463              amar    *AR3+
  000224BF  5D05              || sfts AC0, T1
loc_224C1:
  ; XREF IN: 0x000224A8(Data_Informational)
  000224C1  EB8308            mov     AC0, dbl(*AR4+)
  000224C4  4A02              b       loc_224C8  ; XREF OUT: 0x000224C8:loc_224C8
loc_224C6:
  ; XREF IN: 0x0002248F(Code_Near_Jump)
  000224C6  3C06              mov     #0, T2
loc_224C8:
  ; XREF IN: 0x000224C4(Code_Near_Jump)
  000224C8  ED94FF            mov     dbl(IVPH), XAR7  ; XREF OUT: 0x00000094:MMR_IVPH
  000224CB  76002398          mov     #23h, AR1
  000224CF  126890            cmp     T2 >= AR1, TC1
  000224D2  1470F2            asub    T3, AR7
  000224D5  3D00              || mov #0, AC0
  000224D7  046431            bcc     loc_2250B, TC1  ; XREF OUT: 0x0002250B:loc_2250B
  000224DA  76002298          mov     #22h, AR1
  000224DE  EC04AE            amar    ST0_55, XAR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  000224E1  2769              || sub T2, AR1
  000224E3  ED90BF            mov     dbl(DBIER1), XAR3  ; XREF OUT: 0x00000090:MMR_DBIER1
  000224E6  529E              mov     AR1, BRC0
  000224E8  2362              || mov T2, AC2
  000224EA  90A3              mov     XAR2, AC3
  000224EC  5020              sftl    AC2, #1
  000224EE  2423              add     AC2, AC3
  000224F0  903A              mov     AC3, XAR2
  000224F2  141AB4            aadd    #1Ah, AR3
  000224F5  4B90              || rptblocal loc_22507  ; XREF OUT: 0x00022507:loc_22507
  000224F7  3C02              mov     #0, AC2
  000224F9  EC61CE            amar    *AR3, XAR4
  000224FC  4C0E              rpt     #0Eh
  000224FE  8D81C6            add     *AR4, AC2
  00022501  1C221A            || aadd #1Ah, AR4
  00022504  EB4328            mov     AC2, dbl(*AR2+)
loc_22507:
  ; XREF IN: 0x000224F5(Data_Informational)
  00022507  B463              amar    *AR3+
  00022509  2520              || add AC2, AC0
loc_2250B:
  ; XREF IN: 0x000224D7(Code_Near_Jump)
  0002250B  A99C              mov     SPH, AR1  ; XREF OUT: 0x0000009C:MMR_SPH
  0002250D  3495              neg     AR1, T1
  0002250F  EC04AE            amar    ST0_55, XAR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022512  5D55              || sfts AC1, T1
  00022514  3C00              mov     #0, AC0
  00022516  2501              || add AC0, AC1
  00022518  EBA018            mov     AC1, dbl(@dword_A0)  ; XREF OUT: 0x000000A0:dword_A0
  0002251B  4D07              || rpt #7
  0002251D  ED4300            add     dbl(*AR2+), AC0
  00022520  1601A9            mov     #1Ah, BRC0
  00022523  3D0C              || mov #0, AR4
  00022525  EC41BE            amar    *AR2, XAR3
  00022528  3D19              || mov #1, AR1
  0002252A  CCA4              mov     AR4, @dword_A4  ; XREF OUT: 0x000000A4:dword_A4
  0002252C  1B0010            || or #0, AC0, AC1
  0002252F  1410B6            asub    #10h, AR3
  00022532  4B92              || rptblocal loc_22546  ; XREF OUT: 0x00022546:loc_22546
  00022534  ED4300            add     dbl(*AR2+), AC0
  00022537  ED6302            sub     dbl(*AR3+), AC0
  0002253A  121800            cmp     AC1 >= AC0, TC1
  0002253D  C9A4              mov     AR1, @dword_A4  ; XREF OUT: 0x000000A4:dword_A4
  0002253F  9EF4              xccpart !TC1
  00022541  1A0010            or      #0, AC0, AC1
  00022544  9EF4              xccpart !TC1
loc_22546:
  ; XREF IN: 0x00022532(Data_Informational)
  00022546  4019              add     #1, AR1
  00022548  EDA008            mov     dbl(@dword_A0), AC0  ; XREF OUT: 0x000000A0:dword_A0
  0002254B  A99E              mov     CDPH, AR1  ; XREF OUT: 0x0000009E:MMR_CDPH
  0002254D  110810            || exp AC0, T1
  00022550  EDA008            mov     dbl(@dword_A0), AC0  ; XREF OUT: 0x000000A0:dword_A0
  00022553  5C05              sfts    AC0, T1
  00022555  2759              || sub T1, AR1
  00022557  EBA008            mov     AC0, dbl(@dword_A0)  ; XREF OUT: 0x000000A0:dword_A0
  0002255A  111500            || sfts AC1, #0, AC0
  0002255D  100810            exp     AC0, T1
  00022560  C9A6              mov     AR1, @dword_A4+2  ; XREF OUT: 0x000000A6
  00022562  A99E              mov     CDPH, AR1  ; XREF OUT: 0x0000009E:MMR_CDPH
  00022564  5D15              || sfts AC1, T1, AC0
  00022566  EBA808            mov     AC0, dbl(@dword_A8)  ; XREF OUT: 0x000000A8:dword_A8
  00022569  EDA008            mov     dbl(@dword_A0), AC0  ; XREF OUT: 0x000000A0:dword_A0
  0002256C  2759              || sub T1, AR1
  0002256E  C9AC              mov     AR1, @dword_AC  ; XREF OUT: 0x000000AC:dword_AC
  00022570  767FFF68          mov     #7FFFh, T2
  00022574  9E80              xccpart AC0 == #0
  00022576  040028            bcc     loc_225A1, AC0 == #0  ; XREF OUT: 0x000225A1:loc_225A1
  00022579  2294              mov     AR1, T0
  0002257B  A5A0              mov     @dword_A0, T1  ; XREF OUT: 0x000000A0:dword_A0
  0002257D  EDA808            mov     dbl(@dword_A8), AC0  ; XREF OUT: 0x000000A8:dword_A8
  00022580  A8A6              mov     @dword_A4+2, AR0  ; XREF OUT: 0x000000A6
  00022582  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00022585  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00022589  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  0002258B  4215              sub     #1, T1
  0002258D  5240              mov     T0, hi(AC0)
  0002258F  5C05              sfts    AC0, T1
  00022591  4404              mov     hi(AC0), T0
  00022593  7A20000A          mov     #2000h << #16, AC0
  00022597  2341              || mov T0, AC1
  00022599  10140F            sub     AC1 << #15, AC0
  0002259C  100502            sfts    AC0, #2
  0002259F  4406              mov     hi(AC0), T2
loc_225A1:
  ; XREF IN: 0x00022576(Code_Near_Jump)
  000225A1  A9A4              mov     @dword_A4, AR1  ; XREF OUT: 0x000000A4:dword_A4
  000225A3  EC04BE            amar    ST0_55, XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  000225A6  A5AC              mov     @dword_AC, T1  ; XREF OUT: 0x000000AC:dword_AC
  000225A8  2391              || mov AR1, AC1
  000225AA  90B0              mov     XAR3, AC0
  000225AC  A4A8              mov     @dword_A8, T0  ; XREF OUT: 0x000000A8:dword_A8
  000225AE  5110              || sftl AC1, #1
  000225B0  A99E              mov     CDPH, AR1  ; XREF OUT: 0x0000009E:MMR_CDPH
  000225B2  2510              || add AC1, AC0
  000225B4  9008              mov     AC0, XAR0
  000225B6  08FDB3            call    sub_2236C  ; XREF OUT: 0x0002236C:sub_2236C
  000225B9  A9A4              mov     @dword_A4, AR1  ; XREF OUT: 0x000000A4:dword_A4
  000225BB  EC31BE110000      amar    *(#110000h), XAR3  ; XREF OUT: 0x00220000
  000225C1  5291              mov     AR1, hi(AC1)
  000225C3  90B0              mov     XAR3, AC0
  000225C5  2601              sub     AC0, AC1
  000225C7  5240              mov     T0, hi(AC0)
  000225C9  ECE1BE            amar    *AR7, XAR3
  000225CC  115508            || sfts AC1, #8
  000225CF  A9A6              mov     @dword_A4+2, AR1  ; XREF OUT: 0x000000A6
  000225D1  2501              || add AC0, AC1
  000225D3  1418B4            aadd    #18h, AR3
  000225D6  111530            || sfts AC1, #-16, AC0
  000225D9  C9AD000F          mov     AR1, *AR5(#0Fh)
  000225DD  EBA8B5            mov     XAR3, dbl(@dword_A8)  ; XREF OUT: 0x000000A8:dword_A8
  000225E0  110502            || sfts AC0, #2
  000225E3  C0A1              mov     AC0, *AR5
  000225E5  A9A4              mov     @dword_A4, AR1  ; XREF OUT: 0x000000A4:dword_A4
  000225E7  ED90BF            mov     dbl(DBIER1), XAR3  ; XREF OUT: 0x00000090:MMR_DBIER1
  000225EA  EDA008            mov     dbl(@dword_A0), AC0  ; XREF OUT: 0x000000A0:dword_A0
  000225ED  4347              || sub #4, T3
  000225EF  8CBBF61430        mov     T2, -AR5
  000225F4  EBA0B5            mov     XAR3, dbl(@dword_A0)  ; XREF OUT: 0x000000A0:dword_A0
  000225F7  4189              || add #8, AR1
  000225F9  F7980004          add     #4, SSP  ; XREF OUT: 0x00000098:MMR_SSP
  000225FD  EBB0F5            mov     XAR7, dbl(@dword_B0)  ; XREF OUT: 0x000000B0:dword_B0
  00022600  137890            || cmp T3 >= AR1, TC1
  00022603  BCAD000A          mov     hi(AC0), *AR5(#0Ah)
  00022607  8EB4BB14B51A      mov     XAR3, dbl(@dword_B4)  ; XREF OUT: 0x000000B4:dword_B4
  0002260D  046423            bcc     loc_22633, TC1  ; XREF OUT: 0x00022633:loc_22633
  00022610  A9A4              mov     @dword_A4, AR1  ; XREF OUT: 0x000000A4:dword_A4
  00022612  129470            cmp     AR1 < T3, TC1
  00022615  6764              bcc     loc_22625, TC1  ; XREF OUT: 0x00022625:loc_22625
  00022617  2679              sub     T3, AR1
  00022619  C9B8              mov     AR1, @dword_B8  ; XREF OUT: 0x000000B8:dword_B8
  0002261B  3D09              || mov #0, AR1
  0002261D  C9AC              mov     AR1, @dword_AC  ; XREF OUT: 0x000000AC:dword_AC
  0002261F  3D89              || mov #8, AR1
  00022621  C9A6              mov     AR1, @dword_A4+2  ; XREF OUT: 0x000000A6
  00022623  4A1A              b       loc_2263F  ; XREF OUT: 0x0002263F:loc_2263F
loc_22625:
  ; XREF IN: 0x00022615(Code_Near_Jump)
  00022625  2279              mov     T3, AR1
  00022627  D7A499            sub     @dword_A4, AR1  ; XREF OUT: 0x000000A4:dword_A4
  0002262A  C9AC              mov     AR1, @dword_AC  ; XREF OUT: 0x000000AC:dword_AC
  0002262C  3D89              || mov #8, AR1
  0002262E  D7AC99            sub     @dword_AC, AR1  ; XREF OUT: 0x000000AC:dword_AC
  00022631  4A06              b       loc_22639  ; XREF OUT: 0x00022639:loc_22639
loc_22633:
  ; XREF IN: 0x0002260D(Code_Near_Jump)
  00022633  3C89              mov     #8, AR1
  00022635  C9AC              mov     AR1, @dword_AC  ; XREF OUT: 0x000000AC:dword_AC
  00022637  3D09              || mov #0, AR1
loc_22639:
  ; XREF IN: 0x00022631(Code_Near_Jump)
  00022639  C9A6              mov     AR1, @dword_A4+2  ; XREF OUT: 0x000000A6
  0002263B  3D09              || mov #0, AR1
  0002263D  C9B8              mov     AR1, @dword_B8  ; XREF OUT: 0x000000B8:dword_B8
loc_2263F:
  ; XREF IN: 0x00022623(Code_Near_Jump)
  0002263F  6737              bcc     loc_2264F, T3 <= #0  ; XREF OUT: 0x0002264F:loc_2264F
  00022641  7C000197          sub     #1, T3, AR1
  00022645  529C              mov     AR1, CSR
  00022647  EDA8BF            mov     dbl(@dword_A8), XAR3  ; XREF OUT: 0x000000A8:dword_A8
  0002264A  4800              rpt     CSR
  0002264C  E66300            mov     #0, *AR3+
loc_2264F:
  ; XREF IN: 0x0002263F(Code_Near_Jump)
  0002264F  76002A98          mov     #2Ah, AR1
  00022653  127890            cmp     T3 >= AR1, TC1
  00022656  6764              bcc     loc_22666, TC1  ; XREF OUT: 0x00022666:loc_22666
  00022658  A998              mov     SSP, AR1  ; XREF OUT: 0x00000098:MMR_SSP
  0002265A  4219              sub     #1, AR1
  0002265C  529C              mov     AR1, CSR
  0002265E  EDA0BF            mov     dbl(@dword_A0), XAR3  ; XREF OUT: 0x000000A0:dword_A0
  00022661  4800              rpt     CSR
  00022663  E66300            mov     #0, *AR3+
loc_22666:
  ; XREF IN: 0x00022656(Code_Near_Jump)
  00022666  76002398          mov     #23h, AR1
  0002266A  ECA1FE            amar    *AR5, XAR7
  0002266D  2779              || sub T3, AR1
  0002266F  C9BA              mov     AR1, @dword_B8+2  ; XREF OUT: 0x000000BA
  00022671  3D89              || mov #8, AR1
  00022673  8CBCF91414        mov     AR1, @word_BC  ; XREF OUT: 0x000000BC:word_BC
loc_22678:
  ; XREF IN: 0x000227CD(Code_Near_Jump)
  00022678  A9AC              mov     @dword_AC, AR1  ; XREF OUT: 0x000000AC:dword_AC
  0002267A  3C00              mov     #0, AC0
  0002267C  9EB9              xccpart AR1 <= #0
  0002267E  EBC008            mov     AC0, dbl(@g_dv_dsp_ver_1); DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C0:g_dv_dsp_ver_1
  00022681  9EB9              xccpart AR1 <= #0
  00022683  043933            bcc     loc_226B9, AR1 <= #0  ; XREF OUT: 0x000226B9:loc_226B9
  00022686  A9A4              mov     @dword_A4, AR1  ; XREF OUT: 0x000000A4:dword_A4
  00022688  EDB0BF            mov     dbl(@dword_B0), XAR3  ; XREF OUT: 0x000000B0:dword_B0
  0002268B  EDA8AF            mov     dbl(@dword_A8), XAR2  ; XREF OUT: 0x000000A8:dword_A8
  0002268E  1490B0            aadd    AR1, AR3
  00022691  8AACA91890        mov     @dword_AC, AR1  ; XREF OUT: 0x000000AC:dword_AC
  00022696  4219              sub     #1, AR1
  00022698  529C              mov     AR1, CSR
  0002269A  4800              rpt     CSR
  0002269C  3D00              || mov #0, AC0
  0002269E  D64300            add     *AR2+, AC0
  000226A1  A9AC              mov     @dword_AC, AR1  ; XREF OUT: 0x000000AC:dword_AC
  000226A3  4219              sub     #1, AR1
  000226A5  529C              mov     AR1, CSR
  000226A7  EBC008            mov     AC0, dbl(@g_dv_dsp_ver_1); DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C0:g_dv_dsp_ver_1
  000226AA  4800              rpt     CSR
  000226AC  3D00              || mov #0, AC0
  000226AE  D66300            add     *AR3+, AC0
  000226B1  EDC018            mov     dbl(@g_dv_dsp_ver_1), AC1; DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C0:g_dv_dsp_ver_1
  000226B4  2401              add     AC0, AC1
  000226B6  EBC018            mov     AC1, dbl(@g_dv_dsp_ver_1); DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C0:g_dv_dsp_ver_1
loc_226B9:
  ; XREF IN: 0x00022683(Code_Near_Jump)
  000226B9  A9A6              mov     @dword_A4+2, AR1  ; XREF OUT: 0x000000A6
  000226BB  3C01              mov     #0, AC1
  000226BD  9EB9              xccpart AR1 <= #0
  000226BF  04392A            bcc     loc_226EC, AR1 <= #0  ; XREF OUT: 0x000226EC:loc_226EC
  000226C2  A9B8              mov     @dword_B8, AR1  ; XREF OUT: 0x000000B8:dword_B8
  000226C4  EDB4BF            mov     dbl(@dword_B4), XAR3  ; XREF OUT: 0x000000B4:dword_B4
  000226C7  EDA0AF            mov     dbl(@dword_A0), XAR2  ; XREF OUT: 0x000000A0:dword_A0
  000226CA  1490B0            aadd    AR1, AR3
  000226CD  8AA6A91890        mov     @dword_A4+2, AR1  ; XREF OUT: 0x000000A6
  000226D2  4219              sub     #1, AR1
  000226D4  529C              mov     AR1, CSR
  000226D6  4800              rpt     CSR
  000226D8  3D01              || mov #0, AC1
  000226DA  D64311            add     *AR2+, AC1
  000226DD  A9A6              mov     @dword_A4+2, AR1  ; XREF OUT: 0x000000A6
  000226DF  4219              sub     #1, AR1
  000226E1  529C              mov     AR1, CSR
  000226E3  4800              rpt     CSR
  000226E5  3D00              || mov #0, AC0
  000226E7  D66300            add     *AR3+, AC0
  000226EA  2401              add     AC0, AC1
loc_226EC:
  ; XREF IN: 0x000226BF(Code_Near_Jump)
  000226EC  3C03              mov     #0, AC3
  000226EE  6737              bcc     loc_226FE, T3 <= #0  ; XREF OUT: 0x000226FE:loc_226FE
  000226F0  7C000197          sub     #1, T3, AR1
  000226F4  529C              mov     AR1, CSR
  000226F6  EDA8BF            mov     dbl(@dword_A8), XAR3  ; XREF OUT: 0x000000A8:dword_A8
  000226F9  4800              rpt     CSR
  000226FB  D66333            add     *AR3+, AC3
loc_226FE:
  ; XREF IN: 0x000226EE(Code_Near_Jump)
  000226FE  3C00              mov     #0, AC0
  00022700  6737              bcc     loc_22710, T3 <= #0  ; XREF OUT: 0x00022710:loc_22710
  00022702  7C000197          sub     #1, T3, AR1
  00022706  529C              mov     AR1, CSR
  00022708  EDB0BF            mov     dbl(@dword_B0), XAR3  ; XREF OUT: 0x000000B0:dword_B0
  0002270B  4800              rpt     CSR
  0002270D  D66300            add     *AR3+, AC0
loc_22710:
  ; XREF IN: 0x00022700(Code_Near_Jump)
  00022710  76002398          mov     #23h, AR1
  00022714  127890            cmp     T3 >= AR1, TC1
  00022717  2403              add     AC0, AC3
  00022719  3D02              || mov #0, AC2
  0002271B  6764              bcc     loc_2272B, TC1  ; XREF OUT: 0x0002272B:loc_2272B
  0002271D  A9BA              mov     @dword_B8+2, AR1  ; XREF OUT: 0x000000BA
  0002271F  4219              sub     #1, AR1
  00022721  529C              mov     AR1, CSR
  00022723  EDA0BF            mov     dbl(@dword_A0), XAR3  ; XREF OUT: 0x000000A0:dword_A0
  00022726  4800              rpt     CSR
  00022728  D66322            add     *AR3+, AC2
loc_2272B:
  ; XREF IN: 0x0002271B(Code_Near_Jump)
  0002272B  76002398          mov     #23h, AR1
  0002272F  127890            cmp     T3 >= AR1, TC1
  00022732  3C00              mov     #0, AC0
  00022734  6764              bcc     loc_22744, TC1  ; XREF OUT: 0x00022744:loc_22744
  00022736  A9BA              mov     @dword_B8+2, AR1  ; XREF OUT: 0x000000BA
  00022738  4219              sub     #1, AR1
  0002273A  529C              mov     AR1, CSR
  0002273C  EDB4BF            mov     dbl(@dword_B4), XAR3  ; XREF OUT: 0x000000B4:dword_B4
  0002273F  4800              rpt     CSR
  00022741  D66300            add     *AR3+, AC0
loc_22744:
  ; XREF IN: 0x00022734(Code_Near_Jump)
  00022744  A99C              mov     SPH, AR1  ; XREF OUT: 0x0000009C:MMR_SPH
  00022746  3495              neg     AR1, T1
  00022748  2402              add     AC0, AC2
  0002274A  5C35              sfts    AC3, T1, AC0
  0002274C  3495              neg     AR1, T1
  0002274E  2520              || add AC2, AC0
  00022750  EDC008            mov     dbl(@g_dv_dsp_ver_1), AC0; DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C0:g_dv_dsp_ver_1
  00022753  1B0020            || or #0, AC0, AC2
  00022756  5C05              sfts    AC0, T1
  00022758  FBE16000          mov     #6000h, *AR7
  0002275C  9E82              xccpart AC2 == #0
  0002275E  2410              add     AC1, AC0
  00022760  04023E            bcc     loc_227A1, AC2 == #0  ; XREF OUT: 0x000227A1:loc_227A1
  00022763  106500            sfts    AC2, #0, AC1
  00022766  101820            exp     AC1, T2
  00022769  A49E              mov     CDPH, T0  ; XREF OUT: 0x0000009E:MMR_CDPH
  0002276B  114500            || sfts AC0, #0, AC1
  0002276E  A89E              mov     CDPH, AR0  ; XREF OUT: 0x0000009E:MMR_CDPH
  00022770  111810            || exp AC1, T1
  00022773  EC029E            amar    IFR0, XAR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00022776  2754              || sub T1, T0
  00022778  2668              sub     T2, AR0
  0002277A  5DA9              || sfts AC2, T2
  0002277C  4425              mov     hi(AC2), T1
  0002277E  5D05              || sfts AC0, T1
  00022780  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00022784  A502              mov     IFR0, T1  ; XREF OUT: 0x00000002:MMR_IFR0
  00022786  4215              sub     #1, T1
  00022788  5240              mov     T0, hi(AC0)
  0002278A  5C05              sfts    AC0, T1
  0002278C  4404              mov     hi(AC0), T0
  0002278E  2240              mov     T0, AC0
  00022790  10450D            sfts    AC0, #13, AC1
  00022793  10430E            add     AC0 << #14, AC1
  00022796  7A18000A          mov     #1800h << #16, AC0
  0002279A  2610              sub     AC1, AC0
  0002279C  100502            sfts    AC0, #2
  0002279F  BCE1              mov     hi(AC0), *AR7
loc_227A1:
  ; XREF IN: 0x00022760(Code_Near_Jump)
  000227A1  EDB4BF            mov     dbl(@dword_B4), XAR3  ; XREF OUT: 0x000000B4:dword_B4
  000227A4  8EB4BB14B534      mov     XAR3, dbl(@dword_B4)  ; XREF OUT: 0x000000B4:dword_B4
  000227AA  EDA0BF            mov     dbl(@dword_A0), XAR3  ; XREF OUT: 0x000000A0:dword_A0
  000227AD  8EA0BB14B534      mov     XAR3, dbl(@dword_A0)  ; XREF OUT: 0x000000A0:dword_A0
  000227B3  EDB0BF            mov     dbl(@dword_B0), XAR3  ; XREF OUT: 0x000000B0:dword_B0
  000227B6  8EB0BB14B530      mov     XAR3, dbl(@dword_B0)  ; XREF OUT: 0x000000B0:dword_B0
  000227BC  EDA8BF            mov     dbl(@dword_A8), XAR3  ; XREF OUT: 0x000000A8:dword_A8
  000227BF  F7BCFFFF          add     #-1, @word_BC  ; XREF OUT: 0x000000BC:word_BC
  000227C3  A9BC              mov     @word_BC, AR1  ; XREF OUT: 0x000000BC:word_BC
  000227C5  B4E3              amar    *AR7+
  000227C7  8EA8BB14B530      mov     XAR3, dbl(@dword_A8)  ; XREF OUT: 0x000000A8:dword_A8
  000227CD  6D19FEA7          bcc     loc_22678, AR1 != #0  ; XREF OUT: 0x00022678:loc_22678
  000227D1  76001298          mov     #12h, AR1
  000227D5  129470            cmp     AR1 < T3, TC1
  000227D8  046427            bcc     loc_22802, TC1  ; XREF OUT: 0x00022802:loc_22802
  000227DB  ED90BF            mov     dbl(DBIER1), XAR3  ; XREF OUT: 0x00000090:MMR_DBIER1
  000227DE  A998              mov     SSP, AR1  ; XREF OUT: 0x00000098:MMR_SSP
  000227E0  ED94AF            mov     dbl(IVPH), XAR2  ; XREF OUT: 0x00000094:MMR_IVPH
  000227E3  1490B0            aadd    AR1, AR3
  000227E6  1700F9            || mov #0Fh, BRC0
  000227E9  1418B6            asub    #18h, AR3
  000227EC  4B8E              || rptblocal loc_227FC  ; XREF OUT: 0x000227FC:loc_227FC
  000227EE  EC419E            amar    *AR2, XAR1
  000227F1  EC61CE            amar    *AR3, XAR4
  000227F4  4D17              || rpt #17h
  000227F6  808494            mov     *AR4+, *AR1+
  000227F9  141AB4            aadd    #1Ah, AR3
loc_227FC:
  ; XREF IN: 0x000227EC(Data_Informational)
  000227FC  1418A4            aadd    #18h, AR2
  000227FF  060080            b       loc_22882  ; XREF OUT: 0x00022882:loc_22882
loc_22802:
  ; XREF IN: 0x000227D8(Code_Near_Jump)
  00022802  ED94FF            mov     dbl(IVPH), XAR7  ; XREF OUT: 0x00000094:MMR_IVPH
  00022805  76001898          mov     #18h, AR1
  00022809  D79899            sub     SSP, AR1  ; XREF OUT: 0x00000098:MMR_SSP
  0002280C  C9A4              mov     AR1, @dword_A4  ; XREF OUT: 0x000000A4:dword_A4
  0002280E  A998              mov     SSP, AR1  ; XREF OUT: 0x00000098:MMR_SSP
  00022810  ECE1BE            amar    *AR7, XAR3
  00022813  1490B0            aadd    AR1, AR3
  00022816  8E94BB16B504      mov     XAR3, dbl(IVPH)  ; XREF OUT: 0x00000094:MMR_IVPH
  0002281C  76001068          mov     #10h, T2
  00022820  ECE1BE            amar    *AR7, XAR3
  00022823  1490B2            asub    AR1, AR3
  00022826  8EA0BB14B518      mov     XAR3, dbl(@dword_A0)  ; XREF OUT: 0x000000A0:dword_A0
  0002282C  ED90BF            mov     dbl(DBIER1), XAR3  ; XREF OUT: 0x00000090:MMR_DBIER1
  0002282F  EBA8B5            mov     XAR3, dbl(@dword_A8)  ; XREF OUT: 0x000000A8:dword_A8
loc_22832:
  ; XREF IN: 0x0002287F(Code_Near_Jump)
  00022832  A5AD003C          mov     *AR5(#3Ch), T1
  00022836  ED949F            mov     dbl(IVPH), XAR1  ; XREF OUT: 0x00000094:MMR_IVPH
  00022839  A4A4              mov     @dword_A4, T0  ; XREF OUT: 0x000000A4:dword_A4
  0002283B  AA9A              mov     SP, AR2  ; XREF OUT: 0x0000009A:MMR_SP
  0002283D  ECE18E            amar    *AR7, XAR0
  00022840  6C028311          call    sub_28311  ; XREF OUT: 0x00028311:sub_28311
  00022844  76002A98          mov     #2Ah, AR1
  00022848  127890            cmp     T3 >= AR1, TC1
  0002284B  046411            bcc     loc_2285F, TC1  ; XREF OUT: 0x0002285F:loc_2285F
  0002284E  A998              mov     SSP, AR1  ; XREF OUT: 0x00000098:MMR_SSP
  00022850  4219              sub     #1, AR1
  00022852  529C              mov     AR1, CSR
  00022854  EDA8BF            mov     dbl(@dword_A8), XAR3  ; XREF OUT: 0x000000A8:dword_A8
  00022857  EDA0AF            mov     dbl(@dword_A0), XAR2  ; XREF OUT: 0x000000A0:dword_A0
  0002285A  4800              rpt     CSR
  0002285C  806514            mov     *AR3+, *AR2+
loc_2285F:
  ; XREF IN: 0x0002284B(Code_Near_Jump)
  0002285F  ED94BF            mov     dbl(IVPH), XAR3  ; XREF OUT: 0x00000094:MMR_IVPH
  00022862  8E94BB14B518      mov     XAR3, dbl(IVPH)  ; XREF OUT: 0x00000094:MMR_IVPH
  00022868  EDA0BF            mov     dbl(@dword_A0), XAR3  ; XREF OUT: 0x000000A0:dword_A0
  0002286B  8EA0BB14B518      mov     XAR3, dbl(@dword_A0)  ; XREF OUT: 0x000000A0:dword_A0
  00022871  EDA8BF            mov     dbl(@dword_A8), XAR3  ; XREF OUT: 0x000000A8:dword_A8
  00022874  1418F4            aadd    #18h, AR7
  00022877  4316              || sub #1, T2
  00022879  8EA8BB14B51A      mov     XAR3, dbl(@dword_A8)  ; XREF OUT: 0x000000A8:dword_A8
  0002287F  0416B0            bcc     loc_22832, T2 != #0  ; XREF OUT: 0x00022832:loc_22832
loc_22882:
  ; XREF IN: 0x000227FF(Code_Near_Jump)
  00022882  A99A              mov     SP, AR1  ; XREF OUT: 0x0000009A:MMR_SP
  00022884  C9AD003C          mov     AR1, *AR5(#3Ch)
  00022888  A9B3              mov     *(AR5+T1), AR1
  0002288A  043953            bcc     loc_228E0, AR1 <= #0  ; XREF OUT: 0x000228E0:loc_228E0
  0002288D  AAAD000F          mov     *AR5(#0Fh), AR2
  00022891  3C2B              mov     #2, AR3
  00022893  D8ADAA0010        sub     AR2, *AR5(#10h), AR2
  00022898  12A4B0            cmp     AR2 < AR3, TC1
  0002289B  046442            bcc     loc_228E0, TC1  ; XREF OUT: 0x000228E0:loc_228E0
  0002289E  3C25              mov     #2, T1
  000228A0  A0AD000A          mov     *AR5(#0Ah), AC0
  000228A4  26A5              sub     AR2, T1
  000228A6  ABAD000B          mov     *AR5(#0Bh), AR3
  000228AA  5C05              sfts    AC0, T1
  000228AC  220A              mov     AC0, AR2
  000228AE  12B4A0            cmp     AR3 < AR2, TC1
  000228B1  04642C            bcc     loc_228E0, TC1  ; XREF OUT: 0x000228E0:loc_228E0
  000228B4  AABB              mov     -AR5, AR2
  000228B6  ABBD              mov     *(AR5+T0B), AR3
  000228B8  454A              || sfts AR2, #-1
  000228BA  12A4B0            cmp     AR2 < AR3, TC1
  000228BD  046420            bcc     loc_228E0, TC1  ; XREF OUT: 0x000228E0:loc_228E0
  000228C0  7C500099          sub     #5000h, AR1
  000228C4  ECA1BE            amar    *AR5, XAR3
  000228C7  C9A1              mov     AR1, *AR5
  000228C9  170079            || mov #7, BRC0
  000228CC  1414B4            aadd    #14h, AR3
  000228CF  4B8D              || rptblocal loc_228DE  ; XREF OUT: 0x000228DE:loc_228DE
  000228D1  A96D0008          mov     *AR3(#8), AR1
  000228D5  AA61              mov     *AR3, AR2
  000228D7  1298A0            cmp     AR1 >= AR2, TC1
  000228DA  C961              mov     AR1, *AR3
  000228DC  9EF4              xccpart !TC1
loc_228DE:
  ; XREF IN: 0x000228CF(Data_Informational)
  000228DE  B463              amar    *AR3+
loc_228E0:
  ; XREF IN: 0x0002288A(Code_Near_Jump), 0x0002289B(Code_Near_Jump), 0x000228B1(Code_Near_Jump), 0x000228BD(Code_Near_Jump)
  000228E0  A9A1              mov     *AR5, AR1
  000228E2  045952            bcc     loc_22937, AR1 >= #0  ; XREF OUT: 0x00022937:loc_22937
  000228E5  AAAD0010          mov     *AR5(#10h), AR2
  000228E9  3C2B              mov     #2, AR3
  000228EB  D8ADAA000F        sub     AR2, *AR5(#0Fh), AR2
  000228F0  12A4B0            cmp     AR2 < AR3, TC1
  000228F3  046441            bcc     loc_22937, TC1  ; XREF OUT: 0x00022937:loc_22937
  000228F6  3C25              mov     #2, T1
  000228F8  A0AD000B          mov     *AR5(#0Bh), AC0
  000228FC  26A5              sub     AR2, T1
  000228FE  ABAD000A          mov     *AR5(#0Ah), AR3
  00022902  5C05              sfts    AC0, T1
  00022904  220A              mov     AC0, AR2
  00022906  12B4A0            cmp     AR3 < AR2, TC1
  00022909  04642B            bcc     loc_22937, TC1  ; XREF OUT: 0x00022937:loc_22937
  0002290C  AABD              mov     *(AR5+T0B), AR2
  0002290E  ABBB              mov     -AR5, AR3
  00022910  454A              || sfts AR2, #-1
  00022912  12A4B0            cmp     AR2 < AR3, TC1
  00022915  04641F            bcc     loc_22937, TC1  ; XREF OUT: 0x00022937:loc_22937
  00022918  7B500099          add     #5000h, AR1
  0002291C  C9B3              mov     AR1, *(AR5+T1)
  0002291E  170079            || mov #7, BRC0
  00022921  1414D4            aadd    #14h, AR5
  00022924  4B8F              || rptblocal loc_22935  ; XREF OUT: 0x00022935:loc_22935
  00022926  A9A1              mov     *AR5, AR1
  00022928  AAAD0008          mov     *AR5(#8), AR2
  0002292C  1298A0            cmp     AR1 >= AR2, TC1
  0002292F  96F4              xccpart !TC1
  00022931  C9AD0008          mov     AR1, *AR5(#8)
loc_22935:
  ; XREF IN: 0x00022924(Data_Informational)
  00022935  B4A3              amar    *AR5+
loc_22937:
  ; XREF IN: 0x000228E2(Code_Near_Jump), 0x000228F3(Code_Near_Jump), 0x00022909(Code_Near_Jump), 0x00022915(Code_Near_Jump)
  00022937  4E62              aadd    #62h, SP
  00022939  50E4              popboth XAR6
  0002293B  50F4              popboth XAR7
  0002293D  50D4              popboth XAR5
  0002293F  3A76              pop     T3, T2
  00022941  4804              ret
