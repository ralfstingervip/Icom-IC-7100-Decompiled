; ============================================================================
; Function: sub_253D6
; Address:  0x000253D6 - 0x000255A7 (size=465 bytes, chunks=1)
; Callers (1):
;   <- 0x00028C73 (sub_28C0C) [Code_Near_Call]
; Callees (14):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x0002A4E5 (sub_2A4E5) [Code_Near_Call]
;   -> 0x0002A0EB (sub_2A0EB) [Code_Near_Call]
;   -> 0x000261C8 (sub_261C8) [Code_Near_Call]
;   -> 0x00029717 (sub_29717) [Code_Near_Call]
;   -> 0x00025180 (sub_25180) [Code_Near_Call]
;   -> 0x000251BC (sub_251BC) [Code_Near_Call]
;   -> 0x0002A0A7 (sub_2A0A7) [Code_Near_Call]
;   -> 0x0002525B (sub_2525B) [Code_Near_Call]
;   -> 0x000252F0 (sub_252F0) [Code_Near_Call]
;   -> 0x00026FE2 (sub_26FE2) [Code_Near_Call]
;   -> 0x00023560 (sub_23560) [Code_Near_Call]
;   -> 0x0002A2B8 (sub_2A2B8) [Code_Near_Call]
;   -> 0x0002828E (sub_2828E) [Code_Near_Call]
; ============================================================================

sub_253D6:
  ; XREF IN: 0x00028C73(Code_Near_Call)
  000253D6  3876              psh     T3, T2
  000253D8  50D5              pshboth XAR5
  000253DA  50F5              pshboth XAR7
  000253DC  50E5              pshboth XAR6
  000253DE  F79AFEDE98        add     #-122h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  000253E3  EC41FE            amar    *AR2, XAR7
  000253E6  ECE1BE            amar    *AR7, XAR3
  000253E9  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  000253EC  2357              || mov T1, T3
  000253EE  B46F0238          amar    *+AR3(#238h)
  000253F2  EBCD950118        mov     XAR1, dbl(*AR6(#118h))
  000253F7  EBCDB5011A        mov     XAR3, dbl(*AR6(#11Ah))
  000253FC  EC01DE            amar    *AR0, XAR5
  000253FF  2346              || mov T0, T2
  00025401  EDCD9F011A        mov     dbl(*AR6(#11Ah)), XAR1
  00025406  DCED0003BE        btst    #0, *AR7(#3BEh), TC1
  0002540B  EBCD95011C        mov     XAR1, dbl(*AR6(#11Ch))
  00025410  6D6400B8          bcc     loc_254CC, TC1  ; XREF OUT: 0x000254CC:loc_254CC
  00025414  F0A10001          cmp     *AR5 == #1, TC1
  00025418  04641E            bcc     loc_25439, TC1  ; XREF OUT: 0x00025439:loc_25439
  0002541B  76003858          mov     #38h, T1
  0002541F  ECE18E            amar    *AR7, XAR0
  00025422  3D04              || mov #0, T0
  00025424  B40F00B9          amar    *+AR0(#0B9h)
  00025428  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  0002542C  ECA1BE            amar    *AR5, XAR3
  0002542F  1408B4            aadd    #8, AR3
  00025432  EBCDB5011E        mov     XAR3, dbl(*AR6(#11Eh))
  00025437  4A1D              b       loc_25456  ; XREF OUT: 0x00025456:loc_25456
loc_25439:
  ; XREF IN: 0x00025418(Code_Near_Jump)
  00025439  ECA1BE            amar    *AR5, XAR3
  0002543C  ECE18E            amar    *AR7, XAR0
  0002543F  8AB5              mov     *(AR5-T1), T0
  00025441  B41C08            || aadd #8, AR3
  00025444  EBCDB5011E        mov     XAR3, dbl(*AR6(#11Eh))
  00025449  EDCD9F011E        mov     dbl(*AR6(#11Eh)), XAR1
  0002544E  B40F00B9          amar    *+AR0(#0B9h)
  00025452  6C02A4E5          call    sub_2A4E5  ; XREF OUT: 0x0002A4E5:sub_2A4E5
loc_25456:
  ; XREF IN: 0x00025437(Code_Near_Jump)
  00025456  ECA1BE            amar    *AR5, XAR3
  00025459  EDCD8F011E        mov     dbl(*AR6(#11Eh)), XAR0
  0002545E  8AB5              mov     *(AR5-T1), T0
  00025460  B41C42            || aadd #42h, AR3
  00025463  EBCDB50120        mov     XAR3, dbl(*AR6(#120h))
  00025468  EDCD9F0120        mov     dbl(*AR6(#120h)), XAR1
  0002546D  6C02A0EB          call    sub_2A0EB  ; XREF OUT: 0x0002A0EB:sub_2A0EB
  00025471  A9A1              mov     *AR5, AR1
  00025473  3D1A              || mov #1, AR2
  00025475  129CA0            cmp     AR1 != AR2, TC1
  00025478  04643D            bcc     loc_254B8, TC1  ; XREF OUT: 0x000254B8:loc_254B8
  0002547B  ECE1BE            amar    *AR7, XAR3
  0002547E  ECE1AE            amar    *AR7, XAR2
  00025481  A4BD              mov     *(AR5+T0B), T0
  00025483  A5B5              mov     *(AR5-T1), T1
  00025485  EDCD8F011E        mov     dbl(*AR6(#11Eh)), XAR0
  0002548A  EDCD9F0120        mov     dbl(*AR6(#120h)), XAR1
  0002548F  B46F03C2          amar    *+AR3(#3C2h)
  00025493  B44F03C1          amar    *+AR2(#3C1h)
  00025497  6C0261C8          call    sub_261C8  ; XREF OUT: 0x000261C8:sub_261C8
  0002549B  ECE1AE            amar    *AR7, XAR2
  0002549E  A4ED03C1          mov     *AR7(#3C1h), T0
  000254A2  A5ED03C2          mov     *AR7(#3C2h), T1
  000254A6  EDCD9F011A        mov     dbl(*AR6(#11Ah)), XAR1
  000254AB  ECA18E            amar    *AR5, XAR0
  000254AE  B44F0308          amar    *+AR2(#308h)
  000254B2  6C029717          call    sub_29717  ; XREF OUT: 0x00029717:sub_29717
  000254B6  A9A1              mov     *AR5, AR1
loc_254B8:
  ; XREF IN: 0x00025478(Code_Near_Jump)
  000254B8  3C2A              mov     #2, AR2
  000254BA  129CA0            cmp     AR1 != AR2, TC1
  000254BD  66E4              bcc     loc_254CC, TC1  ; XREF OUT: 0x000254CC:loc_254CC
  000254BF  ECE18E            amar    *AR7, XAR0
  000254C2  ECA19E            amar    *AR5, XAR1
  000254C5  B40F027C          amar    *+AR0(#27Ch)
  000254C9  08FCB4            call    sub_25180  ; XREF OUT: 0x00025180:sub_25180
loc_254CC:
  ; XREF IN: 0x00025410(Code_Near_Jump), 0x000254BD(Code_Near_Jump)
  000254CC  EC00BE            amar    IER0, XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  000254CF  ECA18E            amar    *AR5, XAR0
  000254D2  B46F00A8          amar    *+AR3(#0A8h)
  000254D6  EBADB50040        mov     XAR3, dbl(*AR5(#40h))
  000254DB  08FCDE            call    sub_251BC  ; XREF OUT: 0x000251BC:sub_251BC
  000254DE  EDCDBF011C        mov     dbl(*AR6(#11Ch)), XAR3
  000254E3  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  000254E6  B44F00E0          amar    *+AR2(#0E0h)
  000254EA  EDCD8F011C        mov     dbl(*AR6(#11Ch)), XAR0
  000254EF  EB6DA50040        mov     XAR2, dbl(*AR3(#40h))
  000254F4  08FCC5            call    sub_251BC  ; XREF OUT: 0x000251BC:sub_251BC
  000254F7  F0A10003          cmp     *AR5 == #3, TC1
  000254FB  046424            bcc     loc_25522, TC1  ; XREF OUT: 0x00025522:loc_25522
  000254FE  041711            bcc     loc_25512, T3 != #0  ; XREF OUT: 0x00025512:loc_25512
  00025501  A4ED03C0          mov     *AR7(#3C0h), T0
  00025505  A5BD              mov     *(AR5+T0B), T1
  00025507  EDB908            mov     dbl(+AR5), AC0
  0002550A  6C02A0A7          call    sub_2A0A7  ; XREF OUT: 0x0002A0A7:sub_2A0A7
  0002550E  C4ED03C0          mov     T0, *AR7(#3C0h)
loc_25512:
  ; XREF IN: 0x000254FE(Code_Near_Jump)
  00025512  A4ED03C0          mov     *AR7(#3C0h), T0
  00025516  ECA18E            amar    *AR5, XAR0
  00025519  08FD3F            call    sub_2525B  ; XREF OUT: 0x0002525B:sub_2525B
  0002551C  ECA18E            amar    *AR5, XAR0
  0002551F  08FDCE            call    sub_252F0  ; XREF OUT: 0x000252F0:sub_252F0
loc_25522:
  ; XREF IN: 0x000254FB(Code_Near_Jump)
  00025522  2260              mov     T2, AC0
  00025524  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00025527  4550              || sfts AC0, #1
  00025529  2205              mov     AC0, T1
  0002552B  3D04              || mov #0, T0
  0002552D  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00025531  ECE19E            amar    *AR7, XAR1
  00025534  A5ED03C0          mov     *AR7(#3C0h), T1
  00025538  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002553B  ECA1AE            amar    *AR5, XAR2
  0002553E  2364              || mov T2, T0
  00025540  B42F0312          amar    *+AR1(#312h)
  00025544  6C026FE2          call    sub_26FE2  ; XREF OUT: 0x00026FE2:sub_26FE2
  00025548  ECE19E            amar    *AR7, XAR1
  0002554B  A5ED03C0          mov     *AR7(#3C0h), T1
  0002554F  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00025552  EDCDBF011A        mov     dbl(*AR6(#11Ah)), XAR3
  00025557  ECA1AE            amar    *AR5, XAR2
  0002555A  140C94            aadd    #0Ch, AR1
  0002555D  2364              || mov T2, T0
  0002555F  6C023560          call    sub_23560  ; XREF OUT: 0x00023560:sub_23560
  00025563  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00025566  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00025569  ECE1AE            amar    *AR7, XAR2
  0002556C  2364              || mov T2, T0
  0002556E  6C02A2B8          call    sub_2A2B8  ; XREF OUT: 0x0002A2B8:sub_2A2B8
  00025572  EDCD8F0118        mov     dbl(*AR6(#118h)), XAR0
  00025577  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  0002557A  3DF4              || mov #0Fh, T0
  0002557C  76001158          mov     #11h, T1
  00025580  236A              || mov T2, AR2
  00025582  6C02828E          call    sub_2828E  ; XREF OUT: 0x0002828E:sub_2828E
  00025586  3C00              mov     #0, AC0
  00025588  EDCD8F011A        mov     dbl(*AR6(#11Ah)), XAR0
  0002558D  EBAD080040        mov     AC0, dbl(*AR5(#40h))
  00025592  ECA19E            amar    *AR5, XAR1
  00025595  08FBE8            call    sub_25180  ; XREF OUT: 0x00025180:sub_25180
  00025598  F79A012298        add     #122h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0002559D  50E4              popboth XAR6
  0002559F  50F4              popboth XAR7
  000255A1  50D4              popboth XAR5
  000255A3  3A76              pop     T3, T2
  000255A5  4804              ret
