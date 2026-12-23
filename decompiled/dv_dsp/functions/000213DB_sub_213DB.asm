; ============================================================================
; Function: sub_213DB
; Address:  0x000213DB - 0x00021562 (size=391 bytes, chunks=1)
; Callers (1):
;   <- 0x0002188D (sub_2181A) [Code_Near_Call]
; Callees (5):
;   -> 0x000282CB (sub_282CB) [Code_Near_Call]
;   -> 0x0002A629 (sub_2A629) [Code_Near_Call]
;   -> 0x0002106A (sub_2106A) [Code_Near_Call]
;   -> 0x000282AA (sub_282AA) [Code_Near_Call]
;   -> 0x0002134A (sub_2134A) [Code_Near_Call]
; ============================================================================

sub_213DB:
  ; XREF IN: 0x0002188D(Code_Near_Call)
  000213DB  3876              psh     T3, T2
  000213DD  50D5              pshboth XAR5
  000213DF  50E5              pshboth XAR6
  000213E1  50F5              pshboth XAR7
  000213E3  4EEE              aadd    #-12h, SP
  000213E5  EC21FE            amar    *AR1, XAR7
  000213E8  EC41DE            amar    *AR2, XAR5
  000213EB  A930              mov     SP, AR1  ; XREF OUT: 0x00000030:word_30
  000213ED  C91C              mov     AR1, T3  ; XREF OUT: 0x0000001C:word_1C
  000213EF  3D09              || mov #0, AR1
  000213F1  7600FFA8          mov     #0FFh, AR2
  000213F5  C91E              mov     AR1, TRN0  ; XREF OUT: 0x0000001E:MMR_TRN0
  000213F7  EC61EE            amar    *AR3, XAR6
  000213FA  A9B9              mov     +AR5, AR1
  000213FC  C414              mov     T0, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  000213FE  EB1885            mov     XAR0, dbl(AC1H)  ; XREF OUT: 0x00000018:MMR_AC1H
  00021401  1390A0            || cmp AR1 == AR2, TC1
  00021404  C512              mov     T1, AC0H  ; XREF OUT: 0x00000012:MMR_AC0H
  00021406  23C6              || mov AR4, T2
  00021408  046414            bcc     loc_2141F, TC1  ; XREF OUT: 0x0002141F:loc_2141F
  0002140B  3C5A              mov     #5, AR2
  0002140D  1294A0            cmp     AR1 < AR2, TC1
  00021410  6D64013E          bcc     loc_21552, TC1  ; XREF OUT: 0x00021552:loc_21552
  00021414  76007AA8          mov     #7Ah, AR2
  00021418  12A490            cmp     AR2 < AR1, TC1
  0002141B  6D640133          bcc     loc_21552, TC1  ; XREF OUT: 0x00021552:loc_21552
loc_2141F:
  ; XREF IN: 0x00021408(Code_Near_Jump)
  0002141F  ECC18E            amar    *AR6, XAR0
  00021422  76007648          mov     #76h, T0
  00021426  140A84            aadd    #0Ah, AR0
  00021429  6C0282CB          call    sub_282CB  ; XREF OUT: 0x000282CB:sub_282CB
  0002142D  7B000594          add     #5, T0, AR1
  00021431  2291              mov     AR1, AC1
  00021433  90E0              mov     XAR6, AC0
  00021435  5010              sftl    AC1, #1
  00021437  2410              add     AC1, AC0
  00021439  9008              mov     AC0, XAR0
  0002143B  C920              mov     AR1, AR0  ; XREF OUT: 0x00000020:MMR_AR0
  0002143D  A914              mov     AC0G, AR1  ; XREF OUT: 0x00000014:MMR_AC0G
  0002143F  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00021441  EC01EE            amar    *AR0, XAR6
  00021444  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00021447  140686            asub    #6, AR0
  0002144A  3D74              || mov #7, T0
  0002144C  6C02A629          call    sub_2A629  ; XREF OUT: 0x0002A629:sub_2A629
  00021450  BC22              mov     hi(AC0), AR1  ; XREF OUT: 0x00000022:MMR_AR1
  00021452  A812              mov     AC0H, AR0  ; XREF OUT: 0x00000012:MMR_AC0H
  00021454  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  00021456  A422              mov     AR1, T0  ; XREF OUT: 0x00000022:MMR_AR1
  00021458  08FC0F            call    sub_2106A  ; XREF OUT: 0x0002106A:sub_2106A
  0002145B  20                nop
  0002145C  20                nop
  0002145D  A922              mov     AR1, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  0002145F  A91C              mov     T3, AR1  ; XREF OUT: 0x0000001C:word_1C
  00021461  5390              || mov AR1, hi(AC0)
  00021463  D80059            sub     AR1, IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  00021466  5C45              sfts    AC0, T1, AC1
  00021468  5260              mov     T2, hi(AC0)
  0002146A  2610              sub     AC1, AC0
  0002146C  4693              bset    SATD
  0002146E  110500            || sfts AC0, #0
  00021471  3200              abs     AC0
  00021473  2295              mov     AR1, T1
  00021475  1B0010            || or #0, AC0, AC1
  00021478  4692              bclr    SATD
  0002147A  101820            exp     AC1, T2
  0002147D  2247              mov     T0, T3
  0002147F  2665              sub     T2, T1
  00021481  5D09              || sfts AC0, T2
  00021483  A812              mov     AC0H, AR0  ; XREF OUT: 0x00000012:MMR_AC0H
  00021485  4504              || mov hi(AC0), T0
  00021487  08FBE0            call    sub_2106A  ; XREF OUT: 0x0002106A:sub_2106A
  0002148A  AAB9              mov     +AR5, AR2
  0002148C  3D59              || mov #5, AR1
  0002148E  12A490            cmp     AR2 < AR1, TC1
  00021491  1404E6            asub    #4, AR6
  00021494  2346              || mov T0, T2
  00021496  046440            bcc     loc_214D9, TC1  ; XREF OUT: 0x000214D9:loc_214D9
  00021499  A920              mov     AR0, AR1  ; XREF OUT: 0x00000020:MMR_AR0
  0002149B  26A9              sub     AR2, AR1
  0002149D  4657              bset    SATA
  0002149F  3299              abs     AR1
  000214A1  3D2A              || mov #2, AR2
  000214A3  1298A0            cmp     AR1 >= AR2, TC1
  000214A6  046430            bcc     loc_214D9, TC1  ; XREF OUT: 0x000214D9:loc_214D9
  000214A9  7ADFFE0A          mov     #-2002h << #16, AC0
  000214AD  104700            sftl    AC0, #0, AC1
  000214B0  2270              mov     T3, AC0
  000214B2  10050D            sfts    AC0, #13
  000214B5  D2AD01000B        macm    *AR5(#0Bh), AC1, AC0
  000214BA  100500            sfts    AC0, #0
  000214BD  540B              round   AC0
  000214BF  7ADFFE0A          mov     #-2002h << #16, AC0
  000214C3  4507              || mov hi(AC0), T3
  000214C5  104700            sftl    AC0, #0, AC1
  000214C8  2260              mov     T2, AC0
  000214CA  10050D            sfts    AC0, #13
  000214CD  D2AD01000C        macm    *AR5(#0Ch), AC1, AC0
  000214D2  100500            sfts    AC0, #0
  000214D5  540B              round   AC0
  000214D7  4406              mov     hi(AC0), T2
loc_214D9:
  ; XREF IN: 0x00021496(Code_Near_Jump), 0x000214A6(Code_Near_Jump)
  000214D9  2261              mov     T2, AC1
  000214DB  2270              mov     T3, AC0
  000214DD  2610              sub     AC1, AC0
  000214DF  100510            sfts    AC0, #16
  000214E2  761A9398          mov     #1A93h, AR1
  000214E6  450A              || mov hi(AC0), AR2
  000214E8  12A490            cmp     AR2 < AR1, TC1
  000214EB  046464            bcc     loc_21552, TC1  ; XREF OUT: 0x00021552:loc_21552
  000214EE  760012B8          mov     #12h, AR3
  000214F2  A920              mov     AR0, AR1  ; XREF OUT: 0x00000020:MMR_AR0
  000214F4  12B490            cmp     AR3 < AR1, TC1
  000214F7  04641D            bcc     loc_21517, TC1  ; XREF OUT: 0x00021517:loc_21517
  000214FA  76213898          mov     #2138h, AR1
  000214FE  12A490            cmp     AR2 < AR1, TC1
  00021501  04644E            bcc     loc_21552, TC1  ; XREF OUT: 0x00021552:loc_21552
  00021504  A920              mov     AR0, AR1  ; XREF OUT: 0x00000020:MMR_AR0
  00021506  3DAB              || mov #0Ah, AR3
  00021508  12B490            cmp     AR3 < AR1, TC1
  0002150B  6564              bcc     loc_21517, TC1  ; XREF OUT: 0x00021517:loc_21517
  0002150D  76268998          mov     #2689h, AR1
  00021511  12A490            cmp     AR2 < AR1, TC1
  00021514  04643B            bcc     loc_21552, TC1  ; XREF OUT: 0x00021552:loc_21552
loc_21517:
  ; XREF IN: 0x000214F7(Code_Near_Jump), 0x0002150B(Code_Near_Jump)
  00021517  A914              mov     AC0G, AR1  ; XREF OUT: 0x00000014:MMR_AC0G
  00021519  C902              mov     AR1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002151B  EC02AE            amar    IFR0, XAR2  ; XREF OUT: 0x00000002:MMR_IFR0
  0002151E  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021521  4756              || bclr SATA
  00021523  ECC19E            amar    *AR6, XAR1
  00021526  3D54              || mov #5, T0
  00021528  6C0282AA          call    sub_282AA  ; XREF OUT: 0x000282AA:sub_282AA
  0002152C  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  0002152E  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00021530  A422              mov     AR1, T0  ; XREF OUT: 0x00000022:MMR_AR1
  00021532  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021535  08FE12            call    sub_2134A  ; XREF OUT: 0x0002134A:sub_2134A
  00021538  040417            bcc     loc_21552, T0 == #0  ; XREF OUT: 0x00021552:loc_21552
  0002153B  C7E1              mov     T3, *AR7
  0002153D  ED18BF            mov     dbl(AC1H), XAR3  ; XREF OUT: 0x00000018:MMR_AC1H
  00021540  C7F3              mov     T3, *(AR7+T1)
  00021542  A920              mov     AR0, AR1  ; XREF OUT: 0x00000020:MMR_AR0
  00021544  C6AD000C          mov     T2, *AR5(#0Ch)
  00021548  C7AD000B          mov     T3, *AR5(#0Bh)
  0002154C  C961              mov     AR1, *AR3
  0002154E  3D19              || mov #1, AR1
  00021550  C91E              mov     AR1, TRN0  ; XREF OUT: 0x0000001E:MMR_TRN0
loc_21552:
  ; XREF IN: 0x00021410(Code_Near_Jump), 0x0002141B(Code_Near_Jump), 0x000214EB(Code_Near_Jump), 0x00021501(Code_Near_Jump), 0x00021514(Code_Near_Jump), 0x00021538(Code_Near_Jump)
  00021552  A41E              mov     TRN0, T0  ; XREF OUT: 0x0000001E:MMR_TRN0
  00021554  4E12              aadd    #12h, SP
  00021556  50F4              popboth XAR7
  00021558  50E4              popboth XAR6
  0002155A  50D4              popboth XAR5
  0002155C  3A76              pop     T3, T2
  0002155E  4656              bclr    SATA
  00021560  4804              ret
