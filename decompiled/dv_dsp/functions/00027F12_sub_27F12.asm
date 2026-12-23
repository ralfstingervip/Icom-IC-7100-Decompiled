; ============================================================================
; Function: sub_27F12
; Address:  0x00027F12 - 0x00027F89 (size=119 bytes, chunks=1)
; Callers (1):
;   <- 0x0002AF6E (sub_2AF19) [Code_Near_Call]
; ============================================================================

sub_27F12:
  ; XREF IN: 0x0002AF6E(Code_Near_Call)
  00027F12  3876              psh     T3, T2
  00027F14  EC41BE            amar    *AR2, XAR3
  00027F17  2346              || mov T0, T2
  00027F19  EC21AE            amar    *AR1, XAR2
  00027F1C  135460            || cmp T1 < T2, TC1
  00027F1F  EC619E            amar    *AR3, XAR1
  00027F22  6764              bcc     loc_27F32, TC1  ; XREF OUT: 0x00027F32:loc_27F32
  00027F24  76600078          mov     #6000h, T3
  00027F28  2354              || mov T1, T0
  00027F2A  76200068          mov     #2000h, T2
  00027F2E  2365              || mov T2, T1
  00027F30  4A0E              b       loc_27F40  ; XREF OUT: 0x00027F40:loc_27F40
loc_27F32:
  ; XREF IN: 0x00027F22(Code_Near_Jump)
  00027F32  EC41BE            amar    *AR2, XAR3
  00027F35  76200078          mov     #2000h, T3
  00027F39  EC21AE            amar    *AR1, XAR2
  00027F3C  76600068          mov     #6000h, T2
loc_27F40:
  ; XREF IN: 0x00027F30(Code_Near_Jump)
  00027F40  224C              mov     T0, AR4
  00027F42  26C5              sub     AR4, T1
  00027F44  EC419E            amar    *AR2, XAR1
  00027F47  B443              amar    *AR2+
  00027F49  EC61CE            amar    *AR3, XAR4
  00027F4C  170809            || mov #80h, BRC0
  00027F4F  4662              bclr    FRCT
  00027F51  B463              amar    *AR3+
  00027F53  0F0025            || rptb loc_27F7B  ; XREF OUT: 0x00027F7B:loc_27F7B
  00027F56  4692              bclr    SATD
  00027F58  D3930E            mpymu   *AR4(short(#1)), T2, AC0
  00027F5B  100531            sfts    AC0, #-15
  00027F5E  4763              || bset FRCT
  00027F60  D48108            macm    *AR4, T2, AC0
  00027F63  4762              || bclr FRCT
  00027F65  D3331F            mpymu   *AR1(short(#1)), T3, AC1
  00027F68  105531            sfts    AC1, #-15
  00027F6B  4763              || bset FRCT
  00027F6D  D4211D            macm    *AR1, T3, AC1
  00027F70  4762              || bclr FRCT
  00027F72  5C55              sfts    AC1, T1
  00027F74  4793              || bset SATD
  00027F76  1402C4            aadd    #2, AR4
  00027F79  2510              || add AC1, AC0
loc_27F7B:
  ; XREF IN: 0x00027F53(Data_Informational)
  00027F7B  8E039B140802      mov     AC0, dbl(*AR0+)
  00027F81  4662              bclr    FRCT
  00027F83  4692              bclr    SATD
  00027F85  3A76              pop     T3, T2
  00027F87  4804              ret
