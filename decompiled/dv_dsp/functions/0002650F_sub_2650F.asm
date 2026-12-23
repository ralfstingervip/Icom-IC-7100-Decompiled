; ============================================================================
; Function: sub_2650F
; Address:  0x0002650F - 0x00026543 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0x0002387F (sub_23560) [Code_Near_Call]
; ============================================================================

sub_2650F:
  ; XREF IN: 0x0002387F(Code_Near_Call)
  0002650F  043A2B            bcc     loc_2653D, AR2 <= #0  ; XREF OUT: 0x0002653D:loc_2653D
  00026512  421A              sub     #1, AR2
  00026514  52AE              mov     AR2, BRC0
  00026516  3C02              mov     #0, AC2
  00026518  5340              || mov T0, hi(AC0)
  0002651A  4693              bset    SATD
  0002651C  4A98              rptblocal loc_26538  ; XREF OUT: 0x00026538:loc_26538
  0002651E  5DC5              || sfts AC0, T1, AC3
  00026520  4424              mov     hi(AC2), T0
  00026522  B133              mov     *AR1(short(#1)) << #16, AC1
  00026524  4762              || bclr FRCT
  00026526  ED2308            mov     dbl(*AR1+), AC0
  00026529  115700            || sftl AC1, #0
  0002652C  5850              mpy     T0, AC1
  0002652E  105531            sfts    AC1, #-15
  00026531  4763              || bset FRCT
  00026533  5640              mac     AC0, T0, AC1, AC1
  00026535  ED0150            add     dbl(*AR0), AC1
loc_26538:
  ; XREF IN: 0x0002651C(Data_Informational)
  00026538  EB0318            mov     AC1, dbl(*AR0+)
  0002653B  2532              || add AC3, AC2
loc_2653D:
  ; XREF IN: 0x0002650F(Code_Near_Jump)
  0002653D  4692              bclr    SATD
  0002653F  4662              bclr    FRCT
  00026541  4804              ret
