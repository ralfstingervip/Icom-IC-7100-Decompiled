; ============================================================================
; Function: sub_28E10
; Address:  0x00028E10 - 0x00028F38 (size=296 bytes, chunks=1)
; Callers (1):
;   <- 0x00028F73 (sub_28F54) [Code_Near_Call]
; ============================================================================

sub_28E10:
  ; XREF IN: 0x00028F73(Code_Near_Call)
  00028E10  3876              psh     T3, T2
  00028E12  50D5              pshboth XAR5
  00028E14  50F5              pshboth XAR7
  00028E16  4EE0              aadd    #-20h, SP
  00028E18  22A6              mov     AR2, T2
  00028E1A  3D10              || mov #1, AC0
  00028E1C  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00028E1F  EC00CE            amar    IER0, XAR4  ; XREF OUT: 0x00000000:MMR_IER0
  00028E22  EC00FE            amar    IER0, XAR7  ; XREF OUT: 0x00000000:MMR_IER0
  00028E25  EC20AE            amar    AR0, XAR2  ; XREF OUT: 0x00000020:MMR_AR0
  00028E28  EC20DE            amar    AR0, XAR5  ; XREF OUT: 0x00000020:MMR_AR0
  00028E2B  7C000165          sub     #1, T1, T2
  00028E2F  5D09              || sfts AC0, T2
  00028E31  246C              add     T2, AR4
  00028E33  246F              add     T2, AR7
  00028E35  B4E5              amar    *AR7-
  00028E37  246D              add     T2, AR5
  00028E39  246A              add     T2, AR2
  00028E3B  B4A5              amar    *AR5-
  00028E3D  64B5              bcc     loc_28E48, T1 <= #0  ; XREF OUT: 0x00028E48:loc_28E48
  00028E3F  526C              mov     T2, CSR
  00028E41  EC00BE            amar    IER0, XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00028E44  4800              rpt     CSR
  00028E46  C063              mov     AC0, *AR3+
loc_28E48:
  ; XREF IN: 0x00028E3D(Code_Near_Jump)
  00028E48  2449              add     T0, AR1
  00028E4A  3D1B              || mov #1, AR3
  00028E4C  26B9              sub     AR3, AR1
  00028E4E  6D3400C5          bcc     loc_28F17, T0 <= #0  ; XREF OUT: 0x00028F17:loc_28F17
  00028E52  7C0001B4          sub     #1, T0, AR3
  00028E56  52BE              mov     AR3, BRC0
  00028E58  3C07              mov     #0, T3
  00028E5A  7C000346          sub     #3, T2, T0
  00028E5E  04246F            bcc     loc_28ED0, T0 < #0  ; XREF OUT: 0x00028ED0:loc_28ED0
  00028E61  5E80              nop_16
  00028E63  21                || nop
  00028E64  0E0064            rptb    loc_28ECB  ; XREF OUT: 0x00028ECB:loc_28ECB
  00028E67  F9250138          mov     *AR1- << #1, AC3
  00028E6B  2603              sub     AC0, AC3
  00028E6D  7B000163          add     #1, AC3, T2
  00028E71  3266              abs     T2
  00028E73  D80036            sub     T2, IER0, AC3  ; XREF OUT: 0x00000000:MMR_IER0
  00028E76  3D24              || mov #2, T0
  00028E78  D80236            sub     T2, IFR0, AC3  ; XREF OUT: 0x00000002:MMR_IFR0
  00028E7B  05331C            || bcc loc_28E9A, AC3 <= #0  ; XREF OUT: 0x00028E9A:loc_28E9A
  00028E7E  80EA24            mov     *AR7-, *AR4-
  00028E81  80A924            mov     *AR5-, *AR2-
  00028E84  80EA24            mov     *AR7-, *AR4-
  00028E87  80A924            mov     *AR5-, *AR2-
  00028E8A  80EE24            mov     *(AR7+T0), *AR4-
  00028E8D  80AD24            mov     *(AR5+T0), *AR2-
  00028E90  C687              mov     T2, *(AR4+T0)
  00028E92  C747              mov     T3, *(AR2+T0)
  00028E94  B443              amar    *AR2+
  00028E96  B483              amar    *AR4+
  00028E98  4B31              || b loc_28ECB  ; XREF OUT: 0x00028ECB:loc_28ECB
loc_28E9A:
  ; XREF IN: 0x00028E7B(Code_Near_Jump)
  00028E9A  D80436            sub     T2, ST0_55, AC3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00028E9D  053312            || bcc loc_28EB2, AC3 <= #0  ; XREF OUT: 0x00028EB2:loc_28EB2
  00028EA0  80EA24            mov     *AR7-, *AR4-
  00028EA3  80A924            mov     *AR5-, *AR2-
  00028EA6  80E624            mov     *AR7+, *AR4-
  00028EA9  80A524            mov     *AR5+, *AR2-
  00028EAC  C687              mov     T2, *(AR4+T0)
  00028EAE  C747              mov     T3, *(AR2+T0)
  00028EB0  4B19              || b loc_28ECB  ; XREF OUT: 0x00028ECB:loc_28ECB
loc_28EB2:
  ; XREF IN: 0x00028E9D(Code_Near_Jump)
  00028EB2  6633              bcc     loc_28EC0, AC3 <= #0  ; XREF OUT: 0x00028EC0:loc_28EC0
  00028EB4  80E224            mov     *AR7, *AR4-
  00028EB7  80A124            mov     *AR5, *AR2-
  00028EBA  C683              mov     T2, *AR4+
  00028EBC  C743              mov     T3, *AR2+
  00028EBE  4B0B              || b loc_28ECB  ; XREF OUT: 0x00028ECB:loc_28ECB
loc_28EC0:
  ; XREF IN: 0x00028EB2(Code_Near_Jump)
  00028EC0  D80636            sub     T2, ST1_55, AC3  ; XREF OUT: 0x00000006:MMR_ST1_55
  00028EC3  C681              mov     T2, *AR4
  00028EC5  9EC3              xccpart AC3 > #0
  00028EC7  C741              mov     T3, *AR2
  00028EC9  9EC3              xccpart AC3 > #0
loc_28ECB:
  ; XREF IN: 0x00028E98(Code_Near_Jump), 0x00028EB0(Code_Near_Jump), 0x00028EBE(Code_Near_Jump), 0x00028E64(Data_Informational)
  00028ECB  4017              add     #1, T3
  00028ECD  060047            b       loc_28F17  ; XREF OUT: 0x00028F17:loc_28F17
loc_28ED0:
  ; XREF IN: 0x00028E5E(Code_Near_Jump)
  00028ED0  0E0042            rptb    loc_28F15  ; XREF OUT: 0x00028F15:loc_28F15
  00028ED3  F9250138          mov     *AR1- << #1, AC3
  00028ED7  2603              sub     AC0, AC3
  00028ED9  7B000163          add     #1, AC3, T2
  00028EDD  3266              abs     T2
  00028EDF  D80036            sub     T2, IER0, AC3  ; XREF OUT: 0x00000000:MMR_IER0
  00028EE2  3D24              || mov #2, T0
  00028EE4  D80236            sub     T2, IFR0, AC3  ; XREF OUT: 0x00000002:MMR_IFR0
  00028EE7  053312            || bcc loc_28EFC, AC3 <= #0  ; XREF OUT: 0x00028EFC:loc_28EFC
  00028EEA  80EA24            mov     *AR7-, *AR4-
  00028EED  80A924            mov     *AR5-, *AR2-
  00028EF0  80E624            mov     *AR7+, *AR4-
  00028EF3  80A524            mov     *AR5+, *AR2-
  00028EF6  C687              mov     T2, *(AR4+T0)
  00028EF8  C747              mov     T3, *(AR2+T0)
  00028EFA  4B19              || b loc_28F15  ; XREF OUT: 0x00028F15:loc_28F15
loc_28EFC:
  ; XREF IN: 0x00028EE7(Code_Near_Jump)
  00028EFC  6633              bcc     loc_28F0A, AC3 <= #0  ; XREF OUT: 0x00028F0A:loc_28F0A
  00028EFE  80E224            mov     *AR7, *AR4-
  00028F01  80A124            mov     *AR5, *AR2-
  00028F04  C683              mov     T2, *AR4+
  00028F06  C743              mov     T3, *AR2+
  00028F08  4B0B              || b loc_28F15  ; XREF OUT: 0x00028F15:loc_28F15
loc_28F0A:
  ; XREF IN: 0x00028EFC(Code_Near_Jump)
  00028F0A  D80436            sub     T2, ST0_55, AC3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00028F0D  C681              mov     T2, *AR4
  00028F0F  9EC3              xccpart AC3 > #0
  00028F11  C741              mov     T3, *AR2
  00028F13  9EC3              xccpart AC3 > #0
loc_28F15:
  ; XREF IN: 0x00028EFA(Code_Near_Jump), 0x00028F08(Code_Near_Jump), 0x00028ED0(Data_Informational)
  00028F15  4017              add     #1, T3
loc_28F17:
  ; XREF IN: 0x00028E4E(Code_Near_Jump), 0x00028ECD(Code_Near_Jump)
  00028F17  043514            bcc     loc_28F2E, T1 <= #0  ; XREF OUT: 0x00028F2E:loc_28F2E
  00028F1A  7C000195          sub     #1, T1, AR1
  00028F1E  529E              mov     AR1, BRC0
  00028F20  EC20BE            amar    AR0, XAR3  ; XREF OUT: 0x00000020:MMR_AR0
  00028F23  4A84              rptblocal loc_28F2B  ; XREF OUT: 0x00028F2B:loc_28F2B
  00028F25  3D12              || mov #1, AC2
  00028F27  A563              mov     *AR3+, T1
  00028F29  5C25              sfts    AC2, T1, AC0
loc_28F2B:
  ; XREF IN: 0x00028F23(Data_Informational)
  00028F2B  EB0308            mov     AC0, dbl(*AR0+)
loc_28F2E:
  ; XREF IN: 0x00028F17(Code_Near_Jump)
  00028F2E  4E20              aadd    #20h, SP
  00028F30  50F4              popboth XAR7
  00028F32  50D4              popboth XAR5
  00028F34  3A76              pop     T3, T2
  00028F36  4804              ret
