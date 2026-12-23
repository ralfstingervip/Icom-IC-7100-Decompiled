; ============================================================================
; Function: sub_278FD
; Address:  0x000278FD - 0x000279B2 (size=181 bytes, chunks=1)
; Callees (2):
;   -> 0x0002AA2C (sub_2AA2C) [Code_Near_Call]
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
; ============================================================================

sub_278FD:
  000278FD  3876              psh     T3, T2
  000278FF  50D5              pshboth XAR5
  00027901  50E5              pshboth XAR6
  00027903  50F5              pshboth XAR7
  00027905  4EFE              aadd    #-2, SP
  00027907  EC21DE            amar    *AR1, XAR5
  0002790A  EB0085            mov     XAR0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0002790D  04341B            bcc     loc_2792B, T0 <= #0  ; XREF OUT: 0x0002792B:loc_2792B
  00027910  7C000154          sub     #1, T0, T1
  00027914  525E              mov     T1, BRC0
  00027916  76800148          mov     #-7FFFh, T0
  0002791A  767FFF58          mov     #7FFFh, T1
  0002791E  4A89              rptblocal loc_27929  ; XREF OUT: 0x00027929:loc_27929
  00027920  A043              mov     *AR2+, AC0
  00027922  D86300            sub     AC0, *AR3+, AC0
  00027925  3050              min     T1, AC0
  00027927  2E40              max     T0, AC0
loc_27929:
  ; XREF IN: 0x0002791E(Data_Informational)
  00027929  C023              mov     AC0, *AR1+
loc_2792B:
  ; XREF IN: 0x0002790D(Code_Near_Jump)
  0002792B  3C47              mov     #4, T3
  0002792D  ED00FF            mov     dbl(IER0), XAR7  ; XREF OUT: 0x00000000:MMR_IER0
  00027930  EC81EE            amar    *AR4, XAR6
loc_27933:
  ; XREF IN: 0x0002795F(Code_Near_Jump)
  00027933  A6C3              mov     *AR6+, T2
  00027935  3D65              || mov #6, T1
  00027937  ECA18E            amar    *AR5, XAR0
  0002793A  2364              || mov T2, T0
  0002793C  6C02AA2C          call    sub_2AA2C  ; XREF OUT: 0x0002AA2C:sub_2AA2C
  00027940  80A384            mov     *AR5, *AR7
  00027943  ECA18E            amar    *AR5, XAR0
  00027946  A9B3              mov     *AR5(short(#1)), AR1
  00027948  3D04              || mov #0, T0
  0002794A  7C000656          sub     #6, T2, T1
  0002794E  8CF3891406        mov     AR1, *AR7(short(#1))
  00027953  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00027957  4217              sub     #1, T3
  00027959  1402F4            aadd    #2, AR7
  0002795C  1560D8            || aadd T2, AR5
  0002795F  0417D1            bcc     loc_27933, T3 != #0  ; XREF OUT: 0x00027933:loc_27933
  00027962  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00027965  76800148          mov     #-7FFFh, T0
  00027969  767FFF68          mov     #7FFFh, T2
  0002796D  7AB5040A          mov     #-4AFCh << #16, AC0
  00027971  104700            sftl    AC0, #0, AC1
  00027974  160039            mov     #3, BRC0
  00027977  4AA0              rptblocal loc_27999  ; XREF OUT: 0x00027999:loc_27999
  00027979  A961              mov     *AR3, AR1
  0002797B  A573              mov     *AR3(short(#1)), T1
  0002797D  5390              || mov AR1, hi(AC0)
  0002797F  10053F            sfts    AC0, #-1
  00027982  108500            sfts    AC0, #0, AC2
  00027985  5614              mac     AC1, T1, AC0, AC0
  00027987  100531            sfts    AC0, #-15
  0002798A  3060              min     T2, AC0
  0002798C  2E40              max     T0, AC0
  0002798E  C063              mov     AC0, *AR3+
  00027990  5696              mas     T1, AC1, AC2
  00027992  10A531            sfts    AC2, #-15
  00027995  3062              min     T2, AC2
  00027997  2E42              max     T0, AC2
loc_27999:
  ; XREF IN: 0x00027977(Data_Informational)
  00027999  C263              mov     AC2, *AR3+
  0002799B  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002799E  3C85              mov     #8, T1
  000279A0  3C84              mov     #8, T0
  000279A2  6C02AA2C          call    sub_2AA2C  ; XREF OUT: 0x0002AA2C:sub_2AA2C
  000279A6  4E02              aadd    #2, SP
  000279A8  50F4              popboth XAR7
  000279AA  50E4              popboth XAR6
  000279AC  50D4              popboth XAR5
  000279AE  3A76              pop     T3, T2
  000279B0  4804              ret
