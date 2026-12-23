; ============================================================================
; Function: sub_24641
; Address:  0x00024641 - 0x00024674 (size=51 bytes, chunks=1)
; Callers (2):
;   <- 0x00024975 (sub_24804) [Code_Near_Call]
;   <- 0x00024994 (sub_24804) [Code_Near_Call]
; ============================================================================

sub_24641:
  ; XREF IN: 0x00024975(Code_Near_Call), 0x00024994(Code_Near_Call)
  00024641  5066              psh     T2
  00024643  2256              mov     T1, T2
  00024645  2245              mov     T0, T1
  00024647  226C              mov     T2, AR4
  00024649  2E5C              max     T1, AR4
  0002464B  22C4              mov     AR4, T0
  0002464D  043B1E            bcc     loc_2466E, AR3 <= #0  ; XREF OUT: 0x0002466E:loc_2466E
  00024650  421B              sub     #1, AR3
  00024652  52BE              mov     AR3, BRC0
  00024654  2645              sub     T0, T1
  00024656  2646              sub     T0, T2
  00024658  ED4308            mov     dbl(*AR2+), AC0
  0002465B  4A89              rptblocal loc_24668  ; XREF OUT: 0x00024668:loc_24668
  0002465D  4793              || bset SATD
  0002465F  ED2318            mov     dbl(*AR1+), AC1
  00024662  5D09              || sfts AC0, T2
  00024664  5C55              sfts    AC1, T1
  00024666  2410              add     AC1, AC0
loc_24668:
  ; XREF IN: 0x0002465B(Data_Informational)
  00024668  8E441D            mov     dbl(*AR2+), AC0
  0002466B  EB0808            || mov AC0, dbl(*AR0+)
loc_2466E:
  ; XREF IN: 0x0002464D(Code_Near_Jump)
  0002466E  4692              bclr    SATD
  00024670  5062              pop     T2
  00024672  4804              ret
