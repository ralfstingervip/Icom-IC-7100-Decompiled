; ============================================================================
; Function: sub_2961C
; Address:  0x0002961C - 0x000296D7 (size=187 bytes, chunks=1)
; Callers (1):
;   <- 0x000257B9 (sub_2577F) [Code_Near_Call]
; ============================================================================

sub_2961C:
  ; XREF IN: 0x000257B9(Code_Near_Call)
  0002961C  3876              psh     T3, T2
  0002961E  4EFD              aadd    #-3, SP
  00029620  2240              mov     T0, AC0
  00029622  100505            sfts    AC0, #5
  00029625  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00029628  3C03              mov     #0, AC3
  0002962A  4406              mov     hi(AC0), T2
  0002962C  4016              add     #1, T2
  0002962E  3C17              mov     #1, T3
  00029630  127460            cmp     T3 < T2, TC1
  00029633  4013              add     #1, AC3
  00029635  9EE4              xccpart TC1
  00029637  4457              sfts    T3, #1
  00029639  127460            cmp     T3 < T2, TC1
  0002963C  4013              add     #1, AC3
  0002963E  9EE4              xccpart TC1
  00029640  4457              sfts    T3, #1
  00029642  127460            cmp     T3 < T2, TC1
  00029645  4013              add     #1, AC3
  00029647  9EE4              xccpart TC1
  00029649  4457              sfts    T3, #1
  0002964B  127460            cmp     T3 < T2, TC1
  0002964E  4013              add     #1, AC3
  00029650  9EE4              xccpart TC1
  00029652  3437              neg     AC3, T3
  00029654  10C53F            sfts    AC0, #-1, AC3
  00029657  700001FF          add     #1 << #15, AC3
  0002965B  4434              mov     hi(AC3), T0
  0002965D  2236              mov     AC3, T2
  0002965F  5061              sftl    T2, #-1
  00029661  ED00F0            add     dbl(IER0), AC3  ; XREF OUT: 0x00000000:MMR_IER0
  00029664  B447              amar    *(AR2+T0)
  00029666  4535              || mov hi(AC3), T1
  00029668  B447              amar    *(AR2+T0)
  0002966A  47A3              || bset M40
  0002966C  4663              bset    FRCT
  0002966E  D34326            mpym    *AR2+, T2, AC2
  00029671  3D0C              || mov #0, AR4
  00029673  F9459018          mov     uns(*AR2-) << #16, AC1
  00029677  760080B8          mov     #80h, AR3
  0002967B  5958              || mpy T2, AC1
  0002967D  105530            sfts    AC1, #-16
  00029680  2412              add     AC1, AC2
  00029682  5E80              nop_16
loc_29684:
  ; XREF IN: 0x000296C8(Code_Near_Jump)
  00029684  3420              neg     AC2, AC0
  00029686  2745              || sub T0, T1
  00029688  4225              sub     #2, T1
  0002968A  525E              mov     T1, BRC0
  0002968C  2236              mov     AC3, T2
  0002968E  ED4318            mov     dbl(*AR2+), AC1
  00029691  2410              add     AC1, AC0
  00029693  5C0D              sfts    AC0, T3
  00029695  4A85              rptblocal loc_2969E  ; XREF OUT: 0x0002969E:loc_2969E
  00029697  5161              || sftl T2, #-1
  00029699  ED4318            mov     dbl(*AR2+), AC1
  0002969C  5C5D              sfts    AC1, T3
loc_2969E:
  ; XREF IN: 0x00029695(Data_Informational)
  0002969E  2410              add     AC1, AC0
  000296A0  D34326            mpym    *AR2+, T2, AC2
  000296A3  F9459018          mov     uns(*AR2-) << #16, AC1
  000296A7  5858              mpy     T2, AC1
  000296A9  105530            sfts    AC1, #-16
  000296AC  2412              add     AC1, AC2
  000296AE  5C6D              sfts    AC2, T3, AC1
  000296B0  B483              amar    *AR4+
  000296B2  2510              || add AC1, AC0
  000296B4  100900            mant    AC0, AC0
  000296B7  2674              sub     T3, T0
  000296B9  C423              mov     T0, *AR1+
  000296BB  4534              || mov hi(AC3), T0
  000296BD  EB0308            mov     AC0, dbl(*AR0+)
  000296C0  ED00F0            add     dbl(IER0), AC3  ; XREF OUT: 0x00000000:MMR_IER0
  000296C3  4435              mov     hi(AC3), T1
  000296C5  1254B0            cmp     T1 < AR3, TC1
  000296C8  0464B9            bcc     loc_29684, TC1  ; XREF OUT: 0x00029684:loc_29684
  000296CB  46A2              bclr    M40
  000296CD  4662              bclr    FRCT
  000296CF  22C4              mov     AR4, T0
  000296D1  4E03              aadd    #3, SP
  000296D3  3A76              pop     T3, T2
  000296D5  4804              ret
