; ============================================================================
; Function: sub_21602
; Address:  0x00021602 - 0x0002181A (size=536 bytes, chunks=1)
; Callers (1):
;   <- 0x000218AE (sub_2181A) [Code_Near_Call]
; Callees (5):
;   -> 0x00021562 (sub_21562) [Code_Near_Call]
;   -> 0x0002A629 (sub_2A629) [Code_Near_Call]
;   -> 0x0002106A (sub_2106A) [Code_Near_Call]
;   -> 0x000282AA (sub_282AA) [Code_Near_Call]
;   -> 0x0002134A (sub_2134A) [Code_Near_Call]
; ============================================================================

sub_21602:
  ; XREF IN: 0x000218AE(Code_Near_Call)
  00021602  3876              psh     T3, T2
  00021604  50D5              pshboth XAR5
  00021606  50E5              pshboth XAR6
  00021608  50F5              pshboth XAR7
  0002160A  4EE6              aadd    #-1Ah, SP
  0002160C  EC41DE            amar    *AR2, XAR5
  0002160F  EB1895            mov     XAR1, dbl(AC1H)  ; XREF OUT: 0x00000018:MMR_AC1H
  00021612  A940              mov     T0, AR1  ; XREF OUT: 0x00000040:MMR_T0
  00021614  7600A0A8          mov     #0A0h, AR2
  00021618  C920              mov     AR1, AR0  ; XREF OUT: 0x00000020:MMR_AR0
  0002161A  EC61FE            amar    *AR3, XAR7
  0002161D  A9B9              mov     +AR5, AR1
  0002161F  C416              mov     T0, AC1L  ; XREF OUT: 0x00000016:MMR_AC1L
  00021621  EB1C85            mov     XAR0, dbl(T3)  ; XREF OUT: 0x0000001C:word_1C
  00021624  1394A0            || cmp AR1 < AR2, TC1
  00021627  C514              mov     T1, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  00021629  23C6              || mov AR4, T2
  0002162B  046413            bcc     loc_21641, TC1  ; XREF OUT: 0x00021641:loc_21641
  0002162E  7600A4A8          mov     #0A4h, AR2
  00021632  1298A0            cmp     AR1 >= AR2, TC1
  00021635  7C00A099          sub     #0A0h, AR1
  00021639  9EF4              xccpart !TC1
  0002163B  C904              mov     AR1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002163D  9EF4              xccpart !TC1
  0002163F  64F4              bcc     loc_2164A, !TC1  ; XREF OUT: 0x0002164A:loc_2164A
loc_21641:
  ; XREF IN: 0x0002162B(Code_Near_Jump)
  00021641  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021644  ECE19E            amar    *AR7, XAR1
  00021647  08FF18            call    sub_21562  ; XREF OUT: 0x00021562:sub_21562
loc_2164A:
  ; XREF IN: 0x0002163F(Code_Near_Jump)
  0002164A  A916              mov     AC1L, AR1  ; XREF OUT: 0x00000016:MMR_AC1L
  0002164C  F9040108          mov     ST0_55 << #1, AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021650  C908              mov     AR1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021652  C906              mov     AR1, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00021654  2309              || mov AC0, AR1
  00021656  EC31EE00CB56      amar    *(#word_196AC), XAR6  ; XREF OUT: 0x000196AC:word_196AC
  0002165C  ECC1BE            amar    *AR6, XAR3
  0002165F  1490B0            aadd    AR1, AR3
  00021662  A761              mov     *AR3, T3
  00021664  C022              mov     AC0, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  00021666  2371              || mov T3, AC1
  00021668  90F0              mov     XAR7, AC0
  0002166A  EB24B5            mov     XAR3, dbl(AR2)  ; XREF OUT: 0x00000024:MMR_AR2
  0002166D  5110              || sftl AC1, #1
  0002166F  EC089E            amar    ST3_55, XAR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021672  2510              || add AC1, AC0
  00021674  9008              mov     AC0, XAR0
  00021676  3D54              || mov #5, T0
  00021678  6C02A629          call    sub_2A629  ; XREF OUT: 0x0002A629:sub_2A629
  0002167C  A922              mov     AR1, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  0002167E  4019              add     #1, AR1
  00021680  1490E0            aadd    AR1, AR6
  00021683  A9C1              mov     *AR6, AR1
  00021685  C92C              mov     AR1, AR6  ; XREF OUT: 0x0000002C:MMR_AR6
  00021687  EB2808            mov     AC0, dbl(AR4)  ; XREF OUT: 0x00000028:MMR_AR4
  0002168A  2391              || mov AR1, AC1
  0002168C  90F0              mov     XAR7, AC0
  0002168E  5010              sftl    AC1, #1
  00021690  EC069E            amar    ST1_55, XAR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00021693  2510              || add AC1, AC0
  00021695  9008              mov     AC0, XAR0
  00021697  3D54              || mov #5, T0
  00021699  6C02A629          call    sub_2A629  ; XREF OUT: 0x0002A629:sub_2A629
  0002169D  A906              mov     ST1_55, AR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002169F  AA08              mov     ST3_55, AR2  ; XREF OUT: 0x00000008:MMR_ST3_55
  000216A1  2EA9              max     AR2, AR1
  000216A3  D80859            sub     AR1, ST3_55, T1  ; XREF OUT: 0x00000008:MMR_ST3_55
  000216A6  ED2818            mov     dbl(AR4), AC1  ; XREF OUT: 0x00000028:MMR_AR4
  000216A9  5C55              sfts    AC1, T1
  000216AB  EB2818            mov     AC1, dbl(AR4)  ; XREF OUT: 0x00000028:MMR_AR4
  000216AE  D80659            sub     AR1, ST1_55, T1  ; XREF OUT: 0x00000006:MMR_ST1_55
  000216B1  A928              mov     AR4, AR1  ; XREF OUT: 0x00000028:MMR_AR4
  000216B3  5C05              sfts    AC0, T1
  000216B5  5290              mov     AR1, hi(AC0)
  000216B7  450A              || mov hi(AC0), AR2
  000216B9  10053D            sfts    AC0, #-3
  000216BC  EB2808            mov     AC0, dbl(AR4)  ; XREF OUT: 0x00000028:MMR_AR4
  000216BF  23A0              || mov AR2, AC0
  000216C1  ED2818            mov     dbl(AR4), AC1  ; XREF OUT: 0x00000028:MMR_AR4
  000216C4  11050F            || sfts AC0, #15
  000216C7  120410            cmp     AC0 < AC1, TC1
  000216CA  6D640140          bcc     loc_2180E, TC1  ; XREF OUT: 0x0002180E:loc_2180E
  000216CE  52A1              mov     AR2, hi(AC1)
  000216D0  2290              mov     AR1, AC0
  000216D2  10553D            sfts    AC1, #-3
  000216D5  10050F            sfts    AC0, #15
  000216D8  120410            cmp     AC0 < AC1, TC1
  000216DB  6D64012F          bcc     loc_2180E, TC1  ; XREF OUT: 0x0002180E:loc_2180E
  000216DF  ED24BF            mov     dbl(AR2), XAR3  ; XREF OUT: 0x00000024:MMR_AR2
  000216E2  A916              mov     AC1L, AR1  ; XREF OUT: 0x00000016:MMR_AC1L
  000216E4  C902              mov     AR1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  000216E6  A961              mov     *AR3, AR1
  000216E8  90F0              mov     XAR7, AC0
  000216EA  2291              mov     AR1, AC1
  000216EC  D8C1A9            sub     AR1, *AR6, AR2
  000216EF  5110              || sftl AC1, #1
  000216F1  2410              add     AC1, AC0
  000216F3  900B              mov     AC0, XAR3
  000216F5  22A9              mov     AR2, AR1
  000216F7  7B000749          add     #7, AR1, T0
  000216FB  8C2E              mov     AR2, AR7  ; XREF OUT: 0x0000002E:MMR_AR7
  000216FD  BA1602            || asub #2, AR3
  00021700  90B0              mov     XAR3, AC0
  00021702  EC029E            amar    IFR0, XAR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00021705  9008              mov     AC0, XAR0
  00021707  6C02A629          call    sub_2A629  ; XREF OUT: 0x0002A629:sub_2A629
  0002170B  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002170D  BC30              mov     hi(AC0), SP  ; XREF OUT: 0x00000030:word_30
  0002170F  7B00A099          add     #0A0h, AR1
  00021713  A502              mov     IFR0, T1  ; XREF OUT: 0x00000002:MMR_IFR0
  00021715  A814              mov     AC0G, AR0  ; XREF OUT: 0x00000014:MMR_AC0G
  00021717  A430              mov     SP, T0  ; XREF OUT: 0x00000030:word_30
  00021719  C922              mov     AR1, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  0002171B  08F94C            call    sub_2106A  ; XREF OUT: 0x0002106A:sub_2106A
  0002171E  20                nop
  0002171F  20                nop
  00021720  A930              mov     SP, AR1  ; XREF OUT: 0x00000030:word_30
  00021722  A920              mov     AR0, AR1  ; XREF OUT: 0x00000020:MMR_AR0
  00021724  5390              || mov AR1, hi(AC0)
  00021726  D80259            sub     AR1, IFR0, T1  ; XREF OUT: 0x00000002:MMR_IFR0
  00021729  5C45              sfts    AC0, T1, AC1
  0002172B  5260              mov     T2, hi(AC0)
  0002172D  2610              sub     AC1, AC0
  0002172F  100500            sfts    AC0, #0
  00021732  4793              || bset SATD
  00021734  3200              abs     AC0
  00021736  2295              mov     AR1, T1
  00021738  1B0010            || or #0, AC0, AC1
  0002173B  4692              bclr    SATD
  0002173D  101820            exp     AC1, T2
  00021740  224E              mov     T0, AR6
  00021742  2665              sub     T2, T1
  00021744  5D09              || sfts AC0, T2
  00021746  A814              mov     AC0G, AR0  ; XREF OUT: 0x00000014:MMR_AC0G
  00021748  4504              || mov hi(AC0), T0
  0002174A  08F91D            call    sub_2106A  ; XREF OUT: 0x0002106A:sub_2106A
  0002174D  A922              mov     AR1, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  0002174F  AAB9              mov     +AR5, AR2
  00021751  129CA0            cmp     AR1 != AR2, TC1
  00021754  2246              mov     T0, T2
  00021756  046430            bcc     loc_21789, TC1  ; XREF OUT: 0x00021789:loc_21789
  00021759  7ADFFE0A          mov     #-2002h << #16, AC0
  0002175D  104700            sftl    AC0, #0, AC1
  00021760  22E0              mov     AR6, AC0
  00021762  10050D            sfts    AC0, #13
  00021765  D2AD01000B        macm    *AR5(#0Bh), AC1, AC0
  0002176A  100500            sfts    AC0, #0
  0002176D  540B              round   AC0
  0002176F  7ADFFE0A          mov     #-2002h << #16, AC0
  00021773  450E              || mov hi(AC0), AR6
  00021775  104700            sftl    AC0, #0, AC1
  00021778  2260              mov     T2, AC0
  0002177A  10050D            sfts    AC0, #13
  0002177D  D2AD01000C        macm    *AR5(#0Ch), AC1, AC0
  00021782  100500            sfts    AC0, #0
  00021785  540B              round   AC0
  00021787  4406              mov     hi(AC0), T2
loc_21789:
  ; XREF IN: 0x00021756(Code_Near_Jump)
  00021789  52E0              mov     AR6, hi(AC0)
  0002178B  2261              mov     T2, AC1
  0002178D  EB2808            mov     AC0, dbl(AR4)  ; XREF OUT: 0x00000028:MMR_AR4
  00021790  23E0              || mov AR6, AC0
  00021792  2610              sub     AC1, AC0
  00021794  104510            sfts    AC0, #16, AC1
  00021797  7A23E00A          mov     #23E0h << #16, AC0
  0002179B  121400            cmp     AC1 < AC0, TC1
  0002179E  04646D            bcc     loc_2180E, TC1  ; XREF OUT: 0x0002180E:loc_2180E
  000217A1  A92E              mov     AR7, AR1  ; XREF OUT: 0x0000002E:MMR_AR7
  000217A3  3D4A              || mov #4, AR2
  000217A5  1298A0            cmp     AR1 >= AR2, TC1
  000217A8  046444            bcc     loc_217EF, TC1  ; XREF OUT: 0x000217EF:loc_217EF
  000217AB  A916              mov     AC1L, AR1  ; XREF OUT: 0x00000016:MMR_AC1L
  000217AD  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000217AF  D62C97            add     AR6, T3, AR1  ; XREF OUT: 0x0000002C:MMR_AR6
  000217B2  7B000409          add     #4, AR1, AC0
  000217B6  76800090          bfxtr   #8000h, AC0, AR1
  000217BA  2409              add     AC0, AR1
  000217BC  4449              sfts    AR1, #-1
  000217BE  2291              mov     AR1, AC1
  000217C0  90F0              mov     XAR7, AC0
  000217C2  5010              sftl    AC1, #1
  000217C4  2410              add     AC1, AC0
  000217C6  900B              mov     AC0, XAR3
  000217C8  EC0A8E            amar    @MMR_ST3_55+2, XAR0  ; XREF OUT: 0x0000000A
  000217CB  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  000217CE  1404B6            asub    #4, AR3
  000217D1  90B0              mov     XAR3, AC0
  000217D3  9009              mov     AC0, XAR1
  000217D5  3D54              || mov #5, T0
  000217D7  6C0282AA          call    sub_282AA  ; XREF OUT: 0x000282AA:sub_282AA
  000217DB  A502              mov     IFR0, T1  ; XREF OUT: 0x00000002:MMR_IFR0
  000217DD  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  000217DF  A430              mov     SP, T0  ; XREF OUT: 0x00000030:word_30
  000217E1  EC0A8E            amar    @MMR_ST3_55+2, XAR0  ; XREF OUT: 0x0000000A
  000217E4  08FB63            call    sub_2134A  ; XREF OUT: 0x0002134A:sub_2134A
  000217E7  3C19              mov     #1, AR1
  000217E9  124090            cmp     T0 == AR1, TC1
  000217EC  04641F            bcc     loc_2180E, TC1  ; XREF OUT: 0x0002180E:loc_2180E
loc_217EF:
  ; XREF IN: 0x000217A8(Code_Near_Jump)
  000217EF  ED1CBF            mov     dbl(T3), XAR3  ; XREF OUT: 0x0000001C:word_1C
  000217F2  A922              mov     AR1, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  000217F4  C961              mov     AR1, *AR3
  000217F6  ED18BF            mov     dbl(AC1H), XAR3  ; XREF OUT: 0x00000018:MMR_AC1H
  000217F9  7A04001A          mov     #400h << #16, AC1
  000217FD  ED2808            mov     dbl(AR4), AC0  ; XREF OUT: 0x00000028:MMR_AR4
  00021800  2610              sub     AC1, AC0
  00021802  BC61              mov     hi(AC0), *AR3
  00021804  BC73              mov     hi(AC0), *(AR3+T1)
  00021806  C6AD000C          mov     T2, *AR5(#0Ch)
  0002180A  CEAD000B          mov     AR6, *AR5(#0Bh)
loc_2180E:
  ; XREF IN: 0x000216CA(Code_Near_Jump), 0x000216DB(Code_Near_Jump), 0x0002179E(Code_Near_Jump), 0x000217EC(Code_Near_Jump)
  0002180E  4E1A              aadd    #1Ah, SP
  00021810  50F4              popboth XAR7
  00021812  50E4              popboth XAR6
  00021814  50D4              popboth XAR5
  00021816  3A76              pop     T3, T2
  00021818  4804              ret
