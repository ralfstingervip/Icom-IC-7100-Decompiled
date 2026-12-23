; ============================================================================
; Function: sub_22BEB
; Address:  0x00022BEB - 0x00022EE6 (size=763 bytes, chunks=1)
; Callers (1):
;   <- 0x00029F25 (sub_29EAB) [Code_Near_Call]
; Callees (13):
;   -> 0x0002B62F (sub_2B62F) [Code_Near_Call]
;   -> 0x0002B5E8 (sub_2B5E8) [Code_Near_Call]
;   -> 0x0002B303 (sub_2B303) [Code_Near_Call]
;   -> 0x0002AFD2 (sub_2AFD2) [Code_Near_Call]
;   -> 0x000294C5 (sub_294C5) [Code_Near_Call]
;   -> 0x0002B463 (sub_2B463) [Code_Near_Call]
;   -> 0x000287E7 (sub_287E7) [Code_Near_Call]
;   -> 0x0002B371 (sub_2B371) [Code_Near_Call]
;   -> 0x00029D0C (sub_29D0C) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
;   -> 0x0002B593 (sub_2B593) [Code_Near_Call]
;   -> 0x0002AC80 (sub_2AC80) [Code_Near_Call]
;   -> 0x0002ABFB (sub_2ABFB) [Code_Near_Call]
; ============================================================================

sub_22BEB:
  ; XREF IN: 0x00029F25(Code_Near_Call)
  00022BEB  3876              psh     T3, T2
  00022BED  50D5              pshboth XAR5
  00022BEF  50E5              pshboth XAR6
  00022BF1  EC21CE            amar    *AR1, XAR4
  00022BF4  EC619E            amar    *AR3, XAR1
  00022BF7  EC01EE            amar    *AR0, XAR6
  00022BFA  51F5              || pshboth XAR7
  00022BFC  4EF6              aadd    #-0Ah, SP
  00022BFE  EC81DE            amar    *AR4, XAR5
  00022C01  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00022C04  C408              mov     T0, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00022C06  EC41FE            amar    *AR2, XAR7
  00022C09  6C02B62F          call    sub_2B62F  ; XREF OUT: 0x0002B62F:sub_2B62F
  00022C0D  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00022C10  3D74              || mov #7, T0
  00022C12  6C02B5E8          call    sub_2B5E8  ; XREF OUT: 0x0002B5E8:sub_2B5E8
  00022C16  2246              mov     T0, T2
  00022C18  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00022C1B  3D44              || mov #4, T0
  00022C1D  6C02B5E8          call    sub_2B5E8  ; XREF OUT: 0x0002B5E8:sub_2B5E8
  00022C21  ECC1AE            amar    *AR6, XAR2
  00022C24  ECC19E            amar    *AR6, XAR1
  00022C27  76767458          mov     #7674h, T1
  00022C2B  ECC18E            amar    *AR6, XAR0
  00022C2E  2347              || mov T0, T3
  00022C30  1402A4            aadd    #2, AR2
  00022C33  3D74              || mov #7, T0
  00022C35  140694            aadd    #6, AR1
  00022C38  236B              || mov T2, AR3
  00022C3A  6C02B303          call    sub_2B303  ; XREF OUT: 0x0002B303:sub_2B303
  00022C3E  C40A              mov     T0, @MMR_ST3_55+2  ; XREF OUT: 0x0000000A
  00022C40  3D09              || mov #0, AR1
  00022C42  C90C              mov     AR1, ST0  ; XREF OUT: 0x0000000C:dword_C
  00022C44  6D170082          bcc     loc_22CCA, T3 != #0  ; XREF OUT: 0x00022CCA:loc_22CCA
  00022C48  76004098          mov     #40h, AR1
  00022C4C  126490            cmp     T2 < AR1, TC1
  00022C4F  046427            bcc     loc_22C79, TC1  ; XREF OUT: 0x00022C79:loc_22C79
  00022C52  A93100C26F        mov     *(#word_184DE), AR1  ; XREF OUT: 0x000184DE:word_184DE
  00022C57  7B004099          add     #40h, AR1
  00022C5B  129860            cmp     AR1 >= T2, TC1
  00022C5E  046444            bcc     loc_22CA5, TC1  ; XREF OUT: 0x00022CA5:loc_22CA5
  00022C61  76007C98          mov     #7Ch, AR1
  00022C65  126890            cmp     T2 >= AR1, TC1
  00022C68  04643A            bcc     loc_22CA5, TC1  ; XREF OUT: 0x00022CA5:loc_22CA5
  00022C6B  3C5A              mov     #5, AR2
  00022C6D  A9ED0044          mov     *AR7(#44h), AR1
  00022C71  1298A0            cmp     AR1 >= AR2, TC1
  00022C74  04642E            bcc     loc_22CA5, TC1  ; XREF OUT: 0x00022CA5:loc_22CA5
  00022C77  4A17              b       loc_22C90  ; XREF OUT: 0x00022C90:loc_22C90
loc_22C79:
  ; XREF IN: 0x00022C4F(Code_Near_Jump)
  00022C79  A93100C26B        mov     *(#word_184D6), AR1  ; XREF OUT: 0x000184D6:word_184D6
  00022C7E  126090            cmp     T2 == AR1, TC1
  00022C81  046410            bcc     loc_22C94, TC1  ; XREF OUT: 0x00022C94:loc_22C94
  00022C84  3C5A              mov     #5, AR2
  00022C86  A9ED0044          mov     *AR7(#44h), AR1
  00022C8A  1298A0            cmp     AR1 >= AR2, TC1
  00022C8D  046415            bcc     loc_22CA5, TC1  ; XREF OUT: 0x00022CA5:loc_22CA5
loc_22C90:
  ; XREF IN: 0x00022C77(Code_Near_Jump)
  00022C90  4A0D              b       loc_22CA1  ; XREF OUT: 0x00022CA1:loc_22CA1
  00022C92  4119              || add #1, AR1
loc_22C94:
  ; XREF IN: 0x00022C81(Code_Near_Jump)
  00022C94  3E5A              mov     #-5, AR2
  00022C96  A9ED0044          mov     *AR7(#44h), AR1
  00022C9A  12A890            cmp     AR2 >= AR1, TC1
  00022C9D  66E4              bcc     loc_22CAC, TC1  ; XREF OUT: 0x00022CAC:loc_22CAC
  00022C9F  4219              sub     #1, AR1
loc_22CA1:
  ; XREF IN: 0x00022C90(Code_Near_Jump)
  00022CA1  C9ED0044          mov     AR1, *AR7(#44h)
loc_22CA5:
  ; XREF IN: 0x00022C5E(Code_Near_Jump), 0x00022C68(Code_Near_Jump), 0x00022C74(Code_Near_Jump), 0x00022C8D(Code_Near_Jump)
  00022CA5  A9ED0044          mov     *AR7(#44h), AR1
  00022CA9  044917            bcc     loc_22CC3, AR1 > #0  ; XREF OUT: 0x00022CC3:loc_22CC3
loc_22CAC:
  ; XREF IN: 0x00022C9D(Code_Near_Jump)
  00022CAC  A93100C26B        mov     *(#word_184D6), AR1  ; XREF OUT: 0x000184D6:word_184D6
  00022CB1  126090            cmp     T2 == AR1, TC1
  00022CB4  66E4              bcc     loc_22CC3, TC1  ; XREF OUT: 0x00022CC3:loc_22CC3
  00022CB6  A93100C26F        mov     *(#word_184DE), AR1  ; XREF OUT: 0x000184DE:word_184DE
  00022CBB  183F76            and     #3Fh, T2, T3
  00022CBE  129870            cmp     AR1 >= T3, TC1
  00022CC1  66E4              bcc     loc_22CD0, TC1  ; XREF OUT: 0x00022CD0:loc_22CD0
loc_22CC3:
  ; XREF IN: 0x00022CA9(Code_Near_Jump), 0x00022CB4(Code_Near_Jump)
  00022CC3  A73100C26F        mov     *(#word_184DE), T3  ; XREF OUT: 0x000184DE:word_184DE
  00022CC8  4A06              b       loc_22CD0  ; XREF OUT: 0x00022CD0:loc_22CD0
loc_22CCA:
  ; XREF IN: 0x00022C44(Code_Near_Jump)
  00022CCA  D6317700C26F      add     *(#word_184DE), T3  ; XREF OUT: 0x000184DE:word_184DE
loc_22CD0:
  ; XREF IN: 0x00022CC1(Code_Near_Jump), 0x00022CC8(Code_Near_Jump)
  00022CD0  ECC19E            amar    *AR6, XAR1
  00022CD3  ECA18E            amar    *AR5, XAR0
  00022CD6  EDFD08            mov     dbl(*(AR7+T0B)), AC0
  00022CD9  A4C1              mov     *AR6, T0
  00022CDB  3D45              || mov #4, T1
  00022CDD  140494            aadd    #4, AR1
  00022CE0  3D7A              || mov #7, AR2
  00022CE2  140484            aadd    #4, AR0
  00022CE5  237B              || mov T3, AR3
  00022CE7  6C02AFD2          call    sub_2AFD2  ; XREF OUT: 0x0002AFD2:sub_2AFD2
  00022CEB  A9C1              mov     *AR6, AR1
  00022CED  3D1A              || mov #1, AR2
  00022CEF  1290A0            cmp     AR1 == AR2, TC1
  00022CF2  6464              bcc     loc_22CFC, TC1  ; XREF OUT: 0x00022CFC:loc_22CFC
  00022CF4  3C2A              mov     #2, AR2
  00022CF6  129CA0            cmp     AR1 != AR2, TC1
  00022CF9  046465            bcc     loc_22D61, TC1  ; XREF OUT: 0x00022D61:loc_22D61
loc_22CFC:
  ; XREF IN: 0x00022CF2(Code_Near_Jump)
  00022CFC  7600FFA8          mov     #0FFh, AR2
  00022D00  CAD3              mov     AR2, *(AR6+T1)
  00022D02  C9A1              mov     AR1, *AR5
  00022D04  CAB3              mov     AR2, *(AR5+T1)
  00022D06  F0C10002          cmp     *AR6 == #2, TC1
  00022D0A  046420            bcc     loc_22D2D, TC1  ; XREF OUT: 0x00022D2D:loc_22D2D
  00022D0D  ECA19E            amar    *AR5, XAR1
  00022D10  ECA18E            amar    *AR5, XAR0
  00022D13  EDFD18            mov     dbl(*(AR7+T0B)), AC1
  00022D16  A40A              mov     @MMR_ST3_55+2, T0  ; XREF OUT: 0x0000000A
  00022D18  767674A8          mov     #7674h, AR2
  00022D1C  8ED99D            mov     dbl(+AR6), AC0
  00022D1F  1C0802            || aadd #2, AR1
  00022D22  8AF5              mov     *(AR7-T1), T1
  00022D24  851C06            || aadd #6, AR0
  00022D27  6C0294C5          call    sub_294C5  ; XREF OUT: 0x000294C5:sub_294C5
  00022D2B  4A08              b       loc_22D35  ; XREF OUT: 0x00022D35:loc_22D35
loc_22D2D:
  ; XREF IN: 0x00022D0A(Code_Near_Jump)
  00022D2D  A9DD              mov     *(AR6+T0B), AR1
  00022D2F  C9BD              mov     AR1, *(AR5+T0B)
  00022D31  A9D5              mov     *(AR6-T1), AR1
  00022D33  C9B5              mov     AR1, *(AR5-T1)
loc_22D35:
  ; XREF IN: 0x00022D2B(Code_Near_Jump)
  00022D35  ECA18E            amar    *AR5, XAR0
  00022D38  A4ED0043          mov     *AR7(#43h), T0
  00022D3C  EDFD18            mov     dbl(*(AR7+T0B)), AC1
  00022D3F  A508              mov     ST3_55, T1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00022D41  8EB98D            mov     dbl(+AR5), AC0
  00022D44  1C0807            || aadd #7, AR0
  00022D47  6C02B463          call    sub_2B463  ; XREF OUT: 0x0002B463:sub_2B463
  00022D4B  ECC18E            amar    *AR6, XAR0
  00022D4E  A4BF              mov     *(AR5-T0B), T0
  00022D50  A508              mov     ST3_55, T1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00022D52  EDB918            mov     dbl(+AR5), AC1
  00022D55  8ED98D            mov     dbl(+AR6), AC0
  00022D58  1C0807            || aadd #7, AR0
  00022D5B  6C02B463          call    sub_2B463  ; XREF OUT: 0x0002B463:sub_2B463
  00022D5F  A9C1              mov     *AR6, AR1
loc_22D61:
  ; XREF IN: 0x00022CF9(Code_Near_Jump)
  00022D61  3C1A              mov     #1, AR2
  00022D63  1290A0            cmp     AR1 == AR2, TC1
  00022D66  04642E            bcc     loc_22D97, TC1  ; XREF OUT: 0x00022D97:loc_22D97
  00022D69  3C2A              mov     #2, AR2
  00022D6B  1290A0            cmp     AR1 == AR2, TC1
  00022D6E  046426            bcc     loc_22D97, TC1  ; XREF OUT: 0x00022D97:loc_22D97
  00022D71  3C3A              mov     #3, AR2
  00022D73  1290A0            cmp     AR1 == AR2, TC1
  00022D76  3C19              mov     #1, AR1
  00022D78  9EF4              xccpart !TC1
  00022D7A  C90C              mov     AR1, ST0  ; XREF OUT: 0x0000000C:dword_C
  00022D7C  9EF4              xccpart !TC1
  00022D7E  6D740156          bcc     loc_22ED8, !TC1  ; XREF OUT: 0x00022ED8:loc_22ED8
  00022D82  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00022D85  ECE1BE            amar    *AR7, XAR3
  00022D88  ECA19E            amar    *AR5, XAR1
  00022D8B  ECC18E            amar    *AR6, XAR0
  00022D8E  6C0287E7          call    sub_287E7  ; XREF OUT: 0x000287E7:sub_287E7
  00022D92  C40C              mov     T0, ST0  ; XREF OUT: 0x0000000C:dword_C
  00022D94  060141            b       loc_22ED8  ; XREF OUT: 0x00022ED8:loc_22ED8
loc_22D97:
  ; XREF IN: 0x00022D66(Code_Near_Jump), 0x00022D6E(Code_Near_Jump)
  00022D97  A5D5              mov     *(AR6-T1), T1
  00022D99  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00022D9C  A43100CB9F        mov     *(#word_1973E), T0  ; XREF OUT: 0x0001973E:word_1973E
  00022DA1  6C02B371          call    sub_2B371  ; XREF OUT: 0x0002B371:sub_2B371
  00022DA5  F0C10001          cmp     *AR6 == #1, TC1
  00022DA9  C406              mov     T0, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00022DAB  047427            bcc     loc_22DD5, !TC1  ; XREF OUT: 0x00022DD5:loc_22DD5
  00022DAE  A006              mov     ST1_55, AC0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00022DB0  767800A8          mov     #7800h, AR2
  00022DB4  D6ED000009        add     *AR7(#9), AC0
  00022DB9  10050F            sfts    AC0, #15
  00022DBC  BC04              mov     hi(AC0), ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022DBE  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022DC0  1298A0            cmp     AR1 >= AR2, TC1
  00022DC3  6564              bcc     loc_22DCF, TC1  ; XREF OUT: 0x00022DCF:loc_22DCF
  00022DC5  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022DC7  768800A8          mov     #-7800h, AR2
  00022DCB  4A08              b       loc_22DD7  ; XREF OUT: 0x00022DD7:loc_22DD7
  00022DCD  2FA9              || max AR2, AR1
loc_22DCF:
  ; XREF IN: 0x00022DC3(Code_Near_Jump)
  00022DCF  7677FF98          mov     #77FFh, AR1
  00022DD3  4A02              b       loc_22DD7  ; XREF OUT: 0x00022DD7:loc_22DD7
loc_22DD5:
  ; XREF IN: 0x00022DAB(Code_Near_Jump)
  00022DD5  A906              mov     ST1_55, AR1  ; XREF OUT: 0x00000006:MMR_ST1_55
loc_22DD7:
  ; XREF IN: 0x00022DCB(Code_Near_Jump), 0x00022DD3(Code_Near_Jump)
  00022DD7  C904              mov     AR1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022DD9  A906              mov     ST1_55, AR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00022DDB  C9ED0009          mov     AR1, *AR7(#9)
  00022DDF  EC04AE            amar    ST0_55, XAR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022DE2  EC00BE            amar    IER0, XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00022DE5  ECE18E            amar    *AR7, XAR0
  00022DE8  ECC19E            amar    *AR6, XAR1
  00022DEB  6C029D0C          call    sub_29D0C  ; XREF OUT: 0x00029D0C:sub_29D0C
  00022DEF  A9E1              mov     *AR7, AR1
  00022DF1  3D2A              || mov #2, AR2
  00022DF3  1290A0            cmp     AR1 == AR2, TC1
  00022DF6  6D6400A0          bcc     loc_22E9A, TC1  ; XREF OUT: 0x00022E9A:loc_22E9A
  00022DFA  F0C10002          cmp     *AR6 == #2, TC1
  00022DFE  04747B            bcc     loc_22E7C, !TC1  ; XREF OUT: 0x00022E7C:loc_22E7C
  00022E01  3C2B              mov     #2, AR3
  00022E03  AAED0046          mov     *AR7(#46h), AR2
  00022E07  12A8B0            cmp     AR2 >= AR3, TC1
  00022E0A  046436            bcc     loc_22E43, TC1  ; XREF OUT: 0x00022E43:loc_22E43
  00022E0D  3C3A              mov     #3, AR2
  00022E0F  1290A0            cmp     AR1 == AR2, TC1
  00022E12  04642E            bcc     loc_22E43, TC1  ; XREF OUT: 0x00022E43:loc_22E43
  00022E15  C9A1              mov     AR1, *AR5
  00022E17  A9F3              mov     *(AR7+T1), AR1
  00022E19  C9B5              mov     AR1, *(AR5-T1)
  00022E1B  EDFD08            mov     dbl(*(AR7+T0B)), AC0
  00022E1E  EBB908            mov     AC0, dbl(+AR5)
  00022E21  A9ED0008          mov     *AR7(#8), AR1
  00022E25  C9BD              mov     AR1, *(AR5+T0B)
  00022E27  A9ED0043          mov     *AR7(#43h), AR1
  00022E2B  C9BF              mov     AR1, *(AR5-T0B)
  00022E2D  ECA18E            amar    *AR5, XAR0
  00022E30  76003848          mov     #38h, T0
  00022E34  140884            aadd    #8, AR0
  00022E37  ECE19E            amar    *AR7, XAR1
  00022E3A  140A94            aadd    #0Ah, AR1
  00022E3D  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00022E41  4A0A              b       loc_22E4D  ; XREF OUT: 0x00022E4D:loc_22E4D
loc_22E43:
  ; XREF IN: 0x00022E0A(Code_Near_Jump), 0x00022E12(Code_Near_Jump)
  00022E43  ECC19E            amar    *AR6, XAR1
  00022E46  ECA18E            amar    *AR5, XAR0
  00022E49  6C02B593          call    sub_2B593  ; XREF OUT: 0x0002B593:sub_2B593
loc_22E4D:
  ; XREF IN: 0x00022E41(Code_Near_Jump)
  00022E4D  A9BF              mov     *(AR5-T0B), AR1
  00022E4F  044916            bcc     loc_22E68, AR1 > #0  ; XREF OUT: 0x00022E68:loc_22E68
  00022E52  7A55550A          mov     #5555h << #16, AC0
  00022E56  EDB918            mov     dbl(+AR5), AC1
  00022E59  7E555500          or      #5555h, AC0, AC0
  00022E5D  E6BF00            mov     #0, *(AR5-T0B)
  00022E60  2910              || and AC1, AC0
  00022E62  EBB908            mov     AC0, dbl(+AR5)
  00022E65  060060            b       loc_22EC8  ; XREF OUT: 0x00022EC8:loc_22EC8
loc_22E68:
  ; XREF IN: 0x00022E4F(Code_Near_Jump)
  00022E68  EC31BE500000      amar    *(#500000h), XAR3  ; XREF OUT: 0x00A00000
  00022E6E  90B0              mov     XAR3, AC0
  00022E70  B0BF              mov     *(AR5-T0B) << #16, AC0
  00022E72  114508            || sfts AC0, #8, AC1
  00022E75  2610              sub     AC1, AC0
  00022E77  BCBF              mov     hi(AC0), *(AR5-T0B)
  00022E79  06004C            b       loc_22EC8  ; XREF OUT: 0x00022EC8:loc_22EC8
loc_22E7C:
  ; XREF IN: 0x00022DFE(Code_Near_Jump)
  00022E7C  ECC1AE            amar    *AR6, XAR2
  00022E7F  ECE19E            amar    *AR7, XAR1
  00022E82  ECA18E            amar    *AR5, XAR0
  00022E85  8AD5              mov     *(AR6-T1), AR3
  00022E87  AB1C08            || aadd #8, AR2
  00022E8A  8AF3              mov     *(AR7+T1), T1
  00022E8C  951C0A            || aadd #0Ah, AR1
  00022E8F  8AB5              mov     *(AR5-T1), T0
  00022E91  841C08            || aadd #8, AR0
  00022E94  6C02AC80          call    sub_2AC80  ; XREF OUT: 0x0002AC80:sub_2AC80
  00022E98  4A2E              b       loc_22EC8  ; XREF OUT: 0x00022EC8:loc_22EC8
loc_22E9A:
  ; XREF IN: 0x00022DF6(Code_Near_Jump)
  00022E9A  EDB908            mov     dbl(+AR5), AC0
  00022E9D  A6BF              mov     *(AR5-T0B), T2
  00022E9F  ECC19E            amar    *AR6, XAR1
  00022EA2  ECA18E            amar    *AR5, XAR0
  00022EA5  EB1008            mov     AC0, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00022EA8  6C02B593          call    sub_2B593  ; XREF OUT: 0x0002B593:sub_2B593
  00022EAC  ED1008            mov     dbl(AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00022EAF  C6BF              mov     T2, *(AR5-T0B)
  00022EB1  EBB908            mov     AC0, dbl(+AR5)
  00022EB4  F0C10002          cmp     *AR6 == #2, TC1
  00022EB8  6764              bcc     loc_22EC8, TC1  ; XREF OUT: 0x00022EC8:loc_22EC8
  00022EBA  160379            mov     #37h, BRC0
  00022EBD  1408D4            aadd    #8, AR5
  00022EC0  4B84              || rptblocal loc_22EC6  ; XREF OUT: 0x00022EC6:loc_22EC6
  00022EC2  A9A1              mov     *AR5, AR1
  00022EC4  4449              sfts    AR1, #-1
loc_22EC6:
  ; XREF IN: 0x00022EC0(Data_Informational)
  00022EC6  C9A3              mov     AR1, *AR5+
loc_22EC8:
  ; XREF IN: 0x00022E65(Code_Near_Jump), 0x00022E79(Code_Near_Jump), 0x00022E98(Code_Near_Jump), 0x00022EB8(Code_Near_Jump)
  00022EC8  ECE18E            amar    *AR7, XAR0
  00022ECB  ECC19E            amar    *AR6, XAR1
  00022ECE  3D14              || mov #1, T0
  00022ED0  6C02ABFB          call    sub_2ABFB  ; XREF OUT: 0x0002ABFB:sub_2ABFB
  00022ED4  A90A              mov     @MMR_ST3_55+2, AR1  ; XREF OUT: 0x0000000A
  00022ED6  C9F5              mov     AR1, *(AR7-T1)
loc_22ED8:
  ; XREF IN: 0x00022D7E(Code_Near_Jump), 0x00022D94(Code_Near_Jump)
  00022ED8  A40C              mov     ST0, T0  ; XREF OUT: 0x0000000C:dword_C
  00022EDA  4E0A              aadd    #0Ah, SP
  00022EDC  50F4              popboth XAR7
  00022EDE  50E4              popboth XAR6
  00022EE0  50D4              popboth XAR5
  00022EE2  3A76              pop     T3, T2
  00022EE4  4804              ret
