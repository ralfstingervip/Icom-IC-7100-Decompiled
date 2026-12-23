; ============================================================================
; Function: sub_26F69
; Address:  0x00026F69 - 0x00026FE2 (size=121 bytes, chunks=1)
; Callers (1):
;   <- 0x000270D0 (sub_26FE2) [Code_Near_Call]
; ============================================================================

sub_26F69:
  ; XREF IN: 0x000270D0(Code_Near_Call)
  00026F69  3876              psh     T3, T2
  00026F6B  50D5              pshboth XAR5
  00026F6D  50E5              pshboth XAR6
  00026F6F  50F5              pshboth XAR7
  00026F71  EC41DE            amar    *AR2, XAR5
  00026F74  EC61FE            amar    *AR3, XAR7
  00026F77  2357              || mov T1, T3
  00026F79  043736            bcc     loc_26FB2, T3 <= #0  ; XREF OUT: 0x00026FB2:loc_26FB2
  00026F7C  224E              mov     T0, AR6
  00026F7E  7C0001E7          sub     #1, T3, AR6
  00026F82  7C000264          sub     #2, T0, T2
  00026F86  EC81BE            amar    *AR4, XAR3
  00026F89  53EE              || mov AR6, BRC0
  00026F8B  AEE1              mov     *AR7, AR6
  00026F8D  7C00025E          sub     #2, AR6, T1
  00026F91  F506024098        or      #240h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  00026F96  EC21EE            amar    *AR1, XAR6
  00026F99  1470B0            aadd    T3, AR3
  00026F9C  4B91              || rptblocal loc_26FAF  ; XREF OUT: 0x00026FAF:loc_26FAF
  00026F9E  86C61000          mpym    *AR6+, *AR4+, AC0
  00026FA2  5C49              sfts    AC0, T2, AC1
  00026FA4  8645A000          mpym    *AR2+, *AR3-, AC0
  00026FA8  5C05              sfts    AC0, T1
  00026FAA  2401              add     AC0, AC1
  00026FAC  ED0140            add     dbl(*AR0), AC1, AC0
loc_26FAF:
  ; XREF IN: 0x00026F9C(Data_Informational)
  00026FAF  EB0308            mov     AC0, dbl(*AR0+)
loc_26FB2:
  ; XREF IN: 0x00026F79(Code_Near_Jump)
  00026FB2  147090            aadd    T3, AR1
  00026FB5  4792              || bclr SATD
  00026FB7  65B7              bcc     loc_26FC4, T3 <= #0  ; XREF OUT: 0x00026FC4:loc_26FC4
  00026FB9  7C0001A7          sub     #1, T3, AR2
  00026FBD  52AC              mov     AR2, CSR
  00026FBF  4800              rpt     CSR
  00026FC1  802694            mov     *AR1+, *AR5+
loc_26FC4:
  ; XREF IN: 0x00026FB7(Code_Near_Jump)
  00026FC4  76005358          mov     #53h, T1
  00026FC8  3C0B              mov     #0, AR3
  00026FCA  2775              || sub T3, T1
  00026FCC  6325              bcc     loc_26FD4, T1 < #0  ; XREF OUT: 0x00026FD4:loc_26FD4
  00026FCE  525C              mov     T1, CSR
  00026FD0  4800              rpt     CSR
  00026FD2  CBA3              mov     AR3, *AR5+
loc_26FD4:
  ; XREF IN: 0x00026FCC(Code_Near_Jump)
  00026FD4  C4E1              mov     T0, *AR7
  00026FD6  4762              || bclr FRCT
  00026FD8  50F4              popboth XAR7
  00026FDA  50E4              popboth XAR6
  00026FDC  50D4              popboth XAR5
  00026FDE  3A76              pop     T3, T2
  00026FE0  4804              ret
