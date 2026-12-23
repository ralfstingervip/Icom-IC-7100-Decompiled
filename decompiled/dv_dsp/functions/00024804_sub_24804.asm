; ============================================================================
; Function: sub_24804
; Address:  0x00024804 - 0x000249EB (size=487 bytes, chunks=1)
; Callers (1):
;   <- 0x00023C6F (sub_23BA2) [Code_Near_Call]
; Callees (7):
;   -> 0x00028272 (sub_28272) [Code_Near_Call]
;   -> 0x00024734 (sub_24734) [Code_Near_Call]
;   -> 0x00024674 (sub_24674) [Code_Near_Call]
;   -> 0x00024778 (sub_24778) [Code_Near_Call]
;   -> 0x00024618 (sub_24618) [Code_Near_Call]
;   -> 0x00024641 (sub_24641) [Code_Near_Call]
;   -> 0x000282AA (sub_282AA) [Code_Near_Call]
; ============================================================================

sub_24804:
  ; XREF IN: 0x00023C6F(Code_Near_Call)
  00024804  3876              psh     T3, T2
  00024806  50D5              pshboth XAR5
  00024808  50F5              pshboth XAR7
  0002480A  50E5              pshboth XAR6
  0002480C  F79AFF6A98        add     #-96h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00024811  904E              mov     XSP, XAR6
  00024813  EC41FE            amar    *AR2, XAR7
  00024816  EBCDB50082        mov     XAR3, dbl(*AR6(#82h))
  0002481B  EC21DE            amar    *AR1, XAR5
  0002481E  EDCDAF00A0        mov     dbl(*AR6(#0A0h)), XAR2
  00024823  EBCDC50084        mov     XAR4, dbl(*AR6(#84h))
  00024828  EC04BE            amar    ST0_55, XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002482B  EBCDA50086        mov     XAR2, dbl(*AR6(#86h))
  00024830  EBCD850088        mov     XAR0, dbl(*AR6(#88h))
  00024835  C4CD0090          mov     T0, *AR6(#90h)
  00024839  E6CDE20092        mov     #-1Eh, *AR6(#92h)
  0002483E  4C1F              rpt     #1Fh
  00024840  3D00              || mov #0, AC0
  00024842  EB6308            mov     AC0, dbl(*AR3+)
  00024845  EDCD8F009C        mov     dbl(*AR6(#9Ch)), XAR0
  0002484A  3C74              mov     #7, T0
  0002484C  6C028272          call    sub_28272  ; XREF OUT: 0x00028272:sub_28272
  00024850  EDCDBF009C        mov     dbl(*AR6(#9Ch)), XAR3
  00024855  2249              mov     T0, AR1
  00024857  EDCD8F0086        mov     dbl(*AR6(#86h)), XAR0
  0002485C  C9CD0091          mov     AR1, *AR6(#91h)
  00024860  08FED1            call    sub_24734  ; XREF OUT: 0x00024734:sub_24734
  00024863  EBCDF5008C        mov     XAR7, dbl(*AR6(#8Ch))
  00024868  EBCDD5008A        mov     XAR5, dbl(*AR6(#8Ah))
  0002486D  C4CD0093          mov     T0, *AR6(#93h)
  00024871  3C06              mov     #0, T2
loc_24873:
  ; XREF IN: 0x000249C3(Code_Near_Jump)
  00024873  EC84BE            amar    REA1H, XAR3  ; XREF OUT: 0x00000084:MMR_REA1H
  00024876  EDCDDF008A        mov     dbl(*AR6(#8Ah)), XAR5
  0002487B  EDCD9F0082        mov     dbl(*AR6(#82h)), XAR1
  00024880  EDCDAF0084        mov     dbl(*AR6(#84h)), XAR2
  00024885  A4CD0090          mov     *AR6(#90h), T0
  00024889  EDCDCF009C        mov     dbl(*AR6(#9Ch)), XAR4
  0002488E  A5CD0091          mov     *AR6(#91h), T1
  00024892  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00024895  EBCDD5008E        mov     XAR5, dbl(*AR6(#8Eh))
  0002489A  ECA18E            amar    *AR5, XAR0
  0002489D  EDCDBF009E        mov     dbl(*AR6(#9Eh)), XAR3
  000248A2  08FDCF            call    sub_24674  ; XREF OUT: 0x00024674:sub_24674
  000248A5  EC84FE            amar    REA1H, XAR7  ; XREF OUT: 0x00000084:MMR_REA1H
  000248A8  2247              mov     T0, T3
  000248AA  04162D            bcc     loc_248DA, T2 != #0  ; XREF OUT: 0x000248DA:loc_248DA
  000248AD  A9CD0093          mov     *AR6(#93h), AR1
  000248B1  040926            bcc     loc_248DA, AR1 == #0  ; XREF OUT: 0x000248DA:loc_248DA
  000248B4  EDCD9F0086        mov     dbl(*AR6(#86h)), XAR1
  000248B9  3C04              mov     #0, T0
  000248BB  ECCD8E0094        amar    *AR6(#94h), XAR0
  000248C0  08FEB5            call    sub_24778  ; XREF OUT: 0x00024778:sub_24778
  000248C3  760020B8          mov     #20h, AR3
  000248C7  A5CD0094          mov     *AR6(#94h), T1
  000248CB  ECA18E            amar    *AR5, XAR0
  000248CE  234A              || mov T0, AR2
  000248D0  ECA19E            amar    *AR5, XAR1
  000248D3  2374              || mov T3, T0
  000248D5  08FD40            call    sub_24618  ; XREF OUT: 0x00024618:sub_24618
  000248D8  2247              mov     T0, T3
loc_248DA:
  ; XREF IN: 0x000248AA(Code_Near_Jump), 0x000248B1(Code_Near_Jump)
  000248DA  EC84BE            amar    REA1H, XAR3  ; XREF OUT: 0x00000084:MMR_REA1H
  000248DD  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000248E0  F7CD00310083      add     #31h, *AR6(#83h)
  000248E6  F7CD000B0085      add     #0Bh, *AR6(#85h)
  000248EC  A4CD0090          mov     *AR6(#90h), T0
  000248F0  EDCDCF009C        mov     dbl(*AR6(#9Ch)), XAR4
  000248F5  A5CD0091          mov     *AR6(#91h), T1
  000248F9  ECE18E            amar    *AR7, XAR0
  000248FC  EDCD9F0082        mov     dbl(*AR6(#82h)), XAR1
  00024901  EDCDAF0084        mov     dbl(*AR6(#84h)), XAR2
  00024906  EDCDBF009E        mov     dbl(*AR6(#9Eh)), XAR3
  0002490B  08FD66            call    sub_24674  ; XREF OUT: 0x00024674:sub_24674
  0002490E  C4CD0095          mov     T0, *AR6(#95h)
  00024912  041631            bcc     loc_24946, T2 != #0  ; XREF OUT: 0x00024946:loc_24946
  00024915  A9CD0093          mov     *AR6(#93h), AR1
  00024919  04092A            bcc     loc_24946, AR1 == #0  ; XREF OUT: 0x00024946:loc_24946
  0002491C  EDCD9F0086        mov     dbl(*AR6(#86h)), XAR1
  00024921  3C14              mov     #1, T0
  00024923  ECCD8E0094        amar    *AR6(#94h), XAR0
  00024928  08FE4D            call    sub_24778  ; XREF OUT: 0x00024778:sub_24778
  0002492B  760020B8          mov     #20h, AR3
  0002492F  A5CD0094          mov     *AR6(#94h), T1
  00024933  ECE19E            amar    *AR7, XAR1
  00024936  ECE18E            amar    *AR7, XAR0
  00024939  234A              || mov T0, AR2
  0002493B  A4CD0095          mov     *AR6(#95h), T0
  0002493F  08FCD6            call    sub_24618  ; XREF OUT: 0x00024618:sub_24618
  00024942  C4CD0095          mov     T0, *AR6(#95h)
loc_24946:
  ; XREF IN: 0x00024912(Code_Near_Jump), 0x00024919(Code_Near_Jump)
  00024946  3C00              mov     #0, AC0
  00024948  EDCD8F008E        mov     dbl(*AR6(#8Eh)), XAR0
  0002494D  F7CD00310083      add     #31h, *AR6(#83h)
  00024953  EBB508            mov     AC0, dbl(*(AR5-T1))
  00024956  EBF508            mov     AC0, dbl(*(AR7-T1))
  00024959  A5CD0095          mov     *AR6(#95h), T1
  0002495D  ECE1AE            amar    *AR7, XAR2
  00024960  8EA28C            amar    *AR5, XAR1
  00024963  EB9E08            || mov AC0, dbl(*AR5)
  00024966  EBE108            mov     AC0, dbl(*AR7)
  00024969  F7CD000B0085      add     #0Bh, *AR6(#85h)
  0002496F  760020B8          mov     #20h, AR3
  00024973  2374              || mov T3, T0
  00024975  08FCC9            call    sub_24641  ; XREF OUT: 0x00024641:sub_24641
  00024978  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002497B  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002497E  EDCDBF008C        mov     dbl(*AR6(#8Ch)), XAR3
  00024983  EDCDAF008E        mov     dbl(*AR6(#8Eh)), XAR2
  00024988  2245              mov     T0, T1
  0002498A  A4CD0092          mov     *AR6(#92h), T0
  0002498E  C561              mov     T1, *AR3
  00024990  760020B8          mov     #20h, AR3
  00024994  08FCAA            call    sub_24641  ; XREF OUT: 0x00024641:sub_24641
  00024997  C4CD0092          mov     T0, *AR6(#92h)
  0002499B  ECA18E            amar    *AR5, XAR0
  0002499E  EDCD9F008E        mov     dbl(*AR6(#8Eh)), XAR1
  000249A3  EDCDAF008C        mov     dbl(*AR6(#8Ch)), XAR2
  000249A8  76002048          mov     #20h, T0
  000249AC  6C0282AA          call    sub_282AA  ; XREF OUT: 0x000282AA:sub_282AA
  000249B0  F7CD0020008B      add     #20h, *AR6(#8Bh)
  000249B6  4016              add     #1, T2
  000249B8  3C89              mov     #8, AR1
  000249BA  126490            cmp     T2 < AR1, TC1
  000249BD  F7CD0001008D      add     #1, *AR6(#8Dh)
  000249C3  6D64FEAC          bcc     loc_24873, TC1  ; XREF OUT: 0x00024873:loc_24873
  000249C7  ECCDAE0092        amar    *AR6(#92h), XAR2
  000249CC  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000249CF  EDCD8F0088        mov     dbl(*AR6(#88h)), XAR0
  000249D4  76002048          mov     #20h, T0
  000249D8  6C0282AA          call    sub_282AA  ; XREF OUT: 0x000282AA:sub_282AA
  000249DC  F79A009698        add     #96h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  000249E1  50E4              popboth XAR6
  000249E3  50F4              popboth XAR7
  000249E5  50D4              popboth XAR5
  000249E7  3A76              pop     T3, T2
  000249E9  4804              ret
