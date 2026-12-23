; ============================================================================
; Function: sub_23F6F
; Address:  0x00023F6F - 0x00023FE0 (size=113 bytes, chunks=1)
; Callers (8):
;   <- 0x0002016D (sub_20144) [Code_Near_Call]
;   <- 0x000202EE (sub_202B2) [Code_Near_Call]
;   <- 0x0002030B (sub_202B2) [Code_Near_Call]
;   <- 0x000203B8 (sub_2036D) [Code_Near_Call]
;   <- 0x00020481 (sub_2036D) [Code_Near_Call]
;   <- 0x000204DF (sub_2036D) [Code_Near_Call]
;   <- 0x000238C9 (sub_23560) [Code_Near_Call]
;   <- 0x000242A4 (sub_24241) [Code_Near_Call]
; ============================================================================

sub_23F6F:
  ; XREF IN: 0x0002016D(Code_Near_Call), 0x000202EE(Code_Near_Call), 0x0002030B(Code_Near_Call), 0x000203B8(Code_Near_Call), 0x00020481(Code_Near_Call), 0x000204DF(Code_Near_Call), 0x000238C9(Code_Near_Call), 0x000242A4(Code_Near_Call)
  00023F6F  5066              psh     T2
  00023F71  2256              mov     T1, T2
  00023F73  3C02              mov     #0, AC2
  00023F75  2395              || mov AR1, T1
  00023F77  760020B8          mov     #20h, AR3
  00023F7B  2769              || sub T2, AR1
  00023F7D  124021            cmp     T0 == AC2, TC2
  00023F80  1298B0            cmp     AR1 >= AR3, TC1
  00023F83  047843            bcc     loc_23FCB, TC1 | TC2  ; XREF OUT: 0x00023FCB:loc_23FCB
  00023F86  3599              || neg AR1
  00023F88  128021            cmp     AR0 == AC2, TC2
  00023F8B  1298B0            cmp     AR1 >= AR3, TC1
  00023F8E  646B              bcc     loc_23F9B, !TC1 & !TC2  ; XREF OUT: 0x00023F9B:loc_23F9B
  00023F90  135460            || cmp T1 < T2, TC1
  00023F93  C641              mov     T2, *AR2
  00023F95  3444              neg     T0
  00023F97  5062              pop     T2
  00023F99  4804              ret
loc_23F9B:
  ; XREF IN: 0x00023F8E(Code_Near_Jump)
  00023F9B  7B000195          add     #1, T1, AR1
  00023F9F  7B000196          add     #1, T2, AR1
  00023FA3  9EE4              xccpart TC1
  00023FA5  2696              sub     AR1, T2
  00023FA7  5240              mov     T0, hi(AC0)
  00023FA9  5C49              sfts    AC0, T2, AC1
  00023FAB  2795              || sub AR1, T1
  00023FAD  5280              mov     AR0, hi(AC0)
  00023FAF  5C05              sfts    AC0, T1
  00023FB1  2610              sub     AC1, AC0
  00023FB3  3D05              || mov #0, T1
  00023FB5  100910            mant    AC0, AC0
  00023FB8  9F90              xccpart AC0 != #0
  00023FBA  2459              add     T1, AR1
  00023FBC  E64100            mov     #0, *AR2
  00023FBF  450B              || mov hi(AC0), AR3
  00023FC1  C941              mov     AR1, *AR2
  00023FC3  9E1B              || xcc AR3 != #0
  00023FC5  4404              mov     hi(AC0), T0
  00023FC7  5062              pop     T2
  00023FC9  4804              ret
loc_23FCB:
  ; XREF IN: 0x00023F83(Code_Near_Jump)
  00023FCB  C541              mov     T1, *AR2
  00023FCD  9E18              || xcc AR0 != #0
  00023FCF  2284              mov     AR0, T0
  00023FD1  9E98              xccpart AR0 != #0
  00023FD3  E64100            mov     #0, *AR2
  00023FD6  9E08              || xcc AR0 == #0
  00023FD8  3C04              mov     #0, T0
  00023FDA  9E88              xccpart AR0 == #0
  00023FDC  5062              pop     T2
  00023FDE  4804              ret
