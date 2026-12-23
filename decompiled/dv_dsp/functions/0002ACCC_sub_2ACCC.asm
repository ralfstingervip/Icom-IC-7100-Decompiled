; ============================================================================
; Function: sub_2ACCC
; Address:  0x0002ACCC - 0x0002AD9C (size=208 bytes, chunks=1)
; Callers (1):
;   <- 0x00027CD0 (sub_27C6E) [Code_Near_Call]
; ============================================================================

sub_2ACCC:
  ; XREF IN: 0x00027CD0(Code_Near_Call)
  0002ACCC  5066              psh     T2
  0002ACCE  50D5              pshboth XAR5
  0002ACD0  50F5              pshboth XAR7
  0002ACD2  4EE0              aadd    #-20h, SP
  0002ACD4  EC0DDE001F        amar    *AR0(#1Fh), XAR5
  0002ACD9  9049              mov     XSP, XAR1
  0002ACDB  AA01              mov     *AR0, AR2
  0002ACDD  EC00CE            amar    IER0, XAR4  ; XREF OUT: 0x00000000:MMR_IER0
  0002ACE0  908F              mov     XAR0, XAR7
  0002ACE2  444A              sfts    AR2, #-1
  0002ACE4  7B001199          add     #11h, AR1
  0002ACE8  CA81              mov     AR2, *AR4
  0002ACEA  411F              || add #1, AR7
  0002ACEC  909B              mov     XAR1, XAR3
  0002ACEE  90CA              mov     XAR4, XAR2
  0002ACF0  1700E9            || mov #0Eh, BRC0
  0002ACF3  46A3              bset    M40
  0002ACF5  76FFEF48          mov     #-11h, T0
  0002ACF9  4A89              rptblocal loc_2AD06  ; XREF OUT: 0x0002AD06:loc_2AD06
  0002ACFB  411A              || add #1, AR2
  0002ACFD  81A380            add     *AR5, *AR7, AC0
  0002AD00  E74300            mov     AC0 << T0, *AR2+
  0002AD03  81E6A4            sub     *AR7+, *AR5-, AC0
loc_2AD06:
  ; XREF IN: 0x0002ACF9(Data_Informational)
  0002AD06  E76300            mov     AC0 << T0, *AR3+
  0002AD09  90CB              mov     XAR4, XAR3
  0002AD0B  AA0D0010          mov     *AR0(#10h), AR2
  0002AD0F  444A              sfts    AR2, #-1
  0002AD11  CA8D0010          mov     AR2, *AR4(#10h)
  0002AD15  4C10              rpt     #10h
  0002AD17  3D00              || mov #0, AC0
  0002AD19  D66300            add     *AR3+, AC0
  0002AD1C  1600E9            mov     #0Eh, BRC0
  0002AD1F  E61300            mov     #0, *AR0(short(#1))
  0002AD22  11053D            || sfts AC0, #-3
  0002AD25  C001              mov     AC0, *AR0
  0002AD27  3D15              || mov #1, T1
  0002AD29  160204            mov     #20h, BK03
  0002AD2C  4625              bset    AR2LC
  0002AD2E  4635              bset    AR3LC
  0002AD30  EC31AE00CB7F      amar    *(#word_196FE), XAR2  ; XREF OUT: 0x000196FE:word_196FE
  0002AD36  EC31BE00CB7F      amar    *(#word_196FE), XAR3  ; XREF OUT: 0x000196FE:word_196FE
  0002AD3C  DC243298          mov     mmap(@AR2), BSA23  ; XREF OUT: 0x00000024:MMR_AR2
  0002AD40  EC00CE            amar    IER0, XAR4  ; XREF OUT: 0x00000000:MMR_IER0
  0002AD43  EC00DE            amar    IER0, XAR5  ; XREF OUT: 0x00000000:MMR_IER0
  0002AD46  1411D4            aadd    #11h, AR5
  0002AD49  1600EA            mov     #0Eh, BRC1
  0002AD4C  90D9              mov     XAR5, XAR1
  0002AD4E  B40F0002          amar    *+AR0(#2)
  0002AD52  3C96              mov     #9, T2
  0002AD54  76FFEE48          mov     #-12h, T0
  0002AD58  0E002D            rptb    loc_2AD88  ; XREF OUT: 0x0002AD88:loc_2AD88
  0002AD5B  3C01              mov     #0, AC1
  0002AD5D  236B              || mov T2, AR3
  0002AD5F  F9830D08          mov     *AR4+ << #13, AC0
  0002AD63  235A              || mov T1, AR2
  0002AD65  86854200          mpym    *AR4+, *(AR2+T1), AC2
  0002AD69  4A8B              rptblocal loc_2AD79  ; XREF OUT: 0x0002AD79:loc_2AD79
  0002AD6B  11233E            || add AC2 >> #2, AC0
  0002AD6E  86854200          mpym    *AR4+, *(AR2+T1), AC2
  0002AD72  10233E            add     AC2 >> #2, AC0
  0002AD75  86A5C200          mpym    *AR5+, *(AR3+T1), AC2
loc_2AD79:
  ; XREF IN: 0x0002AD69(Data_Informational)
  0002AD79  10633E            add     AC2 >> #2, AC1
  0002AD7C  909D              mov     XAR1, XAR5
  0002AD7E  BC03              mov     hi(AC0), *AR0+
  0002AD80  4115              || add #1, T1
  0002AD82  EC00CE            amar    IER0, XAR4  ; XREF OUT: 0x00000000:MMR_IER0
  0002AD85  1700EA            || mov #0Eh, BRC1
loc_2AD88:
  ; XREF IN: 0x0002AD58(Data_Informational)
  0002AD88  BD03              mov     hi(AC1), *AR0+
  0002AD8A  4116              || add #1, T2
  0002AD8C  4624              bclr    AR2LC
  0002AD8E  4634              bclr    AR3LC
  0002AD90  46A2              bclr    M40
  0002AD92  4E20              aadd    #20h, SP
  0002AD94  50F4              popboth XAR7
  0002AD96  50D4              popboth XAR5
  0002AD98  5062              pop     T2
  0002AD9A  4804              ret
