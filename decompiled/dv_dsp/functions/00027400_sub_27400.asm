; ============================================================================
; Function: sub_27400
; Address:  0x00027400 - 0x00027573 (size=371 bytes, chunks=1)
; Callers (1):
;   <- 0x00027615 (sub_27573) [Code_Near_Call]
; Callees (1):
;   -> 0x000282AA (sub_282AA) [Code_Near_Call]
; ============================================================================

sub_27400:
  ; XREF IN: 0x00027615(Code_Near_Call)
  00027400  5066              psh     T2
  00027402  50D5              pshboth XAR5
  00027404  4EBD              aadd    #-43h, SP
  00027406  EC01DE            amar    *AR0, XAR5
  00027409  6D1A00DF          bcc     loc_274EC, AR2 != #0  ; XREF OUT: 0x000274EC:loc_274EC
  0002740D  6D0B0156          bcc     loc_27567, AR3 == #0  ; XREF OUT: 0x00027567:loc_27567
  00027411  225A              mov     T1, AR2
  00027413  264A              sub     T0, AR2
  00027415  7C00026A          sub     #2, AR2, T2
  00027419  04265C            bcc     loc_27478, T2 < #0  ; XREF OUT: 0x00027478:loc_27478
  0002741C  7B0001A5          add     #1, T1, AR2
  00027420  CA00              mov     AR2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00027422  2654              sub     T1, T0
  00027424  EC04BE            amar    ST0_55, XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027427  1701F9            || mov #1Fh, BRC0
  0002742A  7C000164          sub     #1, T0, T2
  0002742E  ECA1AE            amar    *AR5, XAR2
  00027431  0F003E            || rptb loc_27472  ; XREF OUT: 0x00027472:loc_27472
  00027434  7AAAAA1A          mov     #-5556h << #16, AC1
  00027438  B041              mov     *AR2 << #16, AC0
  0002743A  115700            || sftl AC1, #0
  0002743D  5C09              sfts    AC0, T2
  0002743F  D32111            mpym    *AR1, AC1
  00027442  10553E            sfts    AC1, #-2
  00027445  121400            cmp     AC1 < AC0, TC1
  00027448  EB6108            mov     AC0, dbl(*AR3)
  0002744B  9EF4              xccpart !TC1
  0002744D  04741E            bcc     loc_2746E, !TC1  ; XREF OUT: 0x0002746E:loc_2746E
  00027450  7ACCCC0A          mov     #-3334h << #16, AC0
  00027454  100700            sftl    AC0, #0
  00027457  D32100            mpym    *AR1, AC0
  0002745A  10453C            sfts    AC0, #-4, AC1
  0002745D  7AE6660A          mov     #-199Ah << #16, AC0
  00027461  100700            sftl    AC0, #0
  00027464  D34100            mpym    *AR2, AC0
  00027467  5C09              sfts    AC0, T2
  00027469  2410              add     AC1, AC0
  0002746B  EB6108            mov     AC0, dbl(*AR3)
loc_2746E:
  ; XREF IN: 0x0002744D(Code_Near_Jump)
  0002746E  B443              amar    *AR2+
  00027470  B423              amar    *AR1+
loc_27472:
  ; XREF IN: 0x00027431(Data_Informational)
  00027472  1402B4            aadd    #2, AR3
  00027475  060057            b       loc_274CF  ; XREF OUT: 0x000274CF:loc_274CF
loc_27478:
  ; XREF IN: 0x00027419(Code_Near_Jump)
  00027478  7B0001A4          add     #1, T0, AR2
  0002747C  CA00              mov     AR2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002747E  7C000256          sub     #2, T2, T1
  00027482  EC04BE            amar    ST0_55, XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027485  1701F9            || mov #1Fh, BRC0
  00027488  ECA1AE            amar    *AR5, XAR2
  0002748B  0F003E            || rptb loc_274CC  ; XREF OUT: 0x000274CC:loc_274CC
  0002748E  7AAAAA1A          mov     #-5556h << #16, AC1
  00027492  B041              mov     *AR2 << #16, AC0
  00027494  115700            || sftl AC1, #0
  00027497  10053F            sfts    AC0, #-1
  0002749A  D32111            mpym    *AR1, AC1
  0002749D  5C59              sfts    AC1, T2
  0002749F  121400            cmp     AC1 < AC0, TC1
  000274A2  EB6108            mov     AC0, dbl(*AR3)
  000274A5  9EF4              xccpart !TC1
  000274A7  04741E            bcc     loc_274C8, !TC1  ; XREF OUT: 0x000274C8:loc_274C8
  000274AA  7ACCCC0A          mov     #-3334h << #16, AC0
  000274AE  100700            sftl    AC0, #0
  000274B1  D32100            mpym    *AR1, AC0
  000274B4  7AE6660A          mov     #-199Ah << #16, AC0
  000274B8  5D45              || sfts AC0, T1, AC1
  000274BA  100700            sftl    AC0, #0
  000274BD  D34100            mpym    *AR2, AC0
  000274C0  10053F            sfts    AC0, #-1
  000274C3  2410              add     AC1, AC0
  000274C5  EB6108            mov     AC0, dbl(*AR3)
loc_274C8:
  ; XREF IN: 0x000274A7(Code_Near_Jump)
  000274C8  B443              amar    *AR2+
  000274CA  B423              amar    *AR1+
loc_274CC:
  ; XREF IN: 0x0002748B(Data_Informational)
  000274CC  1402B4            aadd    #2, AR3
loc_274CF:
  ; XREF IN: 0x00027475(Code_Near_Jump)
  000274CF  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000274D2  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  000274D5  76002048          mov     #20h, T0
  000274D9  6C0282AA          call    sub_282AA  ; XREF OUT: 0x000282AA:sub_282AA
  000274DD  3C09              mov     #0, AR1
  000274DF  A400              mov     IER0, T0  ; XREF OUT: 0x00000000:MMR_IER0
  000274E1  4D1F              || rpt #1Fh
  000274E3  DAA399            or      *AR5+, AR1, AR1
  000274E6  040979            bcc     loc_27562, AR1 == #0  ; XREF OUT: 0x00027562:loc_27562
  000274E9  06007B            b       loc_27567  ; XREF OUT: 0x00027567:loc_27567
loc_274EC:
  ; XREF IN: 0x00027409(Code_Near_Jump)
  000274EC  225A              mov     T1, AR2
  000274EE  264A              sub     T0, AR2
  000274F0  7C00036A          sub     #3, AR2, T2
  000274F4  04262D            bcc     loc_27524, T2 < #0  ; XREF OUT: 0x00027524:loc_27524
  000274F7  7B0001A5          add     #1, T1, AR2
  000274FB  CA00              mov     AR2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000274FD  2654              sub     T1, T0
  000274FF  EC04BE            amar    ST0_55, XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027502  1701F9            || mov #1Fh, BRC0
  00027505  7C000154          sub     #1, T0, T1
  00027509  ECA1AE            amar    *AR5, XAR2
  0002750C  4B91              || rptblocal loc_2751F  ; XREF OUT: 0x0002751F:loc_2751F
  0002750E  A043              mov     *AR2+, AC0
  00027510  10450E            sfts    AC0, #14, AC1
  00027513  10430F            add     AC0 << #15, AC1
  00027516  B023              mov     *AR1+ << #16, AC0
  00027518  5D55              || sfts AC1, T1
  0002751A  10053D            sfts    AC0, #-3
  0002751D  2410              add     AC1, AC0
loc_2751F:
  ; XREF IN: 0x0002750C(Data_Informational)
  0002751F  EB6308            mov     AC0, dbl(*AR3+)
  00027522  4A25              b       loc_27549  ; XREF OUT: 0x00027549:loc_27549
loc_27524:
  ; XREF IN: 0x000274F4(Code_Near_Jump)
  00027524  7B0001A4          add     #1, T0, AR2
  00027528  CA00              mov     AR2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002752A  EC04BE            amar    ST0_55, XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002752D  1701F9            || mov #1Fh, BRC0
  00027530  ECA1AE            amar    *AR5, XAR2
  00027533  4B91              || rptblocal loc_27546  ; XREF OUT: 0x00027546:loc_27546
  00027535  A043              mov     *AR2+, AC0
  00027537  10450E            sfts    AC0, #14, AC1
  0002753A  10430F            add     AC0 << #15, AC1
  0002753D  B023              mov     *AR1+ << #16, AC0
  0002753F  11553F            || sfts AC1, #-1
  00027542  5C09              sfts    AC0, T2
  00027544  2410              add     AC1, AC0
loc_27546:
  ; XREF IN: 0x00027533(Data_Informational)
  00027546  EB6308            mov     AC0, dbl(*AR3+)
loc_27549:
  ; XREF IN: 0x00027522(Code_Near_Jump)
  00027549  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002754C  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  0002754F  76002048          mov     #20h, T0
  00027553  6C0282AA          call    sub_282AA  ; XREF OUT: 0x000282AA:sub_282AA
  00027557  3C09              mov     #0, AR1
  00027559  A400              mov     IER0, T0  ; XREF OUT: 0x00000000:MMR_IER0
  0002755B  4D1F              || rpt #1Fh
  0002755D  DAA399            or      *AR5+, AR1, AR1
  00027560  6299              bcc     loc_27567, AR1 != #0  ; XREF OUT: 0x00027567:loc_27567
loc_27562:
  ; XREF IN: 0x000274E6(Code_Near_Jump)
  00027562  E60000            mov     #0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00027565  4A02              b       loc_27569  ; XREF OUT: 0x00027569:loc_27569
loc_27567:
  ; XREF IN: 0x0002740D(Code_Near_Jump), 0x000274E9(Code_Near_Jump), 0x00027560(Code_Near_Jump)
  00027567  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
loc_27569:
  ; XREF IN: 0x00027565(Code_Near_Jump)
  00027569  A400              mov     IER0, T0  ; XREF OUT: 0x00000000:MMR_IER0
  0002756B  4E43              aadd    #43h, SP
  0002756D  50D4              popboth XAR5
  0002756F  5062              pop     T2
  00027571  4804              ret
