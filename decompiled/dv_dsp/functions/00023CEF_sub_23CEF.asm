; ============================================================================
; Function: sub_23CEF
; Address:  0x00023CEF - 0x00023EEB (size=508 bytes, chunks=1)
; Callers (1):
;   <- 0x00023F5D (sub_23EEB) [Code_Near_Call]
; Callees (7):
;   -> 0x0002A24D (sub_2A24D) [Code_Near_Call]
;   -> 0x00021FE4 (sub_21FE4) [Code_Near_Call]
;   -> 0x000258FD (sub_258FD) [Code_Near_Call]
;   -> 0x0002577F (sub_2577F) [Code_Near_Call]
;   -> 0x0002B624 (sub_2B624) [Code_Near_Call]
;   -> 0x00024585 (sub_24585) [Code_Near_Call]
;   -> 0x00024AA4 (sub_24AA4) [Code_Near_Call]
; ============================================================================

sub_23CEF:
  ; XREF IN: 0x00023F5D(Code_Near_Call)
  00023CEF  3876              psh     T3, T2
  00023CF1  50D5              pshboth XAR5
  00023CF3  50E5              pshboth XAR6
  00023CF5  7600FF58          mov     #0FFh, T1
  00023CF9  51F5              || pshboth XAR7
  00023CFB  4EF8              aadd    #-8, SP
  00023CFD  EC21DE            amar    *AR1, XAR5
  00023D00  EB04C5            mov     XAR4, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023D03  EB08B5            mov     XAR3, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023D06  EB0CA5            mov     XAR2, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00023D09  ED1C9F            mov     dbl(T3), XAR1  ; XREF OUT: 0x0000001C:word_1C
  00023D0C  ED20EF            mov     dbl(AR0), XAR6  ; XREF OUT: 0x00000020:MMR_AR0
  00023D0F  EC01FE            amar    *AR0, XAR7
  00023D12  3F74              || mov #-7, T0
  00023D14  E60008            mov     #8, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00023D17  EC31AE00C85A      amar    *(#word_190B4), XAR2  ; XREF OUT: 0x000190B4:word_190B4
  00023D1D  E60200            mov     #0, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00023D20  ECE1CE            amar    *AR7, XAR4
  00023D23  3D0B              || mov #0, AR3
  00023D25  6C02A24D          call    sub_2A24D  ; XREF OUT: 0x0002A24D:sub_2A24D
  00023D29  ECA19E            amar    *AR5, XAR1
  00023D2C  ECA18E            amar    *AR5, XAR0
  00023D2F  2346              || mov T0, T2
  00023D31  ED0CAF            mov     dbl(ST0), XAR2  ; XREF OUT: 0x0000000C:dword_C
  00023D34  A4AD03AD          mov     *AR5(#3ADh), T0
  00023D38  B42F0311          amar    *+AR1(#311h)
  00023D3C  ECE1BE            amar    *AR7, XAR3
  00023D3F  B40F030A          amar    *+AR0(#30Ah)
  00023D43  6C021FE4          call    sub_21FE4  ; XREF OUT: 0x00021FE4:sub_21FE4
  00023D47  A9AD03AE          mov     *AR5(#3AEh), AR1
  00023D4B  C9AD03AF          mov     AR1, *AR5(#3AFh)
  00023D4F  A9AD03AD          mov     *AR5(#3ADh), AR1
  00023D53  C9AD03AE          mov     AR1, *AR5(#3AEh)
  00023D57  ED04AF            mov     dbl(ST0_55), XAR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023D5A  ED089F            mov     dbl(ST3_55), XAR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023D5D  ECA18E            amar    *AR5, XAR0
  00023D60  2347              || mov T0, T3
  00023D62  B40F031B          amar    *+AR0(#31Bh)
  00023D66  6C0258FD          call    sub_258FD  ; XREF OUT: 0x000258FD:sub_258FD
  00023D6A  76200098          mov     #2000h, AR1
  00023D6E  129870            cmp     AR1 >= T3, TC1
  00023D71  C4AD03AD          mov     T0, *AR5(#3ADh)
  00023D75  046410            bcc     loc_23D88, TC1  ; XREF OUT: 0x00023D88:loc_23D88
  00023D78  ECA18E            amar    *AR5, XAR0
  00023D7B  ECE19E            amar    *AR7, XAR1
  00023D7E  2374              || mov T3, T0
  00023D80  B40F031B          amar    *+AR0(#31Bh)
  00023D84  6C02577F          call    sub_2577F  ; XREF OUT: 0x0002577F:sub_2577F
loc_23D88:
  ; XREF IN: 0x00023D75(Code_Near_Jump)
  00023D88  A0AD03AD          mov     *AR5(#3ADh), AC0
  00023D8C  3C84              mov     #8, T0
  00023D8E  6C02B624          call    sub_2B624  ; XREF OUT: 0x0002B624:sub_2B624
  00023D92  A0AD03AF          mov     *AR5(#3AFh), AC0
  00023D96  3C84              mov     #8, T0
  00023D98  2347              || mov T0, T3
  00023D9A  6C02B624          call    sub_2B624  ; XREF OUT: 0x0002B624:sub_2B624
  00023D9E  A0CD0022          mov     *AR6(#22h), AC0
  00023DA2  762000A8          mov     #2000h, AR2
  00023DA6  A9AD0316          mov     *AR5(#316h), AR1
  00023DAA  2474              add     T3, T0
  00023DAC  11053E            || sfts AC0, #-2
  00023DAF  12A890            cmp     AR2 >= AR1, TC1
  00023DB2  190700            || and #7, AC0, AC0
  00023DB5  3C04              mov     #0, T0
  00023DB7  9E80              xccpart AC0 == #0
  00023DB9  6564              bcc     loc_23DC5, TC1  ; XREF OUT: 0x00023DC5:loc_23DC5
  00023DBB  A9AD0318          mov     *AR5(#318h), AR1
  00023DBF  12A490            cmp     AR2 < AR1, TC1
  00023DC2  046478            bcc     loc_23E3D, TC1  ; XREF OUT: 0x00023E3D:loc_23E3D
loc_23DC5:
  ; XREF IN: 0x00023DB9(Code_Near_Jump)
  00023DC5  3C49              mov     #4, AR1
  00023DC7  124490            cmp     T0 < AR1, TC1
  00023DCA  046470            bcc     loc_23E3D, TC1  ; XREF OUT: 0x00023E3D:loc_23E3D
  00023DCD  B0CD0024          mov     *AR6(#24h) << #16, AC0
  00023DD1  7A0B001A          mov     #0B00h << #16, AC1
  00023DD5  A8CD0029          mov     *AR6(#29h), AR0
  00023DD9  A9CD0039          mov     *AR6(#39h), AR1
  00023DDD  79550A00          mpyk    #550Ah, AC0
  00023DE1  2610              sub     AC1, AC0
  00023DE3  4404              mov     hi(AC0), T0
  00023DE5  3D75              || mov #7, T1
  00023DE7  6C024585          call    sub_24585  ; XREF OUT: 0x00024585:sub_24585
  00023DEB  6D0400EA          bcc     loc_23ED9, T0 == #0  ; XREF OUT: 0x00023ED9:loc_23ED9
  00023DEF  A4CD002B          mov     *AR6(#2Bh), T0
  00023DF3  A5CD003B          mov     *AR6(#3Bh), T1
  00023DF7  A8CD0029          mov     *AR6(#29h), AR0
  00023DFB  A9CD0039          mov     *AR6(#39h), AR1
  00023DFF  6C024585          call    sub_24585  ; XREF OUT: 0x00024585:sub_24585
  00023E03  6D0400D2          bcc     loc_23ED9, T0 == #0  ; XREF OUT: 0x00023ED9:loc_23ED9
  00023E07  ECA1BE            amar    *AR5, XAR3
  00023E0A  76199AA8          mov     #199Ah, AR2
  00023E0E  B46F031C          amar    *+AR3(#31Ch)
  00023E12  A961              mov     *AR3, AR1
  00023E14  1298A0            cmp     AR1 >= AR2, TC1
  00023E17  6D6400BE          bcc     loc_23ED9, TC1  ; XREF OUT: 0x00023ED9:loc_23ED9
  00023E1B  A5AD031B          mov     *AR5(#31Bh), T1
  00023E1F  4663              bset    FRCT
  00023E21  D36105            mpym    *AR3, T1, AC0
  00023E24  4409              mov     hi(AC0), AR1
  00023E26  2290              mov     AR1, AC0
  00023E28  10450D            sfts    AC0, #13, AC1
  00023E2B  10430F            add     AC0 << #15, AC1
  00023E2E  101500            sfts    AC1, #0, AC0
  00023E31  4793              || bset SATD
  00023E33  100503            sfts    AC0, #3
  00023E36  BCAD031B          mov     hi(AC0), *AR5(#31Bh)
  00023E3A  06009C            b       loc_23ED9  ; XREF OUT: 0x00023ED9:loc_23ED9
loc_23E3D:
  ; XREF IN: 0x00023DC2(Code_Near_Jump), 0x00023DCA(Code_Near_Jump)
  00023E3D  ECC1BE            amar    *AR6, XAR3
  00023E40  ECC1AE            amar    *AR6, XAR2
  00023E43  ECC19E            amar    *AR6, XAR1
  00023E46  ECA18E            amar    *AR5, XAR0
  00023E49  1439B4            aadd    #39h, AR3
  00023E4C  1429A4            aadd    #29h, AR2
  00023E4F  B42F0091          amar    *+AR1(#91h)
  00023E53  B40F031B          amar    *+AR0(#31Bh)
  00023E57  6C024AA4          call    sub_24AA4  ; XREF OUT: 0x00024AA4:sub_24AA4
  00023E5B  B0CD0024          mov     *AR6(#24h) << #16, AC0
  00023E5F  7A0D001A          mov     #0D00h << #16, AC1
  00023E63  79550A00          mpyk    #550Ah, AC0
  00023E67  A8CD0029          mov     *AR6(#29h), AR0
  00023E6B  2610              sub     AC1, AC0
  00023E6D  A9CD0039          mov     *AR6(#39h), AR1
  00023E71  4404              mov     hi(AC0), T0
  00023E73  3D75              || mov #7, T1
  00023E75  6C024585          call    sub_24585  ; XREF OUT: 0x00024585:sub_24585
  00023E79  04045D            bcc     loc_23ED9, T0 == #0  ; XREF OUT: 0x00023ED9:loc_23ED9
  00023E7C  761C00A8          mov     #1C00h, AR2
  00023E80  A9CD007D          mov     *AR6(#7Dh), AR1
  00023E84  1298A0            cmp     AR1 >= AR2, TC1
  00023E87  04644F            bcc     loc_23ED9, TC1  ; XREF OUT: 0x00023ED9:loc_23ED9
  00023E8A  A4CD002B          mov     *AR6(#2Bh), T0
  00023E8E  A5CD003B          mov     *AR6(#3Bh), T1
  00023E92  A8CD0029          mov     *AR6(#29h), AR0
  00023E96  A9CD0039          mov     *AR6(#39h), AR1
  00023E9A  6C024585          call    sub_24585  ; XREF OUT: 0x00024585:sub_24585
  00023E9E  040438            bcc     loc_23ED9, T0 == #0  ; XREF OUT: 0x00023ED9:loc_23ED9
  00023EA1  F2AD007F03AD      band    *AR5(#3ADh), #7Fh, TC1
  00023EA7  04642F            bcc     loc_23ED9, TC1  ; XREF OUT: 0x00023ED9:loc_23ED9
  00023EAA  F2AD007F03AF      band    *AR5(#3AFh), #7Fh, TC1
  00023EB0  046426            bcc     loc_23ED9, TC1  ; XREF OUT: 0x00023ED9:loc_23ED9
  00023EB3  A9CD009D          mov     *AR6(#9Dh), AR1
  00023EB7  761600A8          mov     #1600h, AR2
  00023EBB  D8CD990024        sub     AR1, *AR6(#24h), AR1
  00023EC0  12A890            cmp     AR2 >= AR1, TC1
  00023EC3  046413            bcc     loc_23ED9, TC1  ; XREF OUT: 0x00023ED9:loc_23ED9
  00023EC6  761C29A8          mov     #1C29h, AR2
  00023ECA  A9AD031B          mov     *AR5(#31Bh), AR1
  00023ECE  1298A0            cmp     AR1 >= AR2, TC1
  00023ED1  96F4              xccpart !TC1
  00023ED3  FBAD1C29031B      mov     #1C29h, *AR5(#31Bh)
loc_23ED9:
  ; XREF IN: 0x00023DEB(Code_Near_Jump), 0x00023E03(Code_Near_Jump), 0x00023E17(Code_Near_Jump), 0x00023E3A(Code_Near_Jump), 0x00023E79(Code_Near_Jump), 0x00023E87(Code_Near_Jump), 0x00023E9E(Code_Near_Jump), 0x00023EA7(Code_Near_Jump), ... (+2)
  00023ED9  4E08              aadd    #8, SP
  00023EDB  50F4              popboth XAR7
  00023EDD  50E4              popboth XAR6
  00023EDF  50D4              popboth XAR5
  00023EE1  2364              || mov T2, T0
  00023EE3  3A76              pop     T3, T2
  00023EE5  4662              bclr    FRCT
  00023EE7  4692              bclr    SATD
  00023EE9  4804              ret
