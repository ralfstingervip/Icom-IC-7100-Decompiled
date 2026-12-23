; ============================================================================
; Function: sub_26577
; Address:  0x00026577 - 0x000265AA (size=51 bytes, chunks=1)
; Callers (2):
;   <- 0x00023187 (sub_23159) [Code_Near_Call]
;   <- 0x0002334B (sub_231C1) [Code_Near_Call]
; ============================================================================

sub_26577:
  ; XREF IN: 0x00023187(Code_Near_Call), 0x0002334B(Code_Near_Call)
  00026577  5066              psh     T2
  00026579  B101              mov     *AR0 << #16, AC1
  0002657B  ED0108            mov     dbl(*AR0), AC0
  0002657E  3DF5              || mov #0Fh, T1
  00026580  2610              sub     AC1, AC0
  00026582  10050F            sfts    AC0, #15
  00026585  7A00FF44          and     #0FFh << #16, AC1, AC0
  00026589  4506              || mov hi(AC0), T2
  0002658B  4404              mov     hi(AC0), T0
  0002658D  5341              || mov T0, hi(AC1)
  0002658F  105535            sfts    AC1, #-11
  00026592  ED0150            add     dbl(*AR0), AC1
  00026595  8D3C9D            mov     *AR1(T0) << T1, AC0
  00026598  B407              || amar *AR1+
  0002659A  8D3C0D            mov     *AR1(T0) << T1, AC1
  0002659D  EB1718            || mov AC1, dbl(*AR0)
  000265A0  2601              sub     AC0, AC1
  000265A2  4763              || bset FRCT
  000265A4  5618              mac     AC1, T2, AC0, AC0
  000265A6  5062              pop     T2
  000265A8  4804              ret
