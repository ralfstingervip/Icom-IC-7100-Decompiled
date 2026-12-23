; ============================================================================
; Function: sub_28FF2
; Address:  0x00028FF2 - 0x000291D3 (size=481 bytes, chunks=1)
; Callers (1):
;   <- 0x00027085 (sub_26FE2) [Code_Near_Call]
; Callees (5):
;   -> 0x00026DB0 (sub_26DB0) [Code_Near_Call]
;   -> 0x00024059 (sub_24059) [Code_Near_Call]
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x00026E50 (sub_26E50) [Code_Near_Call]
;   -> 0x0002835D (sub_2835D) [Code_Near_Call]
; ============================================================================

sub_28FF2:
  ; XREF IN: 0x00027085(Code_Near_Call)
  00028FF2  3876              psh     T3, T2
  00028FF4  50D5              pshboth XAR5
  00028FF6  50E5              pshboth XAR6
  00028FF8  EC41DE            amar    *AR2, XAR5
  00028FFB  51F5              || pshboth XAR7
  00028FFD  4EEA              aadd    #-16h, SP
  00028FFF  EB0C95            mov     XAR1, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00029002  F0A10002          cmp     *AR5 == #2, TC1
  00029006  EB1085            mov     XAR0, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00029009  3D09              || mov #0, AR1
  0002900B  3C19              mov     #1, AR1
  0002900D  9EE4              xccpart TC1
  0002900F  C914              mov     AR1, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  00029011  C408              mov     T0, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00029013  2349              || mov T0, AR1
  00029015  ECA18E            amar    *AR5, XAR0
  00029018  4549              || sfts AR1, #-1
  0002901A  C916              mov     AR1, AC1L  ; XREF OUT: 0x00000016:MMR_AC1L
  0002901C  C506              mov     T1, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002901E  23B6              || mov AR3, T2
  00029020  EDAD9F0040        mov     dbl(*AR5(#40h)), XAR1
  00029025  8AB5              mov     *AR5(short(#2)), T0
  00029027  841C08            || aadd #8, AR0
  0002902A  6C026DB0          call    sub_26DB0  ; XREF OUT: 0x00026DB0:sub_26DB0
  0002902E  A914              mov     AC0G, AR1  ; XREF OUT: 0x00000014:MMR_AC0G
  00029030  C418              mov     T0, AC1H  ; XREF OUT: 0x00000018:MMR_AC1H
  00029032  04191A            bcc     loc_2904F, AR1 != #0  ; XREF OUT: 0x0002904F:loc_2904F
  00029035  D3B506            mpym    *AR5(short(#2)), T2, AC0
  00029038  7A86B60A          mov     #-794Ah << #16, AC0
  0002903C  2305              || mov AC0, T1
  0002903E  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029041  110700            || sftl AC0, #0
  00029044  E60411            mov     #11h, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029047  5904              || mpy T1, AC0
  00029049  6C024059          call    sub_24059  ; XREF OUT: 0x00024059:sub_24059
  0002904D  4A2B              b       loc_2907A  ; XREF OUT: 0x0002907A:loc_2907A
loc_2904F:
  ; XREF IN: 0x00029032(Code_Near_Jump)
  0002904F  7A86B60A          mov     #-794Ah << #16, AC0
  00029053  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029056  E60411            mov     #11h, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029059  110700            || sftl AC0, #0
  0002905C  D3B500            mpym    *AR5(short(#2)), AC0
  0002905F  6C024059          call    sub_24059  ; XREF OUT: 0x00024059:sub_24059
  00029063  ED0CBF            mov     dbl(ST0), XAR3  ; XREF OUT: 0x0000000C:dword_C
  00029066  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029068  7AAFF40A          mov     #-500Ch << #16, AC0
  0002906C  4505              || mov hi(AC0), T1
  0002906E  D66199            add     *AR3, AR1
  00029071  4019              add     #1, AR1
  00029073  110700            || sftl AC0, #0
  00029076  C904              mov     AR1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029078  5904              || mpy T1, AC0
loc_2907A:
  ; XREF IN: 0x0002904D(Code_Near_Jump)
  0002907A  A508              mov     ST3_55, T1  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002907C  A918              mov     AC1H, AR1  ; XREF OUT: 0x00000018:MMR_AC1H
  0002907E  4763              || bset FRCT
  00029080  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  00029086  D3BD05            mpym    *AR5(short(#6)), T1, AC0
  00029089  4506              || mov hi(AC0), T2
  0002908B  ED108F            mov     dbl(AC0L), XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  0002908E  D60499            add     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029091  11053C            || sfts AC0, #-4
  00029094  EB1C08            mov     AC0, dbl(T3)  ; XREF OUT: 0x0000001C:word_1C
  00029097  90B0              mov     XAR3, AC0
  00029099  4129              || add #2, AR1
  0002909B  ED1C00            add     dbl(T3), AC0  ; XREF OUT: 0x0000001C:word_1C
  0002909E  C91A              mov     AR1, AC1G  ; XREF OUT: 0x0000001A:MMR_AC1G
  000290A0  11053F            || sfts AC0, #-1
  000290A3  EB2008            mov     AC0, dbl(AR0)  ; XREF OUT: 0x00000020:MMR_AR0
  000290A6  A920              mov     AR0, AR1  ; XREF OUT: 0x00000020:MMR_AR0
  000290A8  C924              mov     AR1, AR2  ; XREF OUT: 0x00000024:MMR_AR2
  000290AA  F9240108          mov     AR2 << #1, AC0  ; XREF OUT: 0x00000024:MMR_AR2
  000290AE  4762              || bclr FRCT
  000290B0  2205              mov     AC0, T1
  000290B2  3D04              || mov #0, T0
  000290B4  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  000290B8  3C09              mov     #0, AR1
  000290BA  C926              mov     AR1, AR3  ; XREF OUT: 0x00000026:MMR_AR3
  000290BC  A9B5              mov     *AR5(short(#2)), AR1
  000290BE  EC01FE            amar    *AR0, XAR7
  000290C1  6D3900AF          bcc     loc_29174, AR1 <= #0  ; XREF OUT: 0x00029174:loc_29174
  000290C5  3C09              mov     #0, AR1
  000290C7  C928              mov     AR1, AR4  ; XREF OUT: 0x00000028:MMR_AR4
loc_290C9:
  ; XREF IN: 0x00029170(Code_Near_Jump)
  000290C9  ED2008            mov     dbl(AR0), AC0  ; XREF OUT: 0x00000020:MMR_AR0
  000290CC  A924              mov     AR2, AR1  ; XREF OUT: 0x00000024:MMR_AR2
  000290CE  A428              mov     AR4, T0  ; XREF OUT: 0x00000028:MMR_AR4
  000290D0  ED1C00            add     dbl(T3), AC0  ; XREF OUT: 0x0000001C:word_1C
  000290D3  EDADBF0040        mov     dbl(*AR5(#40h)), XAR3
  000290D8  EB2008            mov     AC0, dbl(AR0)  ; XREF OUT: 0x00000020:MMR_AR0
  000290DB  AA20              mov     AR0, AR2  ; XREF OUT: 0x00000020:MMR_AR0
  000290DD  CA24              mov     AR2, AR2  ; XREF OUT: 0x00000024:MMR_AR2
  000290DF  279A              || sub AR1, AR2
  000290E1  CA2A              mov     AR2, AR5  ; XREF OUT: 0x0000002A:MMR_AR5
  000290E3  A96B              mov     *AR3(T0), AR1
  000290E5  041969            bcc     loc_29151, AR1 != #0  ; XREF OUT: 0x00029151:loc_29151
  000290E8  A918              mov     AC1H, AR1  ; XREF OUT: 0x00000018:MMR_AC1H
  000290EA  3497              neg     AR1, T3
  000290EC  2249              mov     T0, AR1
  000290EE  ECA1EE            amar    *AR5, XAR6
  000290F1  8A14E91890        mov     AC0G, AR1  ; XREF OUT: 0x00000014:MMR_AC0G
  000290F6  1408E4            aadd    #8, AR6
  000290F9  04191F            bcc     loc_2911B, AR1 != #0  ; XREF OUT: 0x0002911B:loc_2911B
  000290FC  EC028E            amar    IFR0, XAR0  ; XREF OUT: 0x00000002:MMR_IFR0
  000290FF  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00029102  A42A              mov     AR5, T0  ; XREF OUT: 0x0000002A:MMR_AR5
  00029104  ECE1AE            amar    *AR7, XAR2
  00029107  6C026E50          call    sub_26E50  ; XREF OUT: 0x00026E50:sub_26E50
  0002910B  20                nop
  0002910C  20                nop
  0002910D  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002910F  4763              || bset FRCT
  00029111  D30206            mpym    IFR0, T2, AC0  ; XREF OUT: 0x00000002:MMR_IFR0
  00029114  D60099            add     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00029117  BC02              mov     hi(AC0), IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00029119  4A04              b       loc_2911F  ; XREF OUT: 0x0002911F:loc_2911F
loc_2911B:
  ; XREF IN: 0x000290F9(Code_Near_Jump)
  0002911B  C602              mov     T2, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002911D  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
loc_2911F:
  ; XREF IN: 0x00029119(Code_Near_Jump)
  0002911F  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00029121  A502              mov     IFR0, T1  ; XREF OUT: 0x00000002:MMR_IFR0
  00029123  A918              mov     AC1H, AR1  ; XREF OUT: 0x00000018:MMR_AC1H
  00029125  AB1A              mov     AC1G, AR3  ; XREF OUT: 0x0000001A:MMR_AC1G
  00029127  4763              || bset FRCT
  00029129  D3C105            mpym    *AR6, T1, AC0
  0002912C  D600A9            add     IER0, AR1, AR2  ; XREF OUT: 0x00000000:MMR_IER0
  0002912F  ECE18E            amar    *AR7, XAR0
  00029132  5D0D              || sfts AC0, T3
  00029134  CA00              mov     AR2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00029136  4505              || mov hi(AC0), T1
  00029138  F92A0108          mov     AR5 << #1, AC0  ; XREF OUT: 0x0000002A:MMR_AR5
  0002913C  4762              || bclr FRCT
  0002913E  ECE19E            amar    *AR7, XAR1
  00029141  2307              || mov AC0, T3
  00029143  C502              mov     T1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00029145  2374              || mov T3, T0
  00029147  6C02835D          call    sub_2835D  ; XREF OUT: 0x0002835D:sub_2835D
  0002914B  F7260001          add     #1, AR3  ; XREF OUT: 0x00000026:MMR_AR3
  0002914F  4A11              b       loc_29162  ; XREF OUT: 0x00029162:loc_29162
loc_29151:
  ; XREF IN: 0x000290E5(Code_Near_Jump)
  00029151  F92A0108          mov     AR5 << #1, AC0  ; XREF OUT: 0x0000002A:MMR_AR5
  00029155  3C04              mov     #0, T0
  00029157  2307              || mov AC0, T3
  00029159  ECE18E            amar    *AR7, XAR0
  0002915C  2375              || mov T3, T1
  0002915E  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
loc_29162:
  ; XREF IN: 0x0002914F(Code_Near_Jump)
  00029162  F7280001          add     #1, AR4  ; XREF OUT: 0x00000028:MMR_AR4
  00029166  AAB5              mov     *AR5(short(#2)), AR2
  00029168  A928              mov     AR4, AR1  ; XREF OUT: 0x00000028:MMR_AR4
  0002916A  1294A0            cmp     AR1 < AR2, TC1
  0002916D  1470F0            aadd    T3, AR7
  00029170  6D64FF55          bcc     loc_290C9, TC1  ; XREF OUT: 0x000290C9:loc_290C9
loc_29174:
  ; XREF IN: 0x000290C1(Code_Near_Jump)
  00029174  A916              mov     AC1L, AR1  ; XREF OUT: 0x00000016:MMR_AC1L
  00029176  D72499            sub     AR2, AR1  ; XREF OUT: 0x00000024:MMR_AR2
  00029179  A02298            mov     mmap(@AR1), AC0  ; XREF OUT: 0x00000022:MMR_AR1
  0002917C  ED108F            mov     dbl(AC0L), XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  0002917F  A916              mov     AC1L, AR1  ; XREF OUT: 0x00000016:MMR_AC1L
  00029181  7C007999          sub     #79h, AR1
  00029185  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00029187  2F90              || max AR1, AC0
  00029189  4450              sfts    AC0, #1
  0002918B  2205              mov     AC0, T1
  0002918D  149080            aadd    AR1, AR0
  00029190  2359              || mov T1, AR1
  00029192  149082            asub    AR1, AR0
  00029195  3D04              || mov #0, T0
  00029197  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  0002919B  20                nop
  0002919C  20                nop
  0002919D  B008              mov     ST3_55 << #16, AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002919F  4763              || bset FRCT
  000291A1  D30600            mpym    ST1_55, AC0  ; XREF OUT: 0x00000006:MMR_ST1_55
  000291A4  10453C            sfts    AC0, #-4, AC1
  000291A7  101530            sfts    AC1, #-16, AC0
  000291AA  ED108F            mov     dbl(AC0L), XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  000291AD  4662              bclr    FRCT
  000291AF  4550              || sfts AC0, #1
  000291B1  2205              mov     AC0, T1
  000291B3  3D04              || mov #0, T0
  000291B5  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  000291B9  ED0CBF            mov     dbl(ST0), XAR3  ; XREF OUT: 0x0000000C:dword_C
  000291BC  A91A              mov     AC1G, AR1  ; XREF OUT: 0x0000001A:MMR_AC1G
  000291BE  D6AD990042        add     *AR5(#42h), AR1
  000291C3  A426              mov     AR3, T0  ; XREF OUT: 0x00000026:MMR_AR3
  000291C5  C961              mov     AR1, *AR3
  000291C7  4E16              aadd    #16h, SP
  000291C9  50F4              popboth XAR7
  000291CB  50E4              popboth XAR6
  000291CD  50D4              popboth XAR5
  000291CF  3A76              pop     T3, T2
  000291D1  4804              ret
