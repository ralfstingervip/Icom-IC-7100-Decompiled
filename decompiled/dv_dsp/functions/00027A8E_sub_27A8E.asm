; ============================================================================
; Function: sub_27A8E
; Address:  0x00027A8E - 0x00027AF4 (size=102 bytes, chunks=1)
; Callers (1):
;   <- 0x00027643 (sub_27573) [Code_Near_Call]
; ============================================================================

sub_27A8E:
  ; XREF IN: 0x00027643(Code_Near_Call)
  00027A8E  50D5              pshboth XAR5
  00027A90  AD0D001F          mov     *AR0(#1Fh), AR5
  00027A94  CD0D0020          mov     AR5, *AR0(#20h)
  00027A98  4663              bset    FRCT
  00027A9A  9081              mov     XAR0, AC1
  00027A9C  1701D9            || mov #1Dh, BRC0
  00027A9F  76200058          mov     #2000h, T1
  00027AA3  3C24              mov     #2, T0
  00027AA5  EC31CE00CB2D      amar    *(#word_1965A), XAR4  ; XREF OUT: 0x0001965A:word_1965A
  00027AAB  4AAF              rptblocal loc_27ADC  ; XREF OUT: 0x00027ADC:loc_27ADC
  00027AAD  86851000          mpym    *AR4+, *AR2+, AC0
  00027AB1  86851020          macm    *AR4+, *AR2+, AC0
  00027AB5  86855020          macm    *AR4+, *(AR2-T0), AC0
  00027AB9  86849020          macm    *AR4+, *AR1+, AC0
  00027ABD  86849020          macm    *AR4+, *AR1+, AC0
  00027AC1  8684D020          macm    *AR4+, *(AR1-T0), AC0
  00027AC5  86841020          macm    *AR4+, *AR0+, AC0
  00027AC9  86841020          macm    *AR4+, *AR0+, AC0
  00027ACD  86845020          macm    *AR4+, *(AR0-T0), AC0
  00027AD1  802114            mov     *AR1, *AR2+
  00027AD4  800094            mov     *AR0, *AR1+
  00027AD7  8C03              mov     T1, *AR0+
  00027AD9  C51609            || asub #9, AR4
loc_27ADC:
  ; XREF IN: 0x00027AAB(Data_Informational)
  00027ADC  4405              mov     hi(AC0), T1
  00027ADE  3D00              || mov #0, AC0
  00027AE0  9018              mov     AC1, XAR0
  00027AE2  4662              bclr    FRCT
  00027AE4  C50D001E          mov     T1, *AR0(#1Eh)
  00027AE8  C50D001F          mov     T1, *AR0(#1Fh)
  00027AEC  A913              mov     *AR0(short(#1)), AR1
  00027AEE  C901              mov     AR1, *AR0
  00027AF0  50D4              popboth XAR5
  00027AF2  4804              ret
