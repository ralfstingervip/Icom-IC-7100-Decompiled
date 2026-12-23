; ============================================================================
; Function: sub_23560
; Address:  0x00023560 - 0x000238E0 (size=896 bytes, chunks=1)
; Callers (1):
;   <- 0x0002555F (sub_253D6) [Code_Near_Call]
; Callees (12):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
;   -> 0x000233A0 (sub_233A0) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x000265EF (sub_265EF) [Code_Near_Call]
;   -> 0x00026543 (sub_26543) [Code_Near_Call]
;   -> 0x00026282 (sub_26282) [Code_Near_Call]
;   -> 0x000231C1 (sub_231C1) [Code_Near_Call]
;   -> 0x00023474 (sub_23474) [Code_Near_Call]
;   -> 0x000234A7 (sub_234A7) [Code_Near_Call]
;   -> 0x0002650F (sub_2650F) [Code_Near_Call]
;   -> 0x00023F6F (sub_23F6F) [Code_Near_Call]
; ============================================================================

sub_23560:
  ; XREF IN: 0x0002555F(Code_Near_Call)
  00023560  3876              psh     T3, T2
  00023562  50D5              pshboth XAR5
  00023564  50F5              pshboth XAR7
  00023566  50E5              pshboth XAR6
  00023568  F79AFE8898        add     #-178h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0002356D  7A55550A          mov     #5555h << #16, AC0
  00023571  EC21FE            amar    *AR1, XAR7
  00023574  7E555500          or      #5555h, AC0, AC0
  00023578  A9ED00AA          mov     *AR7(#0AAh), AR1
  0002357C  C912              mov     AR1, AC0H  ; XREF OUT: 0x00000012:MMR_AC0H
  0002357E  ED7918            mov     dbl(+AR3), AC1
  00023581  A9ED00AB          mov     *AR7(#0ABh), AR1
  00023585  EC41DE            amar    *AR2, XAR5
  00023588  2910              || and AC1, AC0
  0002358A  C910              mov     AR1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  0002358C  3D09              || mov #0, AR1
  0002358E  3C19              mov     #1, AR1
  00023590  9E90              xccpart AC0 != #0
  00023592  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  00023595  7A55550A          mov     #5555h << #16, AC0
  00023599  EDB918            mov     dbl(+AR5), AC1
  0002359C  7E555500          or      #5555h, AC0, AC0
  000235A0  2347              || mov T0, T3
  000235A2  C9CD0166          mov     AR1, *AR6(#166h)
  000235A6  3C09              mov     #0, AR1
  000235A8  2910              || and AC1, AC0
  000235AA  3C19              mov     #1, AR1
  000235AC  9E90              xccpart AC0 != #0
  000235AE  5270              mov     T3, hi(AC0)
  000235B0  C5CD0160          mov     T1, *AR6(#160h)
  000235B4  1A0010            or      #0, AC0, AC1
  000235B7  C9CD0167          mov     AR1, *AR6(#167h)
  000235BB  EBCD850164        mov     XAR0, dbl(*AR6(#164h))
  000235C0  3CF9              mov     #0Fh, AR1
  000235C2  111810            || exp AC1, T1
  000235C5  EBCD080168        mov     AC0, dbl(*AR6(#168h))
  000235CA  2659              sub     T1, AR1
  000235CC  EDCD080168        mov     dbl(*AR6(#168h)), AC0
  000235D1  C90E              mov     AR1, ST1  ; XREF OUT: 0x0000000E
  000235D3  2398              || mov AR1, AR0
  000235D5  C9CD016B          mov     AR1, *AR6(#16Bh)
  000235D9  5C05              sfts    AC0, T1
  000235DB  EBCDB50162        mov     XAR3, dbl(*AR6(#162h))
  000235E0  BCCD016A          mov     hi(AC0), *AR6(#16Ah)
  000235E4  EC0E9E            amar    ST1, XAR1  ; XREF OUT: 0x0000000E
  000235E7  3D14              || mov #1, T0
  000235E9  A5CD016A          mov     *AR6(#16Ah), T1
  000235ED  7A40000A          mov     #4000h << #16, AC0
  000235F1  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  000235F5  EDED0800A8        mov     dbl(*AR7(#0A8h)), AC0
  000235FA  EDCDBF0162        mov     dbl(*AR6(#162h)), XAR3
  000235FF  A9CD0167          mov     *AR6(#167h), AR1
  00023603  EB1408            mov     AC0, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  00023606  C4CD016C          mov     T0, *AR6(#16Ch)
  0002360A  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002360C  A47D              mov     *(AR3+T0B), T0
  0002360E  C702              mov     T3, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00023610  EC0CAE            amar    ST0, XAR2  ; XREF OUT: 0x0000000C:dword_C
  00023613  ACCD0166          mov     *AR6(#166h), AR4
  00023617  A5BD              mov     *(AR5+T0B), T1
  00023619  EC1A8E            amar    AC1G, XAR0  ; XREF OUT: 0x0000001A:MMR_AC1G
  0002361C  EC189E            amar    AC1H, XAR1  ; XREF OUT: 0x00000018:MMR_AC1H
  0002361F  EC0ABE            amar    @MMR_ST3_55+2, XAR3  ; XREF OUT: 0x0000000A
  00023622  ED1408            mov     dbl(AC0G), AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  00023625  08FD78            call    sub_233A0  ; XREF OUT: 0x000233A0:sub_233A0
  00023628  EB1C08            mov     AC0, dbl(T3)  ; XREF OUT: 0x0000001C:word_1C
  0002362B  ED1C08            mov     dbl(T3), AC0  ; XREF OUT: 0x0000001C:word_1C
  0002362E  EC208E            amar    AR0, XAR0  ; XREF OUT: 0x00000020:MMR_AR0
  00023631  BCCD016D          mov     hi(AC0), *AR6(#16Dh)
  00023635  7600A848          mov     #0A8h, T0
  00023639  ECE19E            amar    *AR7, XAR1
  0002363C  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00023640  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00023643  3D04              || mov #0, T0
  00023645  7600A858          mov     #0A8h, T1
  00023649  B40F00B8          amar    *+AR0(#0B8h)
  0002364D  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00023651  A9CD0166          mov     *AR6(#166h), AR1
  00023655  040937            bcc     loc_2368F, AR1 == #0  ; XREF OUT: 0x0002368F:loc_2368F
  00023658  A9CD016D          mov     *AR6(#16Dh), AR1
  0002365C  043930            bcc     loc_2368F, AR1 <= #0  ; XREF OUT: 0x0002368F:loc_2368F
  0002365F  A91A              mov     AC1G, AR1  ; XREF OUT: 0x0000001A:MMR_AC1G
  00023661  EDCDBF0162        mov     dbl(*AR6(#162h)), XAR3
  00023666  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00023668  A5ED00E5          mov     *AR7(#0E5h), T1
  0002366C  EC208E            amar    AR0, XAR0  ; XREF OUT: 0x00000020:MMR_AR0
  0002366F  A9CD016D          mov     *AR6(#16Dh), AR1
  00023673  C702              mov     T3, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00023675  EC10AE            amar    AC0L, XAR2  ; XREF OUT: 0x00000010:MMR_AC0L
  00023678  C904              mov     AR1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002367A  A47D              mov     *(AR3+T0B), T0
  0002367C  ED1408            mov     dbl(AC0G), AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  0002367F  ECE1BE            amar    *AR7, XAR3
  00023682  AC18              mov     AC1H, AR4  ; XREF OUT: 0x00000018:MMR_AC1H
  00023684  EC129E            amar    AC0H, XAR1  ; XREF OUT: 0x00000012:MMR_AC0H
  00023687  B46F00E6          amar    *+AR3(#0E6h)
  0002368B  6C0265EF          call    sub_265EF  ; XREF OUT: 0x000265EF:sub_265EF
loc_2368F:
  ; XREF IN: 0x00023655(Code_Near_Jump), 0x0002365C(Code_Near_Jump)
  0002368F  EDCD8F0164        mov     dbl(*AR6(#164h)), XAR0
  00023694  A4CD016C          mov     *AR6(#16Ch), T0
  00023698  A50E              mov     ST1, T1  ; XREF OUT: 0x0000000E
  0002369A  EC209E            amar    AR0, XAR1  ; XREF OUT: 0x00000020:MMR_AR0
  0002369D  237A              || mov T3, AR2
  0002369F  6C026543          call    sub_26543  ; XREF OUT: 0x00026543:sub_26543
  000236A3  76015058          mov     #150h, T1
  000236A7  EC208E            amar    AR0, XAR0  ; XREF OUT: 0x00000020:MMR_AR0
  000236AA  3D04              || mov #0, T0
  000236AC  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  000236B0  A9BD              mov     *(AR5+T0B), AR1
  000236B2  2290              mov     AR1, AC0
  000236B4  100505            sfts    AC0, #5
  000236B7  100500            sfts    AC0, #0
  000236BA  4793              || bset SATD
  000236BC  4692              bclr    SATD
  000236BE  3500              || neg AC0
  000236C0  10050B            sfts    AC0, #11
  000236C3  5291              mov     AR1, hi(AC1)
  000236C5  BCCD016E          mov     hi(AC0), *AR6(#16Eh)
  000236C9  1A0001            or      #0, AC1, AC0
  000236CC  A9CD0160          mov     *AR6(#160h), AR1
  000236D0  100820            exp     AC0, T2
  000236D3  5290              mov     AR1, hi(AC0)
  000236D5  1A0020            or      #0, AC0, AC2
  000236D8  3E44              mov     #-4, T0
  000236DA  3E48              mov     #-4, AR0
  000236DC  112810            || exp AC2, T1
  000236DF  2654              sub     T1, T0
  000236E1  5D59              || sfts AC1, T2
  000236E3  4415              mov     hi(AC1), T1
  000236E5  5D05              || sfts AC0, T1
  000236E7  EC089E            amar    ST3_55, XAR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  000236EA  2768              || sub T2, AR0
  000236EC  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  000236F0  ECA1BE            amar    *AR5, XAR3
  000236F3  1408B4            aadd    #8, AR3
  000236F6  EBCDB50170        mov     XAR3, dbl(*AR6(#170h))
  000236FB  ECE1BE            amar    *AR7, XAR3
  000236FE  B46F00AD          amar    *+AR3(#0ADh)
  00023702  EBCDB50172        mov     XAR3, dbl(*AR6(#172h))
  00023707  A9B5              mov     *(AR5-T1), AR1
  00023709  ECE1BE            amar    *AR7, XAR3
  0002370C  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002370E  B46F00E5          amar    *+AR3(#0E5h)
  00023712  A508              mov     ST3_55, T1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023714  EBCDB50174        mov     XAR3, dbl(*AR6(#174h))
  00023719  42F5              sub     #0Fh, T1
  0002371B  5240              mov     T0, hi(AC0)
  0002371D  5C05              sfts    AC0, T1
  0002371F  ECE1BE            amar    *AR7, XAR3
  00023722  110500            || sfts AC0, #0
  00023725  B46F00E6          amar    *+AR3(#0E6h)
  00023729  E80201            mov     rnd(hi(AC0)), IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002372C  ECE18E            amar    *AR7, XAR0
  0002372F  EBCDB50176        mov     XAR3, dbl(*AR6(#176h))
  00023734  A4CD016E          mov     *AR6(#16Eh), T0
  00023738  EDCDCF0170        mov     dbl(*AR6(#170h)), XAR4
  0002373D  A5AD0042          mov     *AR5(#42h), T1
  00023741  EDCDAF0172        mov     dbl(*AR6(#172h)), XAR2
  00023746  EDCD9F0174        mov     dbl(*AR6(#174h)), XAR1
  0002374B  E60402            mov     #2, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002374E  EDADBF0040        mov     dbl(*AR5(#40h)), XAR3
  00023753  B40F00E6          amar    *+AR0(#0E6h)
  00023757  6C026282          call    sub_26282  ; XREF OUT: 0x00026282:sub_26282
  0002375B  040433            bcc     loc_23791, T0 == #0  ; XREF OUT: 0x00023791:loc_23791
  0002375E  EC31BE100000      amar    *(#100000h), XAR3  ; XREF OUT: 0x00200000
  00023764  B0BF              mov     *(AR5-T0B) << #16, AC0
  00023766  90B1              mov     XAR3, AC1
  00023768  100538            sfts    AC0, #-8
  0002376B  EDCDAF0176        mov     dbl(*AR6(#176h)), XAR2
  00023770  EDCD000168        add     dbl(*AR6(#168h)), AC0
  00023775  2610              sub     AC1, AC0
  00023777  104500            sfts    AC0, #0, AC1
  0002377A  3DF5              || mov #0Fh, T1
  0002377C  EC208E            amar    AR0, XAR0  ; XREF OUT: 0x00000020:MMR_AR0
  0002377F  111820            || exp AC1, T2
  00023782  ABED00E5          mov     *AR7(#0E5h), AR3
  00023786  2665              sub     T2, T1
  00023788  5D09              || sfts AC0, T2
  0002378A  A9BD              mov     *(AR5+T0B), AR1
  0002378C  4504              || mov hi(AC0), T0
  0002378E  08FA30            call    sub_231C1  ; XREF OUT: 0x000231C1:sub_231C1
loc_23791:
  ; XREF IN: 0x0002375B(Code_Near_Jump)
  00023791  A9CD0167          mov     *AR6(#167h), AR1
  00023795  6D0900C5          bcc     loc_2385E, AR1 == #0  ; XREF OUT: 0x0002385E:loc_2385E
  00023799  A90C              mov     ST0, AR1  ; XREF OUT: 0x0000000C:dword_C
  0002379B  041919            bcc     loc_237B7, AR1 != #0  ; XREF OUT: 0x000237B7:loc_237B7
  0002379E  A90A              mov     @MMR_ST3_55+2, AR1  ; XREF OUT: 0x0000000A
  000237A0  04092D            bcc     loc_237D0, AR1 == #0  ; XREF OUT: 0x000237D0:loc_237D0
  000237A3  EC148E            amar    AC0G, XAR0  ; XREF OUT: 0x00000014:MMR_AC0G
  000237A6  EC1C9E            amar    T3, XAR1  ; XREF OUT: 0x0000001C:word_1C
  000237A9  EC1AAE            amar    AC1G, XAR2  ; XREF OUT: 0x0000001A:MMR_AC1G
  000237AC  EC18BE            amar    AC1H, XAR3  ; XREF OUT: 0x00000018:MMR_AC1H
  000237AF  ECE1CE            amar    *AR7, XAR4
  000237B2  08FCBF            call    sub_23474  ; XREF OUT: 0x00023474:sub_23474
  000237B5  4A19              b       loc_237D0  ; XREF OUT: 0x000237D0:loc_237D0
loc_237B7:
  ; XREF IN: 0x0002379B(Code_Near_Jump)
  000237B7  EDCDBF0162        mov     dbl(*AR6(#162h)), XAR3
  000237BC  EC148E            amar    AC0G, XAR0  ; XREF OUT: 0x00000014:MMR_AC0G
  000237BF  EC1C9E            amar    T3, XAR1  ; XREF OUT: 0x0000001C:word_1C
  000237C2  EC1AAE            amar    AC1G, XAR2  ; XREF OUT: 0x0000001A:MMR_AC1G
  000237C5  ECE1CE            amar    *AR7, XAR4
  000237C8  A47D              mov     *(AR3+T0B), T0
  000237CA  EC18BE            amar    AC1H, XAR3  ; XREF OUT: 0x00000018:MMR_AC1H
  000237CD  08FCD7            call    sub_234A7  ; XREF OUT: 0x000234A7:sub_234A7
loc_237D0:
  ; XREF IN: 0x000237A0(Code_Near_Jump), 0x000237B5(Code_Near_Jump)
  000237D0  ED1C08            mov     dbl(T3), AC0  ; XREF OUT: 0x0000001C:word_1C
  000237D3  A9B5              mov     *(AR5-T1), AR1
  000237D5  EDADBF0040        mov     dbl(*AR5(#40h)), XAR3
  000237DA  A5AD0042          mov     *AR5(#42h), T1
  000237DE  BCCD016D          mov     hi(AC0), *AR6(#16Dh)
  000237E2  EDCD8F0176        mov     dbl(*AR6(#176h)), XAR0
  000237E7  EDCDAF0172        mov     dbl(*AR6(#172h)), XAR2
  000237EC  EDCDCF0170        mov     dbl(*AR6(#170h)), XAR4
  000237F1  A0BD              mov     *(AR5+T0B), AC0
  000237F3  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000237F5  110505            || sfts AC0, #5
  000237F8  100500            sfts    AC0, #0
  000237FB  4793              || bset SATD
  000237FD  EDCD9F0174        mov     dbl(*AR6(#174h)), XAR1
  00023802  4692              bclr    SATD
  00023804  3500              || neg AC0
  00023806  E60200            mov     #0, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00023809  11050B            || sfts AC0, #11
  0002380C  E60401            mov     #1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002380F  4504              || mov hi(AC0), T0
  00023811  6C026282          call    sub_26282  ; XREF OUT: 0x00026282:sub_26282
  00023815  A4ED00AA          mov     *AR7(#0AAh), T0
  00023819  A5ED00AB          mov     *AR7(#0ABh), T1
  0002381D  A9BD              mov     *(AR5+T0B), AR1
  0002381F  ABED00E5          mov     *AR7(#0E5h), AR3
  00023823  EDCDAF0176        mov     dbl(*AR6(#176h)), XAR2
  00023828  EC208E            amar    AR0, XAR0  ; XREF OUT: 0x00000020:MMR_AR0
  0002382B  08F993            call    sub_231C1  ; XREF OUT: 0x000231C1:sub_231C1
  0002382E  A9CD016D          mov     *AR6(#16Dh), AR1
  00023832  043929            bcc     loc_2385E, AR1 <= #0  ; XREF OUT: 0x0002385E:loc_2385E
  00023835  A91A              mov     AC1G, AR1  ; XREF OUT: 0x0000001A:MMR_AC1G
  00023837  A4BD              mov     *(AR5+T0B), T0
  00023839  A5ED00E5          mov     *AR7(#0E5h), T1
  0002383D  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002383F  EC208E            amar    AR0, XAR0  ; XREF OUT: 0x00000020:MMR_AR0
  00023842  EC10AE            amar    AC0L, XAR2  ; XREF OUT: 0x00000010:MMR_AC0L
  00023845  A9CD016D          mov     *AR6(#16Dh), AR1
  00023849  C702              mov     T3, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002384B  C904              mov     AR1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002384D  EDCDBF0176        mov     dbl(*AR6(#176h)), XAR3
  00023852  ED1408            mov     dbl(AC0G), AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  00023855  AC18              mov     AC1H, AR4  ; XREF OUT: 0x00000018:MMR_AC1H
  00023857  EC129E            amar    AC0H, XAR1  ; XREF OUT: 0x00000012:MMR_AC0H
  0002385A  6C0265EF          call    sub_265EF  ; XREF OUT: 0x000265EF:sub_265EF
loc_2385E:
  ; XREF IN: 0x00023795(Code_Near_Jump), 0x00023832(Code_Near_Jump)
  0002385E  A9CD016D          mov     *AR6(#16Dh), AR1
  00023862  EDCD8F0164        mov     dbl(*AR6(#164h)), XAR0
  00023867  A4CD016C          mov     *AR6(#16Ch), T0
  0002386B  A50E              mov     ST1, T1  ; XREF OUT: 0x0000000E
  0002386D  5390              || mov AR1, hi(AC0)
  0002386F  ED1C04            sub     AC0, dbl(T3), AC0  ; XREF OUT: 0x0000001C:word_1C
  00023872  EBED0800A8        mov     AC0, dbl(*AR7(#0A8h))
  00023877  EB1C08            mov     AC0, dbl(T3)  ; XREF OUT: 0x0000001C:word_1C
  0002387A  EC209E            amar    AR0, XAR1  ; XREF OUT: 0x00000020:MMR_AR0
  0002387D  237A              || mov T3, AR2
  0002387F  6C02650F          call    sub_2650F  ; XREF OUT: 0x0002650F:sub_2650F
  00023883  EC20BE            amar    AR0, XAR3  ; XREF OUT: 0x00000020:MMR_AR0
  00023886  2371              || mov T3, AC1
  00023888  90B0              mov     XAR3, AC0
  0002388A  7600A848          mov     #0A8h, T0
  0002388E  5110              || sftl AC1, #1
  00023890  ECE18E            amar    *AR7, XAR0
  00023893  2510              || add AC1, AC0
  00023895  9009              mov     AC0, XAR1
  00023897  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  0002389B  A9CD0167          mov     *AR6(#167h), AR1
  0002389F  DACD990166        or      *AR6(#166h), AR1, AR1
  000238A4  9689              xccpart AR1 == #0
  000238A6  E6ED0000AB        mov     #0, *AR7(#0ABh)
  000238AB  20                nop
  000238AC  9689              xccpart AR1 == #0
  000238AE  E6ED0000AA        mov     #0, *AR7(#0AAh)
  000238B3  04091B            bcc     loc_238D1, AR1 == #0  ; XREF OUT: 0x000238D1:loc_238D1
  000238B6  ECE1AE            amar    *AR7, XAR2
  000238B9  A4CD016A          mov     *AR6(#16Ah), T0
  000238BD  A5CD016B          mov     *AR6(#16Bh), T1
  000238C1  A812              mov     AC0H, AR0  ; XREF OUT: 0x00000012:MMR_AC0H
  000238C3  A910              mov     AC0L, AR1  ; XREF OUT: 0x00000010:MMR_AC0L
  000238C5  B44F00AB          amar    *+AR2(#0ABh)
  000238C9  6C023F6F          call    sub_23F6F  ; XREF OUT: 0x00023F6F:sub_23F6F
  000238CD  C4ED00AA          mov     T0, *AR7(#0AAh)
loc_238D1:
  ; XREF IN: 0x000238B3(Code_Near_Jump)
  000238D1  F79A017898        add     #178h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  000238D6  50E4              popboth XAR6
  000238D8  50F4              popboth XAR7
  000238DA  50D4              popboth XAR5
  000238DC  3A76              pop     T3, T2
  000238DE  4804              ret
