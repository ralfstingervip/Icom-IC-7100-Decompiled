; ============================================================================
; Function: sub_26A31
; Address:  0x00026A31 - 0x00026B22 (size=241 bytes, chunks=1)
; Callers (1):
;   <- 0x00026C4E (sub_26BD1) [Code_Near_Call]
; Callees (2):
;   -> 0x0002AA2C (sub_2AA2C) [Code_Near_Call]
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
; ============================================================================

sub_26A31:
  ; XREF IN: 0x00026C4E(Code_Near_Call)
  00026A31  3876              psh     T3, T2
  00026A33  50D5              pshboth XAR5
  00026A35  50E5              pshboth XAR6
  00026A37  EC21DE            amar    *AR1, XAR5
  00026A3A  51F5              || pshboth XAR7
  00026A3C  4EFE              aadd    #-2, SP
  00026A3E  EC81EE            amar    *AR4, XAR6
  00026A41  EB0085            mov     XAR0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00026A44  043428            bcc     loc_26A6F, T0 <= #0  ; XREF OUT: 0x00026A6F:loc_26A6F
  00026A47  7C0001C4          sub     #1, T0, AR4
  00026A4B  52CE              mov     AR4, BRC0
  00026A4D  4A9E              rptblocal loc_26A6D  ; XREF OUT: 0x00026A6D:loc_26A6D
  00026A4F  A043              mov     *AR2+, AC0
  00026A51  D86310            sub     AC0, *AR3+, AC1
  00026A54  3D00              || mov #0, AC0
  00026A56  7E800000          or      #8000h, AC0, AC0
  00026A5A  121800            cmp     AC1 >= AC0, TC1
  00026A5D  76800108          mov     #-7FFFh, AC0
  00026A61  9EF4              xccpart !TC1
  00026A63  2E10              max     AC1, AC0
  00026A65  9EF4              xccpart !TC1
  00026A67  767FFF08          mov     #7FFFh, AC0
  00026A6B  9EE4              xccpart TC1
loc_26A6D:
  ; XREF IN: 0x00026A4D(Data_Informational)
  00026A6D  C023              mov     AC0, *AR1+
loc_26A6F:
  ; XREF IN: 0x00026A44(Code_Near_Jump)
  00026A6F  ED00FF            mov     dbl(IER0), XAR7  ; XREF OUT: 0x00000000:MMR_IER0
  00026A72  3C46              mov     #4, T2
loc_26A74:
  ; XREF IN: 0x00026AA0(Code_Near_Jump)
  00026A74  A7C3              mov     *AR6+, T3
  00026A76  3D65              || mov #6, T1
  00026A78  ECA18E            amar    *AR5, XAR0
  00026A7B  2374              || mov T3, T0
  00026A7D  6C02AA2C          call    sub_2AA2C  ; XREF OUT: 0x0002AA2C:sub_2AA2C
  00026A81  A9B3              mov     *AR5(short(#1)), AR1
  00026A83  80A384            mov     *AR5, *AR7
  00026A86  ECA18E            amar    *AR5, XAR0
  00026A89  3D04              || mov #0, T0
  00026A8B  7C000657          sub     #6, T3, T1
  00026A8F  8CF3891406        mov     AR1, *AR7(short(#1))
  00026A94  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00026A98  4216              sub     #1, T2
  00026A9A  1402F4            aadd    #2, AR7
  00026A9D  1570D8            || aadd T3, AR5
  00026AA0  0416D1            bcc     loc_26A74, T2 != #0  ; XREF OUT: 0x00026A74:loc_26A74
  00026AA3  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00026AA6  160039            mov     #3, BRC0
  00026AA9  0E005A            rptb    loc_26B06  ; XREF OUT: 0x00026B06:loc_26B06
  00026AAC  7AB5040A          mov     #-4AFCh << #16, AC0
  00026AB0  A961              mov     *AR3, AR1
  00026AB2  104700            sftl    AC0, #0, AC1
  00026AB5  A573              mov     *AR3(short(#1)), T1
  00026AB7  5390              || mov AR1, hi(AC0)
  00026AB9  10053F            sfts    AC0, #-1
  00026ABC  5614              mac     AC1, T1, AC0, AC0
  00026ABE  3C00              mov     #0, AC0
  00026AC0  114531            || sfts AC0, #-15, AC1
  00026AC3  7E800000          or      #8000h, AC0, AC0
  00026AC7  121800            cmp     AC1 >= AC0, TC1
  00026ACA  76800108          mov     #-7FFFh, AC0
  00026ACE  9EF4              xccpart !TC1
  00026AD0  2E10              max     AC1, AC0
  00026AD2  9EF4              xccpart !TC1
  00026AD4  767FFF08          mov     #7FFFh, AC0
  00026AD8  9EE4              xccpart TC1
  00026ADA  C061              mov     AC0, *AR3
  00026ADC  7AB5040A          mov     #-4AFCh << #16, AC0
  00026AE0  104700            sftl    AC0, #0, AC1
  00026AE3  5290              mov     AR1, hi(AC0)
  00026AE5  10053F            sfts    AC0, #-1
  00026AE8  5616              mas     T1, AC1, AC0
  00026AEA  3C00              mov     #0, AC0
  00026AEC  114531            || sfts AC0, #-15, AC1
  00026AEF  7E800000          or      #8000h, AC0, AC0
  00026AF3  121800            cmp     AC1 >= AC0, TC1
  00026AF6  76800108          mov     #-7FFFh, AC0
  00026AFA  9EF4              xccpart !TC1
  00026AFC  2E10              max     AC1, AC0
  00026AFE  9EF4              xccpart !TC1
  00026B00  767FFF08          mov     #7FFFh, AC0
  00026B04  9EE4              xccpart TC1
loc_26B06:
  ; XREF IN: 0x00026AA9(Data_Informational)
  00026B06  8C73B01402        mov     AC0, *AR3(short(#1))
  00026B0B  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00026B0E  3C85              mov     #8, T1
  00026B10  3C84              mov     #8, T0
  00026B12  6C02AA2C          call    sub_2AA2C  ; XREF OUT: 0x0002AA2C:sub_2AA2C
  00026B16  4E02              aadd    #2, SP
  00026B18  50F4              popboth XAR7
  00026B1A  50E4              popboth XAR6
  00026B1C  50D4              popboth XAR5
  00026B1E  3A76              pop     T3, T2
  00026B20  4804              ret
