; ============================================================================
; Function: sub_25AB1
; Address:  0x00025AB1 - 0x00025B0D (size=92 bytes, chunks=1)
; Callers (1):
;   <- 0x00025E1E (sub_25D72) [Code_Near_Call]
; ============================================================================

sub_25AB1:
  ; XREF IN: 0x00025E1E(Code_Near_Call)
  00025AB1  46A3              bset    M40
  00025AB3  4663              bset    FRCT
  00025AB5  EC317E00C65A      amar    *(#word_18CB4), XCDP  ; XREF OUT: 0x00018CB4:word_18CB4
  00025ABB  D10103            mpym    *AR0, *(CDP+T0), AC0
  00025ABE  907B              mov     XCDP, XAR3
  00025AC0  7B0080BB          add     #80h, AR3
  00025AC4  3867              psh     T2, T3
  00025AC6  46F4              bclr    ARMS
  00025AC8  22A6              mov     AR2, T2
  00025ACA  7C0001A5          sub     #1, T1, AR2
  00025ACE  52AE              mov     AR2, BRC0
  00025AD0  909A              mov     XAR1, XAR2
  00025AD2  3C35              mov     #3, T1
  00025AD4  A767              mov     *(AR3+T0), T3
  00025AD6  D34317            mpym    *AR2+, T3, AC1
  00025AD9  5E80              nop_16
  00025ADB  21                || nop
  00025ADC  4A9F              rptblocal loc_25AFF  ; XREF OUT: 0x00025AFF:loc_25AFF
  00025ADE  5F80              || nop_16
  00025AE0  82589710          mac     *(AR2-T1), *(CDP+T0), AC1
  00025AE4  D5250C            masm    *AR1-, T3, AC0
  00025AE7  8D01BE            add     *AR0 << #16, AC0, AC2
  00025AEA  A724              || mov *(AR3+T0), T3
  00025AEC  8D001E            sub     AC0, *AR0 << #16, AC3
  00025AEF  E736A8            || mov hi(AC2 << T2), *AR0+
  00025AF2  20                nop
  00025AF3  8D009E            add     *AR0 << #16, AC1, AC2
  00025AF6  E764E8            || mov hi(AC3 << T2), *AR1+
  00025AF9  8D001E            sub     *AR0 << #16, AC1, AC3
  00025AFC  E775A8            || mov hi(AC2 << T2), *AR0+
loc_25AFF:
  ; XREF IN: 0x00025ADC(Data_Informational)
  00025AFF  8744ED0C          mpym    *AR2+, T3, AC1
  00025B03  46F5              bset    ARMS
  00025B05  4662              bclr    FRCT
  00025B07  46A2              bclr    M40
  00025B09  3A67              pop     T2, T3
  00025B0B  4804              ret
