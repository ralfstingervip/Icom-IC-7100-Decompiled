; ============================================================================
; Function: sub_24241
; Address:  0x00024241 - 0x000243B8 (size=375 bytes, chunks=1)
; Callers (1):
;   <- 0x0002445A (sub_243B8) [Code_Near_Call]
; Callees (4):
;   -> 0x000241A1 (sub_241A1) [Code_Near_Call]
;   -> 0x000241D2 (sub_241D2) [Code_Near_Call]
;   -> 0x00023F6F (sub_23F6F) [Code_Near_Call]
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_24241:
  ; XREF IN: 0x0002445A(Code_Near_Call)
  00024241  3876              psh     T3, T2
  00024243  50D5              pshboth XAR5
  00024245  50F5              pshboth XAR7
  00024247  4EFD              aadd    #-3, SP
  00024249  2246              mov     T0, T2
  0002424B  3C1D              mov     #1, AR5
  0002424D  9ED6              xccpart T2 >= #0
  0002424F  C504              mov     T1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024251  EC01FE            amar    *AR0, XAR7
  00024254  6556              bcc     loc_24260, T2 >= #0  ; XREF OUT: 0x00024260:loc_24260
  00024256  5260              mov     T2, hi(AC0)
  00024258  4793              || bset SATD
  0002425A  3400              neg     AC0
  0002425C  4406              mov     hi(AC0), T2
  0002425E  3E1D              mov     #-1, AR5
loc_24260:
  ; XREF IN: 0x00024254(Code_Near_Jump)
  00024260  A504              mov     ST0_55, T1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024262  4792              || bclr SATD
  00024264  764D4188          mov     #4D41h, AR0
  00024268  2264              mov     T2, T0
  0002426A  3D29              || mov #2, AR1
  0002426C  08FF32            call    sub_241A1  ; XREF OUT: 0x000241A1:sub_241A1
  0002426F  041470            bcc     loc_242E2, T0 != #0  ; XREF OUT: 0x000242E2:loc_242E2
  00024272  A504              mov     ST0_55, T1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024274  766A0A88          mov     #6A0Ah, AR0
  00024278  2264              mov     T2, T0
  0002427A  3F19              || mov #-1, AR1
  0002427C  08FF22            call    sub_241A1  ; XREF OUT: 0x000241A1:sub_241A1
  0002427F  04045A            bcc     loc_242DC, T0 == #0  ; XREF OUT: 0x000242DC:loc_242DC
  00024282  904A              mov     XSP, XAR2
  00024284  B44F0000          amar    *+AR2(#0)
  00024288  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002428A  3D15              || mov #1, T1
  0002428C  76400048          mov     #4000h, T0
  00024290  2368              || mov T2, AR0
  00024292  08FF3D            call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00024295  EC02AE            amar    IFR0, XAR2  ; XREF OUT: 0x00000002:MMR_IFR0
  00024298  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002429A  3D15              || mov #1, T1
  0002429C  76400048          mov     #4000h, T0
  000242A0  2347              || mov T0, T3
  000242A2  2268              mov     T2, AR0
  000242A4  08FCC8            call    sub_23F6F  ; XREF OUT: 0x00023F6F:sub_23F6F
  000242A7  5240              mov     T0, hi(AC0)
  000242A9  042010            bcc     loc_242BC, AC0 < #0  ; XREF OUT: 0x000242BC:loc_242BC
  000242AC  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000242AF  A800              mov     IER0, AR0  ; XREF OUT: 0x00000000:MMR_IER0
  000242B1  A402              mov     IFR0, T0  ; XREF OUT: 0x00000002:MMR_IFR0
  000242B3  2375              || mov T3, T1
  000242B5  08FE9A            call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  000242B8  4A1C              b       loc_242D8  ; XREF OUT: 0x000242D8:loc_242D8
  000242BA  2346              || mov T0, T2
loc_242BC:
  ; XREF IN: 0x000242A9(Code_Near_Jump)
  000242BC  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000242BF  A800              mov     IER0, AR0  ; XREF OUT: 0x00000000:MMR_IER0
  000242C1  4793              || bset SATD
  000242C3  A402              mov     IFR0, T0  ; XREF OUT: 0x00000002:MMR_IFR0
  000242C5  2375              || mov T3, T1
  000242C7  4692              bclr    SATD
  000242C9  3500              || neg AC0
  000242CB  08FE84            call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  000242CE  2246              mov     T0, T2
  000242D0  5260              mov     T2, hi(AC0)
  000242D2  4793              || bset SATD
  000242D4  3400              neg     AC0
  000242D6  4406              mov     hi(AC0), T2
loc_242D8:
  ; XREF IN: 0x000242B8(Code_Near_Jump)
  000242D8  4A22              b       loc_242FE  ; XREF OUT: 0x000242FE:loc_242FE
  000242DA  3F1A              || mov #-1, AR2
loc_242DC:
  ; XREF IN: 0x0002427F(Code_Near_Jump)
  000242DC  3C0B              mov     #0, AR3
  000242DE  4A20              b       loc_24302  ; XREF OUT: 0x00024302:loc_24302
  000242E0  3F1A              || mov #-1, AR2
loc_242E2:
  ; XREF IN: 0x0002426F(Code_Near_Jump)
  000242E2  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000242E5  A804              mov     ST0_55, AR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000242E7  3D14              || mov #1, T0
  000242E9  7A40000A          mov     #4000h << #16, AC0
  000242ED  2365              || mov T2, T1
  000242EF  08FE60            call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  000242F2  2246              mov     T0, T2
  000242F4  5260              mov     T2, hi(AC0)
  000242F6  4793              || bset SATD
  000242F8  3400              neg     AC0
  000242FA  4406              mov     hi(AC0), T2
  000242FC  3C0A              mov     #0, AR2
loc_242FE:
  ; XREF IN: 0x000242D8(Code_Near_Jump)
  000242FE  766488B8          mov     #6488h, AR3
loc_24302:
  ; XREF IN: 0x000242DE(Code_Near_Jump)
  00024302  4692              bclr    SATD
  00024304  4663              bset    FRCT
  00024306  5360              || mov T2, hi(AC0)
  00024308  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002430A  5908              || mpy T2, AC0
  0002430C  5090              sftl    AR1, #1
  0002430E  3D07              || mov #0, T3
  00024310  100930            mant    AC0, AC0
  00024313  9F90              xccpart AC0 != #0
  00024315  2479              add     T3, AR1
  00024317  76B6DB18          mov     #-4925h, AC1
  0002431B  4504              || mov hi(AC0), T0
  0002431D  7C000179          sub     #1, AR1, T3
  00024321  5340              || mov T0, hi(AC0)
  00024323  7971C700          mpyk    #71C7h, AC0
  00024327  5C0D              sfts    AC0, T3
  00024329  101310            add     AC1 << #16, AC0
  0002432C  3D05              || mov #0, T1
  0002432E  100910            mant    AC0, AC0
  00024331  9F90              xccpart AC0 != #0
  00024333  5800              mpy     T0, AC0
  00024335  2397              || mov AR1, T3
  00024337  76666618          mov     #6666h, AC1
  0002433B  2557              || add T1, T3
  0002433D  5C0D              sfts    AC0, T3
  0002433F  101310            add     AC1 << #16, AC0
  00024342  3D05              || mov #0, T1
  00024344  100910            mant    AC0, AC0
  00024347  9F90              xccpart AC0 != #0
  00024349  76AAAB18          mov     #-5555h, AC1
  0002434D  2397              || mov AR1, T3
  0002434F  2457              add     T1, T3
  00024351  4217              sub     #1, T3
  00024353  5900              || mpy T0, AC0
  00024355  5C0D              sfts    AC0, T3
  00024357  101310            add     AC1 << #16, AC0
  0002435A  3D07              || mov #0, T3
  0002435C  100930            mant    AC0, AC0
  0002435F  9F90              xccpart AC0 != #0
  00024361  5800              mpy     T0, AC0
  00024363  3D04              || mov #0, T0
  00024365  2295              mov     AR1, T1
  00024367  100900            mant    AC0, AC0
  0002436A  9F90              xccpart AC0 != #0
  0002436C  2475              add     T3, T1
  0002436E  2445              add     T0, T1
  00024370  4215              sub     #1, T1
  00024372  5808              mpy     T2, AC0
  00024374  5C45              sfts    AC0, T1, AC1
  00024376  A504              mov     ST0_55, T1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024378  2360              || mov T2, AC0
  0002437A  4215              sub     #1, T1
  0002437C  104310            add     AC0 << #16, AC1
  0002437F  22A5              mov     AR2, T1
  00024381  5D15              || sfts AC1, T1, AC0
  00024383  52B1              mov     AR3, hi(AC1)
  00024385  5A14              add     AC1 << T1, AC0
  00024387  3D05              || mov #0, T1
  00024389  100910            mant    AC0, AC0
  0002438C  9F90              xccpart AC0 != #0
  0002438E  3C19              mov     #1, AR1
  00024390  450A              || mov hi(AC0), AR2
  00024392  2459              add     T1, AR1
  00024394  4404              mov     hi(AC0), T0
  00024396  670A              bcc     loc_243A6, AR2 == #0  ; XREF OUT: 0x000243A6:loc_243A6
  00024398  675D              bcc     loc_243A8, AR5 >= #0  ; XREF OUT: 0x000243A8:loc_243A8
  0002439A  4404              mov     hi(AC0), T0
  0002439C  5240              mov     T0, hi(AC0)
  0002439E  4793              || bset SATD
  000243A0  3400              neg     AC0
  000243A2  4A02              b       loc_243A8  ; XREF OUT: 0x000243A8:loc_243A8
  000243A4  4504              || mov hi(AC0), T0
loc_243A6:
  ; XREF IN: 0x00024396(Code_Near_Jump)
  000243A6  3C09              mov     #0, AR1
loc_243A8:
  ; XREF IN: 0x00024398(Code_Near_Jump), 0x000243A2(Code_Near_Jump)
  000243A8  4662              bclr    FRCT
  000243AA  C9E1              mov     AR1, *AR7
  000243AC  4792              || bclr SATD
  000243AE  4E03              aadd    #3, SP
  000243B0  50F4              popboth XAR7
  000243B2  50D4              popboth XAR5
  000243B4  3A76              pop     T3, T2
  000243B6  4804              ret
