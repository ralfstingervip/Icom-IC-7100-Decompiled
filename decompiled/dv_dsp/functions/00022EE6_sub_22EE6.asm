; ============================================================================
; Function: sub_22EE6
; Address:  0x00022EE6 - 0x00022F67 (size=129 bytes, chunks=1)
; Callers (2):
;   <- 0x00023043 (sub_22FE6) [Code_Near_Call]
;   <- 0x00023057 (sub_22FE6) [Code_Near_Call]
; Callees (3):
;   -> 0x00027260 (sub_27260) [Code_Near_Call]
;   -> 0x0002739A (sub_2739A) [Code_Near_Call]
;   -> 0x0002A837 (sub_2A837) [Code_Near_Call]
; ============================================================================

sub_22EE6:
  ; XREF IN: 0x00023043(Code_Near_Call), 0x00023057(Code_Near_Call)
  00022EE6  9090              mov     XAR1, AC0
  00022EE8  5166              || psh T2
  00022EEA  50D5              pshboth XAR5
  00022EEC  50E5              pshboth XAR6
  00022EEE  EC419E            amar    *AR2, XAR1
  00022EF1  EC81DE            amar    *AR4, XAR5
  00022EF4  EC61EE            amar    *AR3, XAR6
  00022EF7  51F5              || pshboth XAR7
  00022EF9  4EFB              aadd    #-5, SP
  00022EFB  EC08BE            amar    ST3_55, XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  00022EFE  AAAD001C          mov     *AR5(#1Ch), AR2
  00022F02  EC01FE            amar    *AR0, XAR7
  00022F05  2346              || mov T0, T2
  00022F07  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00022F0A  2365              || mov T2, T1
  00022F0C  D8ADAA001B        sub     AR2, *AR5(#1Bh), AR2
  00022F11  A4AD0012          mov     *AR5(#12h), T0
  00022F15  9008              mov     AC0, XAR0
  00022F17  CA04              mov     AR2, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022F19  3D1C              || mov #1, AR4
  00022F1B  EDB5BF            mov     dbl(*(AR5-T1)), XAR3
  00022F1E  EDA1AF            mov     dbl(*AR5), XAR2
  00022F21  6C027260          call    sub_27260  ; XREF OUT: 0x00027260:sub_27260
  00022F25  76001018          mov     #10h, AC1
  00022F29  EBF908            mov     AC0, dbl(+AR7)
  00022F2C  2360              || mov T2, AC0
  00022F2E  EDADBF0010        mov     dbl(*AR5(#10h)), XAR3
  00022F33  104303            add     AC0 << #3, AC1
  00022F36  90B0              mov     XAR3, AC0
  00022F38  ECC18E            amar    *AR6, XAR0
  00022F3B  2510              || add AC1, AC0
  00022F3D  9009              mov     AC0, XAR1
  00022F3F  3D04              || mov #0, T0
  00022F41  6C02739A          call    sub_2739A  ; XREF OUT: 0x0002739A:sub_2739A
  00022F45  A4AD0008          mov     *AR5(#8), T0
  00022F49  EDB98F            mov     dbl(+AR5), XAR0
  00022F4C  EDBD9F            mov     dbl(*(AR5+T0B)), XAR1
  00022F4F  2265              mov     T2, T1
  00022F51  3D1A              || mov #1, AR2
  00022F53  266A              sub     T2, AR2
  00022F55  6C02A837          call    sub_2A837  ; XREF OUT: 0x0002A837:sub_2A837
  00022F59  C4FD              mov     T0, *(AR7+T0B)
  00022F5B  4E05              aadd    #5, SP
  00022F5D  50F4              popboth XAR7
  00022F5F  50E4              popboth XAR6
  00022F61  50D4              popboth XAR5
  00022F63  5062              pop     T2
  00022F65  4804              ret
