; ============================================================================
; Function: sub_238E0
; Address:  0x000238E0 - 0x00023A2B (size=331 bytes, chunks=1)
; Callers (1):
;   <- 0x00023B90 (sub_23A2B) [Code_Near_Call]
; Callees (1):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_238E0:
  ; XREF IN: 0x00023B90(Code_Near_Call)
  000238E0  3876              psh     T3, T2
  000238E2  50D5              pshboth XAR5
  000238E4  50E5              pshboth XAR6
  000238E6  50F5              pshboth XAR7
  000238E8  90A1              mov     XAR2, AC1
  000238EA  EC21DE            amar    *AR1, XAR5
  000238ED  9017              mov     AC1, XCDP
  000238EF  EC61FE            amar    *AR3, XAR7
  000238F2  4EF2              aadd    #-0Eh, SP
  000238F4  ECA1AE            amar    *AR5, XAR2
  000238F7  EC01BE            amar    *AR0, XAR3
  000238FA  ECE19E            amar    *AR7, XAR1
  000238FD  C502              mov     T1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  000238FF  EB08C5            mov     XAR4, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023902  170029            || mov #2, BRC0
  00023905  C404              mov     T0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023907  4763              || bset FRCT
  00023909  ED28EF            mov     dbl(AR4), XAR6  ; XREF OUT: 0x00000028:MMR_AR4
  0002390C  A72C              mov     AR6, T3  ; XREF OUT: 0x0000002C:MMR_AR6
  0002390E  4B90              || rptblocal loc_23920  ; XREF OUT: 0x00023920:loc_23920
  00023910  A691              mov     *CDP+, T2
  00023912  A563              mov     *AR3+, T1
  00023914  125460            cmp     T1 < T2, TC1
  00023917  2265              mov     T2, T1
  00023919  9EF4              xccpart !TC1
  0002391B  C543              mov     T1, *AR2+
  0002391D  D32307            mpym    *AR1+, T3, AC0
loc_23920:
  ; XREF IN: 0x0002390E(Data_Informational)
  00023920  BC83              mov     hi(AC0), *AR4+
  00023922  ED08BF            mov     dbl(ST3_55), XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023925  901A              mov     AC1, XAR2
  00023927  140384            aadd    #3, AR0
  0002392A  3D59              || mov #5, AR1
  0002392C  8C18D91403        mov     AR1, AC1H  ; XREF OUT: 0x00000018:MMR_AC1H
  00023931  8E0CFB148503      mov     XAR0, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00023937  8E14BB14B503      mov     XAR3, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  0002393D  8E10AB14A503      mov     XAR2, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00023943  1403E4            aadd    #3, AR6
loc_23946:
  ; XREF IN: 0x00023A05(Code_Near_Jump)
  00023946  B1C1              mov     *AR6 << #16, AC1
  00023948  1A0001            or      #0, AC1, AC0
  0002394B  B0E1              mov     *AR7 << #16, AC0
  0002394D  110820            || exp AC0, T2
  00023950  1A0020            or      #0, AC0, AC2
  00023953  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00023955  112800            || exp AC2, T0
  00023958  A504              mov     ST0_55, T1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002395A  2769              || sub T2, AR1
  0002395C  2645              sub     T0, T1
  0002395E  A22298            mov     mmap(@AR1), AC2  ; XREF OUT: 0x00000022:MMR_AR1
  00023961  2E52              max     T1, AC2
  00023963  7B000182          add     #1, AC2, AR0
  00023967  2685              sub     AR0, T1
  00023969  5D01              || sfts AC0, T0
  0002396B  ED10BF            mov     dbl(AC0L), XAR3  ; XREF OUT: 0x00000010:MMR_AC0L
  0002396E  2295              mov     AR1, T1
  00023970  5D85              || sfts AC0, T1, AC2
  00023972  2685              sub     AR0, T1
  00023974  5C19              sfts    AC1, T2, AC0
  00023976  5C05              sfts    AC0, T1
  00023978  2420              add     AC2, AC0
  0002397A  104500            sfts    AC0, #0, AC1
  0002397D  101810            exp     AC1, T1
  00023980  86671100          mpym    *AR3+, *AR6+, AC1
  00023984  EB10B5            mov     XAR3, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00023987  ED0CBF            mov     dbl(ST0), XAR3  ; XREF OUT: 0x0000000C:dword_C
  0002398A  2658              sub     T1, AR0
  0002398C  5D05              || sfts AC0, T1
  0002398E  1A0001            or      #0, AC1, AC0
  00023991  450A              || mov hi(AC0), AR2
  00023993  100810            exp     AC0, T1
  00023996  86678000          mpym    *AR3+, *AR7, AC0
  0002399A  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  0002399C  1B0020            || or #0, AC0, AC2
  0002399F  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000239A2  112820            || exp AC2, T2
  000239A5  AB04              mov     ST0_55, AR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  000239A7  2759              || sub T1, AR1
  000239A9  5C09              sfts    AC0, T2
  000239AB  276B              || sub T2, AR3
  000239AD  A22298            mov     mmap(@AR1), AC2  ; XREF OUT: 0x00000022:MMR_AR1
  000239B0  22B6              mov     AR3, T2
  000239B2  2FB2              || max AR3, AC2
  000239B4  7B000142          add     #1, AC2, T0
  000239B8  2646              sub     T0, T2
  000239BA  2296              mov     AR1, T2
  000239BC  5D89              || sfts AC0, T2, AC2
  000239BE  2646              sub     T0, T2
  000239C0  5C15              sfts    AC1, T1, AC0
  000239C2  5C09              sfts    AC0, T2
  000239C4  2420              add     AC2, AC0
  000239C6  104500            sfts    AC0, #0, AC1
  000239C9  101820            exp     AC1, T2
  000239CC  FBA17FFF          mov     #7FFFh, *AR5
  000239D0  9E8A              xccpart AR2 == #0
  000239D2  5C09              sfts    AC0, T2
  000239D4  2764              || sub T2, T0
  000239D6  040A15            bcc     loc_239EE, AR2 == #0  ; XREF OUT: 0x000239EE:loc_239EE
  000239D9  4662              bclr    FRCT
  000239DB  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  000239DE  23A5              || mov AR2, T1
  000239E0  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  000239E4  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  000239E6  5240              mov     T0, hi(AC0)
  000239E8  4793              || bset SATD
  000239EA  5C05              sfts    AC0, T1
  000239EC  BCA1              mov     hi(AC0), *AR5
loc_239EE:
  ; XREF IN: 0x000239D6(Code_Near_Jump)
  000239EE  ED14BF            mov     dbl(AC0G), XAR3  ; XREF OUT: 0x00000014:MMR_AC0G
  000239F1  4663              bset    FRCT
  000239F3  4692              bclr    SATD
  000239F5  D3E307            mpym    *AR7+, T3, AC0
  000239F8  B4A3              amar    *AR5+
  000239FA  BC63              mov     hi(AC0), *AR3+
  000239FC  F718FFFF          add     #-1, AC1H  ; XREF OUT: 0x00000018:MMR_AC1H
  00023A00  A918              mov     AC1H, AR1  ; XREF OUT: 0x00000018:MMR_AC1H
  00023A02  EB14B5            mov     XAR3, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  00023A05  6D19FF3D          bcc     loc_23946, AR1 != #0  ; XREF OUT: 0x00023946:loc_23946
  00023A09  ED08BF            mov     dbl(ST3_55), XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023A0C  4C07              rpt     #7
  00023A0E  3D09              || mov #0, AR1
  00023A10  DA6399            or      *AR3+, AR1, AR1
  00023A13  6419              bcc     loc_23A1D, AR1 != #0  ; XREF OUT: 0x00023A1D:loc_23A1D
  00023A15  ED08BF            mov     dbl(ST3_55), XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023A18  4C07              rpt     #7
  00023A1A  E66301            mov     #1, *AR3+
loc_23A1D:
  ; XREF IN: 0x00023A13(Code_Near_Jump)
  00023A1D  4E0E              aadd    #0Eh, SP
  00023A1F  50F4              popboth XAR7
  00023A21  50E4              popboth XAR6
  00023A23  50D4              popboth XAR5
  00023A25  3A76              pop     T3, T2
  00023A27  4662              bclr    FRCT
  00023A29  4804              ret
