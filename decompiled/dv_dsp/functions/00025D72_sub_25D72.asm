; ============================================================================
; Function: sub_25D72
; Address:  0x00025D72 - 0x00025E51 (size=223 bytes, chunks=1)
; Callers (2):
;   <- 0x00025D36 (sub_25D22) [Code_Near_Call]
;   <- 0x00025D64 (sub_25D49) [Code_Near_Call]
; Callees (3):
;   -> 0x00025B0D (sub_25B0D) [Code_Near_Call]
;   -> 0x00025B52 (sub_25B52) [Code_Near_Call]
;   -> 0x00025AB1 (sub_25AB1) [Code_Near_Call]
; ============================================================================

sub_25D72:
  ; XREF IN: 0x00025D36(Code_Near_Call), 0x00025D64(Code_Near_Call)
  00025D72  3876              psh     T3, T2
  00025D74  50D5              pshboth XAR5
  00025D76  50E5              pshboth XAR6
  00025D78  50F5              pshboth XAR7
  00025D7A  3D10              || mov #1, AC0
  00025D7C  5C05              sfts    AC0, T1
  00025D7E  4EFE              aadd    #-2, SP
  00025D80  C000              mov     AC0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00025D82  EC01FE            amar    *AR0, XAR7
  00025D85  AB00              mov     IER0, AR3  ; XREF OUT: 0x00000000:MMR_IER0
  00025D87  ECE1EE            amar    *AR7, XAR6
  00025D8A  3555              || neg T1
  00025D8C  76020008          mov     #200h, AC0
  00025D90  2346              || mov T0, T2
  00025D92  ECC1DE            amar    *AR6, XAR5
  00025D95  5D05              || sfts AC0, T1
  00025D97  C002              mov     AC0, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00025D99  23B0              || mov AR3, AC0
  00025D9B  14B0D0            aadd    AR3, AR5
  00025D9E  11053E            || sfts AC0, #-2
  00025DA1  7C000170          sub     #1, AC0, T3
  00025DA5  040A39            bcc     loc_25DE1, AR2 == #0  ; XREF OUT: 0x00025DE1:loc_25DE1
  00025DA8  04191C            bcc     loc_25DC7, AR1 != #0  ; XREF OUT: 0x00025DC7:loc_25DC7
  00025DAB  F9C30F18          mov     *AR6+ << #15, AC1
  00025DAF  F9C50F50          add     *AR6- << #15, AC1
  00025DB3  F9C30F28          mov     *AR6+ << #15, AC2
  00025DB7  F9C50FA4          sub     *AR6- << #15, AC2
  00025DBB  8BA7              mov     hi(AC2), *AR5+
  00025DBD  1EBD              || mov hi(AC1), *AR6+
  00025DBF  E6A500            mov     #0, *AR5-
  00025DC2  E6C300            mov     #0, *AR6+
  00025DC5  4B2E              || b loc_25DF5  ; XREF OUT: 0x00025DF5:loc_25DF5
loc_25DC7:
  ; XREF IN: 0x00025DA8(Code_Near_Jump)
  00025DC7  F9C10F18          mov     *AR6 << #15, AC1
  00025DCB  F9A10F50          add     *AR5 << #15, AC1
  00025DCF  10553F            sfts    AC1, #-1
  00025DD2  8FC319BD          mov     *AR6 << #15, AC0
  00025DD6  0F08              || mov hi(AC1), *AR6+
  00025DD8  F9A10F04          sub     *AR5 << #15, AC0
  00025DDC  10053F            sfts    AC0, #-1
  00025DDF  4A12              b       loc_25DF3  ; XREF OUT: 0x00025DF3:loc_25DF3
loc_25DE1:
  ; XREF IN: 0x00025DA5(Code_Near_Jump)
  00025DE1  F9C30F18          mov     *AR6+ << #15, AC1
  00025DE5  F9C50F50          add     *AR6- << #15, AC1
  00025DE9  F9C30F08          mov     *AR6+ << #15, AC0
  00025DED  F9C50F04          sub     *AR6- << #15, AC0
  00025DF1  BDC3              mov     hi(AC1), *AR6+
loc_25DF3:
  ; XREF IN: 0x00025DDF(Code_Near_Jump)
  00025DF3  BCC3              mov     hi(AC0), *AR6+
loc_25DF5:
  ; XREF IN: 0x00025DC5(Code_Near_Jump)
  00025DF5  1402D6            asub    #2, AR5
  00025DF8  6699              bcc     loc_25E07, AR1 != #0  ; XREF OUT: 0x00025E07:loc_25E07
  00025DFA  ECC18E            amar    *AR6, XAR0
  00025DFD  ECA19E            amar    *AR5, XAR1
  00025E00  2374              || mov T3, T0
  00025E02  08FD08            call    sub_25B0D  ; XREF OUT: 0x00025B0D:sub_25B0D
  00025E05  4A0B              b       loc_25E12  ; XREF OUT: 0x00025E12:loc_25E12
loc_25E07:
  ; XREF IN: 0x00025DF8(Code_Near_Jump)
  00025E07  ECC18E            amar    *AR6, XAR0
  00025E0A  ECA19E            amar    *AR5, XAR1
  00025E0D  2374              || mov T3, T0
  00025E0F  08FD40            call    sub_25B52  ; XREF OUT: 0x00025B52:sub_25B52
loc_25E12:
  ; XREF IN: 0x00025E05(Code_Near_Jump)
  00025E12  A402              mov     IFR0, T0  ; XREF OUT: 0x00000002:MMR_IFR0
  00025E14  ECC18E            amar    *AR6, XAR0
  00025E17  3F1A              || mov #-1, AR2
  00025E19  ECA19E            amar    *AR5, XAR1
  00025E1C  2375              || mov T3, T1
  00025E1E  08FC90            call    sub_25AB1  ; XREF OUT: 0x00025AB1:sub_25AB1
  00025E21  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00025E23  4449              sfts    AR1, #-1
  00025E25  1490F0            aadd    AR1, AR7
  00025E28  8EE38C            amar    *AR7, XAR3
  00025E2B  B0BE              || mov *AR7 << #16, AC0
  00025E2D  B463              amar    *AR3+
  00025E2F  11053F            || sfts AC0, #-1
  00025E32  BCE1              mov     hi(AC0), *AR7
  00025E34  B061              mov     *AR3 << #16, AC0
  00025E36  4793              || bset SATD
  00025E38  4692              bclr    SATD
  00025E3A  3500              || neg AC0
  00025E3C  10053F            sfts    AC0, #-1
  00025E3F  BC61              mov     hi(AC0), *AR3
  00025E41  4E02              aadd    #2, SP
  00025E43  50F4              popboth XAR7
  00025E45  50E4              popboth XAR6
  00025E47  7B000146          add     #1, T2, T0
  00025E4B  50D4              popboth XAR5
  00025E4D  3A76              pop     T3, T2
  00025E4F  4804              ret
