; ============================================================================
; Function: sub_29D9B
; Address:  0x00029D9B - 0x00029EAB (size=272 bytes, chunks=1)
; Callers (2):
;   <- 0x00021BE3 (sub_21BC1) [Code_Near_Call]
;   <- 0x00021C8E (sub_21BC1) [Code_Near_Call]
; Callees (1):
;   -> 0x0002400E (sub_2400E) [Code_Near_Call]
; ============================================================================

sub_29D9B:
  ; XREF IN: 0x00021BE3(Code_Near_Call), 0x00021C8E(Code_Near_Call)
  00029D9B  3876              psh     T3, T2
  00029D9D  50D5              pshboth XAR5
  00029D9F  50E5              pshboth XAR6
  00029DA1  50F5              pshboth XAR7
  00029DA3  EC21DE            amar    *AR1, XAR5
  00029DA6  4EFE              aadd    #-2, SP
  00029DA8  EC41EE            amar    *AR2, XAR6
  00029DAB  2347              || mov T0, T3
  00029DAD  EC01FE            amar    *AR0, XAR7
  00029DB0  2356              || mov T1, T2
  00029DB2  6C02400E          call    sub_2400E  ; XREF OUT: 0x0002400E:sub_2400E
  00029DB6  2270              mov     T3, AC0
  00029DB8  230A              || mov AC0, AR2
  00029DBA  100509            sfts    AC0, #9
  00029DBD  5C49              sfts    AC0, T2, AC1
  00029DBF  1A0001            or      #0, AC1, AC0
  00029DC2  10853F            sfts    AC0, #-1, AC2
  00029DC5  EB0028            mov     AC2, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00029DC8  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00029DCA  3D2B              || mov #2, AR3
  00029DCC  4019              add     #1, AR1
  00029DCE  1294B0            cmp     AR1 < AR3, TC1
  00029DD1  046422            bcc     loc_29DF6, TC1  ; XREF OUT: 0x00029DF6:loc_29DF6
  00029DD4  12B890            cmp     AR3 >= AR1, TC1
  00029DD7  046418            bcc     loc_29DF2, TC1  ; XREF OUT: 0x00029DF2:loc_29DF2
  00029DDA  3C4B              mov     #4, AR3
  00029DDC  12B890            cmp     AR3 >= AR1, TC1
  00029DDF  66E4              bcc     loc_29DEE, TC1  ; XREF OUT: 0x00029DEE:loc_29DEE
  00029DE1  3C8B              mov     #8, AR3
  00029DE3  12B490            cmp     AR3 < AR1, TC1
  00029DE6  3C39              mov     #3, AR1
  00029DE8  3C49              mov     #4, AR1
  00029DEA  9EE4              xccpart TC1
  00029DEC  4A0A              b       loc_29DF8  ; XREF OUT: 0x00029DF8:loc_29DF8
loc_29DEE:
  ; XREF IN: 0x00029DDF(Code_Near_Jump)
  00029DEE  4A06              b       loc_29DF8  ; XREF OUT: 0x00029DF8:loc_29DF8
  00029DF0  3D29              || mov #2, AR1
loc_29DF2:
  ; XREF IN: 0x00029DD7(Code_Near_Jump)
  00029DF2  4A02              b       loc_29DF8  ; XREF OUT: 0x00029DF8:loc_29DF8
  00029DF4  3D19              || mov #1, AR1
loc_29DF6:
  ; XREF IN: 0x00029DD1(Code_Near_Jump)
  00029DF6  3C09              mov     #0, AR1
loc_29DF8:
  ; XREF IN: 0x00029DEC(Code_Near_Jump), 0x00029DEE(Code_Near_Jump), 0x00029DF2(Code_Near_Jump)
  00029DF8  4693              bset    SATD
  00029DFA  11553E            || sfts AC1, #-2
  00029DFD  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  00029E03  3412              neg     AC1, AC2
  00029E05  90B1              mov     XAR3, AC1
  00029E07  4792              || bclr SATD
  00029E09  2421              add     AC2, AC1
  00029E0B  643A              bcc     loc_29E15, AR2 <= #0  ; XREF OUT: 0x00029E15:loc_29E15
  00029E0D  421A              sub     #1, AR2
  00029E0F  52AC              mov     AR2, CSR
  00029E11  4800              rpt     CSR
  00029E13  2401              add     AC0, AC1
loc_29E15:
  ; XREF IN: 0x00029E0B(Code_Near_Jump)
  00029E15  EBC118            mov     AC1, dbl(*AR6)
  00029E18  ED0050            add     dbl(IER0), AC1  ; XREF OUT: 0x00000000:MMR_IER0
  00029E1B  451B              || mov hi(AC1), AR3
  00029E1D  441C              mov     hi(AC1), AR4
  00029E1F  76008058          mov     #80h, T1
  00029E23  451A              || mov hi(AC1), AR2
  00029E25  1254C0            cmp     T1 < AR4, TC1
  00029E28  26BA              sub     AR3, AR2
  00029E2A  3D00              || mov #0, AC0
  00029E2C  046434            bcc     loc_29E63, TC1  ; XREF OUT: 0x00029E63:loc_29E63
loc_29E2F:
  ; XREF IN: 0x00029E60(Code_Near_Jump)
  00029E2F  043A19            bcc     loc_29E4B, AR2 <= #0  ; XREF OUT: 0x00029E4B:loc_29E4B
  00029E32  421A              sub     #1, AR2
  00029E34  52AE              mov     AR2, BRC0
  00029E36  23B2              || mov AR3, AC2
  00029E38  90D3              mov     XAR5, AC3
  00029E3A  5020              sftl    AC2, #1
  00029E3C  2423              add     AC2, AC3
  00029E3E  903B              mov     AC3, XAR3
  00029E40  4A85              rptblocal loc_29E49  ; XREF OUT: 0x00029E49:loc_29E49
  00029E42  3595              || neg AR1, T1
  00029E44  ED6328            mov     dbl(*AR3+), AC2
  00029E47  5CA5              sfts    AC2, T1
loc_29E49:
  ; XREF IN: 0x00029E40(Data_Informational)
  00029E49  2420              add     AC2, AC0
loc_29E4B:
  ; XREF IN: 0x00029E2F(Code_Near_Jump)
  00029E4B  ED0050            add     dbl(IER0), AC1  ; XREF OUT: 0x00000000:MMR_IER0
  00029E4E  ED0050            add     dbl(IER0), AC1  ; XREF OUT: 0x00000000:MMR_IER0
  00029E51  451B              || mov hi(AC1), AR3
  00029E53  441C              mov     hi(AC1), AR4
  00029E55  76008058          mov     #80h, T1
  00029E59  451A              || mov hi(AC1), AR2
  00029E5B  1258C0            cmp     T1 >= AR4, TC1
  00029E5E  26BA              sub     AR3, AR2
  00029E60  0464CC            bcc     loc_29E2F, TC1  ; XREF OUT: 0x00029E2F:loc_29E2F
loc_29E63:
  ; XREF IN: 0x00029E2C(Code_Near_Jump)
  00029E63  760080A8          mov     #80h, AR2
  00029E67  12B8A0            cmp     AR3 >= AR2, TC1
  00029E6A  04641D            bcc     loc_29E8A, TC1  ; XREF OUT: 0x00029E8A:loc_29E8A
  00029E6D  76007FA8          mov     #7Fh, AR2
  00029E71  26BA              sub     AR3, AR2
  00029E73  52AE              mov     AR2, BRC0
  00029E75  23B2              || mov AR3, AC2
  00029E77  90D1              mov     XAR5, AC1
  00029E79  5020              sftl    AC2, #1
  00029E7B  2421              add     AC2, AC1
  00029E7D  901D              mov     AC1, XAR5
  00029E7F  4A85              rptblocal loc_29E88  ; XREF OUT: 0x00029E88:loc_29E88
  00029E81  3595              || neg AR1, T1
  00029E83  EDA318            mov     dbl(*AR5+), AC1
  00029E86  5C55              sfts    AC1, T1
loc_29E88:
  ; XREF IN: 0x00029E7F(Data_Informational)
  00029E88  2410              add     AC1, AC0
loc_29E8A:
  ; XREF IN: 0x00029E6A(Code_Near_Jump)
  00029E8A  E6E100            mov     #0, *AR7
  00029E8D  9E80              xccpart AC0 == #0
  00029E8F  6600              bcc     loc_29E9D, AC0 == #0  ; XREF OUT: 0x00029E9D:loc_29E9D
  00029E91  104500            sfts    AC0, #0, AC1
  00029E94  101810            exp     AC1, T1
  00029E97  2659              sub     T1, AR1
  00029E99  C9E1              mov     AR1, *AR7
  00029E9B  5D05              || sfts AC0, T1
loc_29E9D:
  ; XREF IN: 0x00029E8F(Code_Near_Jump)
  00029E9D  4E02              aadd    #2, SP
  00029E9F  4404              mov     hi(AC0), T0
  00029EA1  51F4              || popboth XAR7
  00029EA3  50E4              popboth XAR6
  00029EA5  50D4              popboth XAR5
  00029EA7  3A76              pop     T3, T2
  00029EA9  4804              ret
