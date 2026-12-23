; ============================================================================
; Function: sub_258FD
; Address:  0x000258FD - 0x00025A05 (size=264 bytes, chunks=1)
; Callers (1):
;   <- 0x00023D66 (sub_23CEF) [Code_Near_Call]
; Callees (3):
;   -> 0x00025824 (sub_25824) [Code_Near_Call]
;   -> 0x00025629 (sub_25629) [Code_Near_Call]
;   -> 0x000255A7 (sub_255A7) [Code_Near_Call]
; ============================================================================

sub_258FD:
  ; XREF IN: 0x00023D66(Code_Near_Call)
  000258FD  3876              psh     T3, T2
  000258FF  50D5              pshboth XAR5
  00025901  50E5              pshboth XAR6
  00025903  50F5              pshboth XAR7
  00025905  4EE6              aadd    #-1Ah, SP
  00025907  EB0485            mov     XAR0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002590A  C424              mov     T0, AR2  ; XREF OUT: 0x00000024:MMR_AR2
  0002590C  90AE              mov     XAR2, XAR6
  0002590E  EC0DAE0020        amar    *AR0(#20h), XAR2
  00025913  EC0DBE0048        amar    *AR0(#48h), XAR3
  00025918  909D              mov     XAR1, XAR5
  0002591A  EC0DCE0054        amar    *AR0(#54h), XAR4
  0002591F  160029            mov     #2, BRC0
  00025922  0E0025            rptb    loc_2594A  ; XREF OUT: 0x0002594A:loc_2594A
  00025925  EC418E            amar    *AR2, XAR0
  00025928  EC4D9EFFF0        amar    *AR2(#-10h), XAR1
  0002592D  4C07              rpt     #7
  0002592F  802414            mov     *AR1+, *AR0+
  00025932  EC618E            amar    *AR3, XAR0
  00025935  EC6D9EFFF0        amar    *AR3(#-10h), XAR1
  0002593A  4C07              rpt     #7
  0002593C  802414            mov     *AR1+, *AR0+
  0002593F  EC8D9EFFFE        amar    *AR4(#-2), XAR1
  00025944  1408A6            asub    #8, AR2
  00025947  1408B6            asub    #8, AR3
loc_2594A:
  ; XREF IN: 0x00025922(Data_Informational)
  0002594A  802224            mov     *AR1, *AR4-
  0002594D  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00025950  5341              || mov T0, hi(AC1)
  00025952  EB10B5            mov     XAR3, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00025955  8E08BB14B528      mov     XAR3, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002595B  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  0002595E  101535            sfts    AC1, #-11, AC0
  00025961  7A000100          add     #1 << #16, AC0
  00025965  EC14FE            amar    AC0G, XAR7  ; XREF OUT: 0x00000014:MMR_AC0G
  00025968  BC26              mov     hi(AC0), AR3  ; XREF OUT: 0x00000026:MMR_AR3
  0002596A  3C06              mov     #0, T2
  0002596C  111534            || sfts AC1, #-12, AC0
  0002596F  7A000100          add     #1 << #16, AC0
  00025973  BC28              mov     hi(AC0), AR4  ; XREF OUT: 0x00000028:MMR_AR4
  00025975  3D87              || mov #8, T3
loc_25977:
  ; XREF IN: 0x000259C3(Code_Near_Jump)
  00025977  A928              mov     AR4, AR1  ; XREF OUT: 0x00000028:MMR_AR4
  00025979  EC2CBE            amar    AR6, XAR3  ; XREF OUT: 0x0000002C:MMR_AR6
  0002597C  EC2AAE            amar    AR5, XAR2  ; XREF OUT: 0x0000002A:MMR_AR5
  0002597F  EC2E8E            amar    AR7, XAR0  ; XREF OUT: 0x0000002E:MMR_AR7
  00025982  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00025984  A424              mov     AR2, T0  ; XREF OUT: 0x00000024:MMR_AR2
  00025986  A526              mov     AR3, T1  ; XREF OUT: 0x00000026:MMR_AR3
  00025988  ECA1CE            amar    *AR5, XAR4
  0002598B  EC309E            amar    SP, XAR1  ; XREF OUT: 0x00000030:word_30
  0002598E  08FE93            call    sub_25824  ; XREF OUT: 0x00025824:sub_25824
  00025991  ED0CBF            mov     dbl(ST0), XAR3  ; XREF OUT: 0x0000000C:dword_C
  00025994  A82A              mov     AR5, AR0  ; XREF OUT: 0x0000002A:MMR_AR5
  00025996  A530              mov     SP, T1  ; XREF OUT: 0x00000030:word_30
  00025998  C863              mov     AR0, *AR3+
  0002599A  A92C              mov     AR6, AR1  ; XREF OUT: 0x0000002C:MMR_AR6
  0002599C  D6C349            add     *AR6+, AR1, T0
  0002599F  C4E3              mov     T0, *AR7+
  000259A1  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000259A4  A42E              mov     AR7, T0  ; XREF OUT: 0x0000002E:MMR_AR7
  000259A6  08FC80            call    sub_25629  ; XREF OUT: 0x00025629:sub_25629
  000259A9  ED10BF            mov     dbl(AC0L), XAR3  ; XREF OUT: 0x00000010:MMR_AC0L
  000259AC  76199A98          mov     #199Ah, AR1
  000259B0  C463              mov     T0, *AR3+
  000259B2  134890            || cmp T0 >= AR1, TC1
  000259B5  EB10B5            mov     XAR3, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  000259B8  5160              || sftl T2, #1
  000259BA  1420D4            aadd    #20h, AR5
  000259BD  4317              || sub #1, T3
  000259BF  4016              add     #1, T2
  000259C1  9EF4              xccpart !TC1
  000259C3  0417B1            bcc     loc_25977, T3 != #0  ; XREF OUT: 0x00025977:loc_25977
  000259C6  ED088F            mov     dbl(ST3_55), XAR0  ; XREF OUT: 0x00000008:MMR_ST3_55
  000259C9  ED089F            mov     dbl(ST3_55), XAR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  000259CC  EC14AE            amar    AC0G, XAR2  ; XREF OUT: 0x00000014:MMR_AC0G
  000259CF  3D84              || mov #8, T0
  000259D1  08FBD3            call    sub_255A7  ; XREF OUT: 0x000255A7:sub_255A7
  000259D4  ED04CF            mov     dbl(ST0_55), XAR4  ; XREF OUT: 0x00000004:MMR_ST0_55
  000259D7  ED088F            mov     dbl(ST3_55), XAR0  ; XREF OUT: 0x00000008:MMR_ST3_55
  000259DA  C48D0050          mov     T0, *AR4(#50h)
  000259DE  EC01BE            amar    *AR0, XAR3
  000259E1  A963              mov     *AR3+, AR1
  000259E3  4C07              rpt     #7
  000259E5  3D0A              || mov #0, AR2
  000259E7  A963              mov     *AR3+, AR1
  000259E9  2B9A              || or AR1, AR2
  000259EB  651A              bcc     loc_259F7, AR2 != #0  ; XREF OUT: 0x000259F7:loc_259F7
  000259ED  4C07              rpt     #7
  000259EF  E60301            mov     #1, *AR0+
  000259F2  E68DE20050        mov     #-1Eh, *AR4(#50h)
loc_259F7:
  ; XREF IN: 0x000259EB(Code_Near_Jump)
  000259F7  2264              mov     T2, T0
  000259F9  4E1A              aadd    #1Ah, SP
  000259FB  50F4              popboth XAR7
  000259FD  50E4              popboth XAR6
  000259FF  50D4              popboth XAR5
  00025A01  3A76              pop     T3, T2
  00025A03  4804              ret
