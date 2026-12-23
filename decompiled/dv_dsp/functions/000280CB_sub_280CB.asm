; ============================================================================
; Function: sub_280CB
; Address:  0x000280CB - 0x0002814E (size=131 bytes, chunks=1)
; Callers (1):
;   <- 0x0002AFBF (sub_2AF19) [Code_Near_Call]
; ============================================================================

sub_280CB:
  ; XREF IN: 0x0002AFBF(Code_Near_Call)
  000280CB  3876              psh     T3, T2
  000280CD  763333A8          mov     #3333h, AR2
  000280D1  A521              mov     *AR1, T1
  000280D3  13A440            || cmp AR2 < T0, TC1
  000280D6  046456            bcc     loc_2812F, TC1  ; XREF OUT: 0x0002812F:loc_2812F
  000280D9  76199AA8          mov     #199Ah, AR2
  000280DD  12A440            cmp     AR2 < T0, TC1
  000280E0  67E4              bcc     loc_280F1, TC1  ; XREF OUT: 0x000280F1:loc_280F1
  000280E2  761111A8          mov     #1111h, AR2
  000280E6  12A440            cmp     AR2 < T0, TC1
  000280E9  3C2A              mov     #2, AR2
  000280EB  3C1A              mov     #1, AR2
  000280ED  9EE4              xccpart TC1
  000280EF  4A02              b       loc_280F3  ; XREF OUT: 0x000280F3:loc_280F3
loc_280F1:
  ; XREF IN: 0x000280E0(Code_Near_Jump)
  000280F1  3C0A              mov     #0, AR2
loc_280F3:
  ; XREF IN: 0x000280EF(Code_Near_Jump)
  000280F3  7B0001BA          add     #1, AR2, AR3
  000280F7  52B0              mov     AR3, hi(AC0)
  000280F9  7ACCCC1A          mov     #-3334h << #16, AC1
  000280FD  105700            sftl    AC1, #0
  00028100  5800              mpy     T0, AC0
  00028102  100510            sfts    AC0, #16
  00028105  5616              mas     T1, AC1, AC0
  00028107  440C              mov     hi(AC0), AR4
  00028109  14A080            aadd    AR2, AR0
  0002810C  4763              || bset FRCT
  0002810E  EC13BE            amar    *AR0(short(#1)), XAR3
  00028111  52AE              mov     AR2, BRC0
  00028113  5241              mov     T0, hi(AC1)
  00028115  4693              bset    SATD
  00028117  79E20070          mpyk    #-1E00h, AC1, AC3
  0002811B  0E000D            rptb    loc_2812B  ; XREF OUT: 0x0002812B:loc_2812B
  0002811E  B165              mov     *AR3- << #16, AC1
  00028120  2431              add     AC3, AC1
  00028122  A701              mov     *AR0, T3
  00028124  4516              || mov hi(AC1), T2
  00028126  127860            cmp     T3 >= T2, TC1
  00028129  264C              sub     T0, AR4
loc_2812B:
  ; XREF IN: 0x0002811B(Data_Informational)
  0002812B  C605              mov     T2, *AR0-
  0002812D  9EF4              xccpart !TC1
loc_2812F:
  ; XREF IN: 0x000280D6(Code_Near_Jump)
  0002812F  7AE6660A          mov     #-199Ah << #16, AC0
  00028133  4662              bclr    FRCT
  00028135  114700            || sftl AC0, #0, AC1
  00028138  7ACCCC0A          mov     #-3334h << #16, AC0
  0002813C  4692              bclr    SATD
  0002813E  110700            || sftl AC0, #0
  00028141  5800              mpy     T0, AC0
  00028143  10053D            sfts    AC0, #-3
  00028146  5614              mac     AC1, T1, AC0, AC0
  00028148  3A76              pop     T3, T2
  0002814A  BC21              mov     hi(AC0), *AR1
  0002814C  4904              || ret
