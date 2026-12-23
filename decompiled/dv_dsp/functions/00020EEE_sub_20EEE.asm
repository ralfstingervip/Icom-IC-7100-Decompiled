; ============================================================================
; Function: sub_20EEE
; Address:  0x00020EEE - 0x00020F5B (size=109 bytes, chunks=1)
; Callers (2):
;   <- 0x00021114 (sub_210AF) [Code_Near_Call]
;   <- 0x000211C3 (sub_210AF) [Code_Near_Call]
; Callees (1):
;   -> 0x0002A629 (sub_2A629) [Code_Near_Call]
; ============================================================================

sub_20EEE:
  ; XREF IN: 0x00021114(Code_Near_Call), 0x000211C3(Code_Near_Call)
  00020EEE  3876              psh     T3, T2
  00020EF0  50D5              pshboth XAR5
  00020EF2  50E5              pshboth XAR6
  00020EF4  50F5              pshboth XAR7
  00020EF6  EC41DE            amar    *AR2, XAR5
  00020EF9  2351              || mov T1, AC1
  00020EFB  90D0              mov     XAR5, AC0
  00020EFD  4EFC              aadd    #-4, SP
  00020EFF  EC21FE            amar    *AR1, XAR7
  00020F02  2347              || mov T0, T3
  00020F04  EC01EE            amar    *AR0, XAR6
  00020F07  23B6              || mov AR3, T2
  00020F09  EC029E            amar    IFR0, XAR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00020F0C  5110              || sftl AC1, #1
  00020F0E  C702              mov     T3, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00020F10  2510              || add AC1, AC0
  00020F12  9008              mov     AC0, XAR0
  00020F14  3D74              || mov #7, T0
  00020F16  6C02A629          call    sub_2A629  ; XREF OUT: 0x0002A629:sub_2A629
  00020F1A  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020F1D  2361              || mov T2, AC1
  00020F1F  90D0              mov     XAR5, AC0
  00020F21  C700              mov     T3, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00020F23  5110              || sftl AC1, #1
  00020F25  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00020F28  2510              || add AC1, AC0
  00020F2A  9008              mov     AC0, XAR0
  00020F2C  3D74              || mov #7, T0
  00020F2E  6C02A629          call    sub_2A629  ; XREF OUT: 0x0002A629:sub_2A629
  00020F32  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00020F34  A400              mov     IER0, T0  ; XREF OUT: 0x00000000:MMR_IER0
  00020F36  2E94              max     AR1, T0
  00020F38  D80254            sub     T0, IFR0, T1  ; XREF OUT: 0x00000002:MMR_IFR0
  00020F3B  ED0418            mov     dbl(ST0_55), AC1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020F3E  D80054            sub     T0, IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  00020F41  5D55              || sfts AC1, T1
  00020F43  EB0418            mov     AC1, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020F46  ED0418            mov     dbl(ST0_55), AC1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020F49  5D05              || sfts AC0, T1
  00020F4B  8BE3              mov     hi(AC0), *AR7
  00020F4D  0CBD              || mov hi(AC1), *AR6
  00020F4F  4E04              aadd    #4, SP
  00020F51  50F4              popboth XAR7
  00020F53  50E4              popboth XAR6
  00020F55  50D4              popboth XAR5
  00020F57  3A76              pop     T3, T2
  00020F59  4804              ret
