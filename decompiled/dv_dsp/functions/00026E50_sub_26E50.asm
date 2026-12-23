; ============================================================================
; Function: sub_26E50
; Address:  0x00026E50 - 0x00026EF4 (size=164 bytes, chunks=1)
; Callers (1):
;   <- 0x00029107 (sub_28FF2) [Code_Near_Call]
; Callees (1):
;   -> 0x0002A6B1 (sub_2A6B1) [Code_Near_Call]
; ============================================================================

sub_26E50:
  ; XREF IN: 0x00029107(Code_Near_Call)
  00026E50  5066              psh     T2
  00026E52  50D5              pshboth XAR5
  00026E54  50F5              pshboth XAR7
  00026E56  2246              mov     T0, T2
  00026E58  4EFD              aadd    #-3, SP
  00026E5A  EC01FE            amar    *AR0, XAR7
  00026E5D  EC21DE            amar    *AR1, XAR5
  00026E60  2360              || mov T2, AC0
  00026E62  EC028E            amar    IFR0, XAR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00026E65  4550              || sfts AC0, #1
  00026E67  EC419E            amar    *AR2, XAR1
  00026E6A  2304              || mov AC0, T0
  00026E6C  6C02A6B1          call    sub_2A6B1  ; XREF OUT: 0x0002A6B1:sub_2A6B1
  00026E70  5260              mov     T2, hi(AC0)
  00026E72  4504              || mov hi(AC0), T0
  00026E74  100910            mant    AC0, AC0
  00026E77  9F90              xccpart AC0 != #0
  00026E79  3CF9              mov     #0Fh, AR1
  00026E7B  1A0010            or      #0, AC0, AC1
  00026E7E  2559              || add T1, AR1
  00026E80  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00026E82  4519              || mov hi(AC1), AR1
  00026E84  129440            cmp     AR1 < T0, TC1
  00026E87  10153F            sfts    AC1, #-1, AC0
  00026E8A  9EF4              xccpart !TC1
  00026E8C  F7000001          add     #1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00026E90  9E74              || xcc !TC1
  00026E92  2242              mov     T0, AC2
  00026E94  2201              mov     AC0, AC1
  00026E96  2C21              xor     AC2, AC1
  00026E98  3222              abs     AC2
  00026E9A  3200              abs     AC0
  00026E9C  4763              || bset FRCT
  00026E9E  C204              mov     AC2, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026EA0  130420            || cmp AC0 < AC2, TC1
  00026EA3  10053F            sfts    AC0, #-1
  00026EA6  00740F            rptcc   #0Fh, !TC1
  00026EA9  DE0403            subc    ST0_55, AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026EAC  3C00              mov     #0, AC0
  00026EAE  9EE4              xccpart TC1
  00026EB0  3400              neg     AC0
  00026EB2  9EA1              xccpart AC1 < #0
  00026EB4  2209              mov     AC0, AR1
  00026EB6  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00026EB8  5390              || mov AR1, hi(AC0)
  00026EBA  D80099            sub     AR1, IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00026EBD  3C05              mov     #0, T1
  00026EBF  EC31BE00C64E      amar    *(#word_18C9C), XAR3  ; XREF OUT: 0x00018C9C:word_18C9C
  00026EC5  100910            mant    AC0, AC0
  00026EC8  9F90              xccpart AC0 != #0
  00026ECA  D36350            mpymr   *AR3+, AC0, AC1
  00026ECD  DE6354            add     *AR3+ << #16, AC1
  00026ED0  2559              || add T1, AR1
  00026ED2  B163              mov     *AR3+ << #16, AC1
  00026ED4  4515              || mov hi(AC1), T1
  00026ED6  EC0098            btst    @0, AR1, TC1
  00026ED9  5817              macr    AC0, T1, AC1, AC0
  00026EDB  4119              || add #1, AR1
  00026EDD  D36140            mpymr   *AR3, AC0
  00026EE0  9EE4              xccpart TC1
  00026EE2  4449              sfts    AR1, #-1
  00026EE4  BCE1              mov     hi(AC0), *AR7
  00026EE6  4762              || bclr FRCT
  00026EE8  C9A1              mov     AR1, *AR5
  00026EEA  4E03              aadd    #3, SP
  00026EEC  50F4              popboth XAR7
  00026EEE  50D4              popboth XAR5
  00026EF0  5062              pop     T2
  00026EF2  4804              ret
