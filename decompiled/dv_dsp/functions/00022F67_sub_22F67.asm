; ============================================================================
; Function: sub_22F67
; Address:  0x00022F67 - 0x00022FE6 (size=127 bytes, chunks=1)
; Callers (2):
;   <- 0x00023123 (sub_22FE6) [Code_Near_Call]
;   <- 0x00023134 (sub_22FE6) [Code_Near_Call]
; Callees (2):
;   -> 0x0002AF19 (sub_2AF19) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_22F67:
  ; XREF IN: 0x00023123(Code_Near_Call), 0x00023134(Code_Near_Call)
  00022F67  5066              psh     T2
  00022F69  50D5              pshboth XAR5
  00022F6B  50F5              pshboth XAR7
  00022F6D  4EFE              aadd    #-2, SP
  00022F6F  EC01FE            amar    *AR0, XAR7
  00022F72  2346              || mov T0, T2
  00022F74  F0E10002          cmp     *AR7 == #2, TC1
  00022F78  EC41DE            amar    *AR2, XAR5
  00022F7B  3D0C              || mov #0, AR4
  00022F7D  046426            bcc     loc_22FA6, TC1  ; XREF OUT: 0x00022FA6:loc_22FA6
  00022F80  041636            bcc     loc_22FB9, T2 != #0  ; XREF OUT: 0x00022FB9:loc_22FB9
  00022F83  C600              mov     T2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00022F85  A4FD              mov     *(AR7+T0B), T0
  00022F87  A5F5              mov     *(AR7-T1), T1
  00022F89  EDF908            mov     dbl(+AR7), AC0
  00022F8C  AAAD001A          mov     *AR5(#1Ah), AR2
  00022F90  EDADBF000A        mov     dbl(*AR5(#0Ah)), XAR3
  00022F95  EDADCF000C        mov     dbl(*AR5(#0Ch)), XAR4
  00022F9A  8E0286140008      mov     #0, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00022FA0  6C02AF19          call    sub_2AF19  ; XREF OUT: 0x0002AF19:sub_2AF19
  00022FA4  4A11              b       loc_22FB7  ; XREF OUT: 0x00022FB7:loc_22FB7
loc_22FA6:
  ; XREF IN: 0x00022F7D(Code_Near_Jump)
  00022FA6  041610            bcc     loc_22FB9, T2 != #0  ; XREF OUT: 0x00022FB9:loc_22FB9
  00022FA9  B463              amar    *AR3+
  00022FAB  8AF5              mov     *(AR7-T1), T0
  00022FAD  841C08            || aadd #8, AR0
  00022FB0  EC619E            amar    *AR3, XAR1
  00022FB3  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
loc_22FB7:
  ; XREF IN: 0x00022FA4(Code_Near_Jump)
  00022FB7  3C1C              mov     #1, AR4
loc_22FB9:
  ; XREF IN: 0x00022F80(Code_Near_Jump), 0x00022FA6(Code_Near_Jump)
  00022FB9  A9AD0013          mov     *AR5(#13h), AR1
  00022FBD  04091C            bcc     loc_22FDC, AR1 == #0  ; XREF OUT: 0x00022FDC:loc_22FDC
  00022FC0  A4AD0012          mov     *AR5(#12h), T0
  00022FC4  EDAD8F0016        mov     dbl(*AR5(#16h)), XAR0
  00022FC9  EDADAF0014        mov     dbl(*AR5(#14h)), XAR2
  00022FCE  EDAD080018        mov     dbl(*AR5(#18h)), AC0
  00022FD3  226B              mov     T2, AR3
  00022FD5  ECE19E            amar    *AR7, XAR1
  00022FD8  2365              || mov T2, T1
  00022FDA  9200              call    AC0
loc_22FDC:
  ; XREF IN: 0x00022FBD(Code_Near_Jump)
  00022FDC  4E02              aadd    #2, SP
  00022FDE  50F4              popboth XAR7
  00022FE0  50D4              popboth XAR5
  00022FE2  5062              pop     T2
  00022FE4  4804              ret
