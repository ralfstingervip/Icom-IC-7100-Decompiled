; ============================================================================
; Function: sub_24618
; Address:  0x00024618 - 0x00024641 (size=41 bytes, chunks=1)
; Callers (2):
;   <- 0x000248D5 (sub_24804) [Code_Near_Call]
;   <- 0x0002493F (sub_24804) [Code_Near_Call]
; ============================================================================

sub_24618:
  ; XREF IN: 0x000248D5(Code_Near_Call), 0x0002493F(Code_Near_Call)
  00024618  4EFF              aadd    #-1, SP
  0002461A  043B1C            bcc     loc_24639, AR3 <= #0  ; XREF OUT: 0x00024639:loc_24639
  0002461D  C500              mov     T1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002461F  431B              || sub #1, AR3
  00024621  52BE              mov     AR3, BRC0
  00024623  EC00CE            amar    IER0, XAR4  ; XREF OUT: 0x00000000:MMR_IER0
  00024626  B423              amar    *AR1+
  00024628  4A88              rptblocal loc_24634  ; XREF OUT: 0x00024634:loc_24634
  0002462A  4763              || bset FRCT
  0002462C  8680A004          mpym    *AR4, uns(*AR1-), AC0
  00024630  86809040          macm    *AR4, *AR1+, AC0 >> #16
loc_24634:
  ; XREF IN: 0x00024628(Data_Informational)
  00024634  EB0308            mov     AC0, dbl(*AR0+)
  00024637  4129              || add #2, AR1
loc_24639:
  ; XREF IN: 0x0002461A(Code_Near_Jump)
  00024639  4662              bclr    FRCT
  0002463B  24A4              add     AR2, T0
  0002463D  4E01              aadd    #1, SP
  0002463F  4804              ret
