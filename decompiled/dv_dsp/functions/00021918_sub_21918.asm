; ============================================================================
; Function: sub_21918
; Address:  0x00021918 - 0x00021995 (size=125 bytes, chunks=1)
; Callers (1):
;   <- 0x00021ACA (sub_21A7C) [Code_Near_Call]
; ============================================================================

sub_21918:
  ; XREF IN: 0x00021ACA(Code_Near_Call)
  00021918  5066              psh     T2
  0002191A  5291              mov     AR1, hi(AC1)
  0002191C  3D00              || mov #0, AC0
  0002191E  7E800000          or      #8000h, AC0, AC0
  00021922  2401              add     AC0, AC1
  00021924  4763              || bset FRCT
  00021926  101920            mant    AC1, AC0
  00021929  3DF9              || mov #0Fh, AR1
  0002192B  2469              add     T2, AR1
  0002192D  229B              mov     AR1, AR3
  0002192F  245B              add     T1, AR3
  00021931  2296              mov     AR1, T2
  00021933  2456              add     T1, T2
  00021935  114500            || sfts AC0, #0, AC1
  00021938  7C000F5B          sub     #0Fh, AR3, T1
  0002193C  59D0              || mpy T0, AC1, AC3
  0002193E  1A0020            or      #0, AC0, AC2
  00021941  5C35              sfts    AC3, T1, AC0
  00021943  43F6              || sub #0Fh, T2
  00021945  440B              mov     hi(AC0), AR3
  00021947  5C79              sfts    AC3, T2, AC1
  00021949  13B4A0            || cmp AR3 < AR2, TC1
  0002194C  3C14              mov     #1, T0
  0002194E  9EF4              xccpart !TC1
  00021950  BD13              mov     hi(AC1), *(AR0+T1)
  00021952  04743A            bcc     loc_2198F, !TC1  ; XREF OUT: 0x0002198F:loc_2198F
  00021955  3496              neg     AR1, T2
  00021957  7A40000A          mov     #4000h << #16, AC0
  0002195B  5C49              sfts    AC0, T2, AC1
  0002195D  109401            sub     AC1 << #1, AC2
  00021960  5820              mpy     T0, AC2, AC0
  00021962  5C05              sfts    AC0, T1
  00021964  7A20000A          mov     #2000h << #16, AC0
  00021968  4509              || mov hi(AC0), AR1
  0002196A  5C09              sfts    AC0, T2
  0002196C  2420              add     AC2, AC0
  0002196E  2401              add     AC0, AC1
  00021970  5800              mpy     T0, AC0
  00021972  4119              || add #1, AR1
  00021974  C901              mov     AR1, *AR0
  00021976  5D05              || sfts AC0, T1
  00021978  4409              mov     hi(AC0), AR1
  0002197A  4019              add     #1, AR1
  0002197C  3C04              mov     #0, T0
  0002197E  5950              || mpy T0, AC1
  00021980  C915              mov     AR1, *(AR0-T1)
  00021982  5D55              || sfts AC1, T1
  00021984  BD17              mov     hi(AC1), *AR0(T1)
  00021986  4416              mov     hi(AC1), T2
  00021988  126490            cmp     T2 < AR1, TC1
  0002198B  3C14              mov     #1, T0
  0002198D  9EE4              xccpart TC1
loc_2198F:
  ; XREF IN: 0x00021952(Code_Near_Jump)
  0002198F  4662              bclr    FRCT
  00021991  5062              pop     T2
  00021993  4804              ret
