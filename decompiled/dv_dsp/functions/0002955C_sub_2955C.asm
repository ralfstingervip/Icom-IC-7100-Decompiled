; ============================================================================
; Function: sub_2955C
; Address:  0x0002955C - 0x0002961C (size=192 bytes, chunks=1)
; Callers (1):
;   <- 0x000257EB (sub_2577F) [Code_Near_Call]
; ============================================================================

sub_2955C:
  ; XREF IN: 0x000257EB(Code_Near_Call)
  0002955C  3876              psh     T3, T2
  0002955E  4EFB              aadd    #-5, SP
  00029560  2240              mov     T0, AC0
  00029562  108504            sfts    AC0, #4, AC2
  00029565  4763              || bset FRCT
  00029567  10E53F            sfts    AC2, #-1, AC3
  0002956A  47A3              || bset M40
  0002956C  4436              mov     hi(AC3), T2
  0002956E  3C03              mov     #0, AC3
  00029570  4016              add     #1, T2
  00029572  3C17              mov     #1, T3
  00029574  127460            cmp     T3 < T2, TC1
  00029577  4013              add     #1, AC3
  00029579  9EE4              xccpart TC1
  0002957B  4457              sfts    T3, #1
  0002957D  127460            cmp     T3 < T2, TC1
  00029580  4013              add     #1, AC3
  00029582  9EE4              xccpart TC1
  00029584  4457              sfts    T3, #1
  00029586  127460            cmp     T3 < T2, TC1
  00029589  4013              add     #1, AC3
  0002958B  9EE4              xccpart TC1
  0002958D  4457              sfts    T3, #1
  0002958F  127460            cmp     T3 < T2, TC1
  00029592  4013              add     #1, AC3
  00029594  9EE4              xccpart TC1
  00029596  3437              neg     AC3, T3
  00029598  C700              mov     T3, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002959A  10E53F            sfts    AC2, #-1, AC3
  0002959D  76007F78          mov     #7Fh, T3
  000295A1  2423              add     AC2, AC3
  000295A3  4315              || sub #1, T1
  000295A5  700001FF          add     #1 << #15, AC3
  000295A9  535E              || mov T1, BRC0
  000295AB  2236              mov     AC3, T2
  000295AD  5061              sftl    T2, #-1
  000295AF  20                nop
  000295B0  0E005B            rptb    loc_2960E  ; XREF OUT: 0x0002960E:loc_2960E
  000295B3  4434              mov     hi(AC3), T0
  000295B5  2523              || add AC2, AC3
  000295B7  EC41BE            amar    *AR2, XAR3
  000295BA  4535              || mov hi(AC3), T1
  000295BC  3075              min     T3, T1
  000295BE  B467              amar    *(AR3+T0)
  000295C0  2745              || sub T0, T1
  000295C2  B467              amar    *(AR3+T0)
  000295C4  4325              || sub #2, T1
  000295C6  D36306            mpym    *AR3+, T2, AC0
  000295C9  535D              || mov T1, BRC1
  000295CB  F9659018          mov     uns(*AR3-) << #16, AC1
  000295CF  5858              mpy     T2, AC1
  000295D1  2336              || mov AC3, T2
  000295D3  105530            sfts    AC1, #-16
  000295D6  5161              || sftl T2, #-1
  000295D8  2410              add     AC1, AC0
  000295DA  ED6318            mov     dbl(*AR3+), AC1
  000295DD  3500              || neg AC0
  000295DF  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  000295E1  2510              || add AC1, AC0
  000295E3  4A85              rptblocal loc_295EC  ; XREF OUT: 0x000295EC:loc_295EC
  000295E5  5D05              || sfts AC0, T1
  000295E7  ED6318            mov     dbl(*AR3+), AC1
  000295EA  5C55              sfts    AC1, T1
loc_295EC:
  ; XREF IN: 0x000295E3(Data_Informational)
  000295EC  2410              add     AC1, AC0
  000295EE  D36316            mpym    *AR3+, T2, AC1
  000295F1  5C55              sfts    AC1, T1
  000295F3  2410              add     AC1, AC0
  000295F5  F9659018          mov     uns(*AR3-) << #16, AC1
  000295F9  5858              mpy     T2, AC1
  000295FB  105530            sfts    AC1, #-16
  000295FE  5C55              sfts    AC1, T1
  00029600  2410              add     AC1, AC0
  00029602  100900            mant    AC0, AC0
  00029605  EB0308            mov     AC0, dbl(*AR0+)
  00029608  2523              || add AC2, AC3
  0002960A  2236              mov     AC3, T2
  0002960C  2654              sub     T1, T0
loc_2960E:
  ; XREF IN: 0x000295B0(Data_Informational)
  0002960E  C423              mov     T0, *AR1+
  00029610  5161              || sftl T2, #-1
  00029612  46A2              bclr    M40
  00029614  4662              bclr    FRCT
  00029616  4E05              aadd    #5, SP
  00029618  3A76              pop     T3, T2
  0002961A  4804              ret
