; ============================================================================
; Function: sub_2134A
; Address:  0x0002134A - 0x000213DB (size=145 bytes, chunks=1)
; Callers (2):
;   <- 0x00021535 (sub_213DB) [Code_Near_Call]
;   <- 0x000217E4 (sub_21602) [Code_Near_Call]
; Callees (1):
;   -> 0x00020F5B (sub_20F5B) [Code_Near_Call]
; ============================================================================

sub_2134A:
  ; XREF IN: 0x00021535(Code_Near_Call), 0x000217E4(Code_Near_Call)
  0002134A  229C              mov     AR1, AR4
  0002134C  3976              || psh T3, T2
  0002134E  EC01AE            amar    *AR0, XAR2
  00021351  235B              || mov T1, AR3
  00021353  4EFF              aadd    #-1, SP
  00021355  3C54              mov     #5, T0
  00021357  2346              || mov T0, T2
  00021359  08FBFF            call    sub_20F5B  ; XREF OUT: 0x00020F5B:sub_20F5B
  0002135C  22C9              mov     AR4, AR1
  0002135E  114500            || sfts AC0, #0, AC1
  00021361  101810            exp     AC1, T1
  00021364  170039            || mov #3, BRC0
  00021367  B443              amar    *AR2+
  00021369  2759              || sub T1, AR1
  0002136B  4663              bset    FRCT
  0002136D  5D05              || sfts AC0, T1
  0002136F  7B000F39          add     #0Fh, AR1, AC3
  00021373  3C01              mov     #0, AC1
  00021375  4505              || mov hi(AC0), T1
  00021377  3C19              mov     #1, AR1
  00021379  110500            || sfts AC0, #0
  0002137C  4A8C              rptblocal loc_2138C  ; XREF OUT: 0x0002138C:loc_2138C
  0002137E  5904              || mpy T1, AC0
  00021380  4662              bclr    FRCT
  00021382  5392              || mov AR1, hi(AC2)
  00021384  54A8              sqr     AC2
  00021386  4119              || add #1, AR1
  00021388  2225              mov     AC2, T1
  0002138A  4663              bset    FRCT
loc_2138C:
  ; XREF IN: 0x0002137C(Data_Informational)
  0002138C  D44315            macm    *AR2+, T1, AC1
  0002138F  109500            sfts    AC1, #0, AC2
  00021392  102830            exp     AC2, T3
  00021395  10B501            sfts    AC3, #1, AC2
  00021398  277C              || sub T3, AR4
  0002139A  7B000F9C          add     #0Fh, AR4, AR1
  0002139E  27B2              || sub AR3, AC2
  000213A0  5C5D              sfts    AC1, T3
  000213A2  2692              sub     AR1, AC2
  000213A4  2225              mov     AC2, T1
  000213A6  115500            || sfts AC1, #0
  000213A9  5858              mpy     T2, AC1
  000213AB  5C05              sfts    AC0, T1
  000213AD  2601              sub     AC0, AC1
  000213AF  5260              mov     T2, hi(AC0)
  000213B1  4762              || bclr FRCT
  000213B3  796B8500          mpyk    #6B85h, AC0
  000213B7  23B5              || mov AR3, T1
  000213B9  100531            sfts    AC0, #-15
  000213BC  2795              || sub AR1, T1
  000213BE  2209              mov     AC0, AR1
  000213C0  4E01              aadd    #1, SP
  000213C2  5290              mov     AR1, hi(AC0)
  000213C4  4763              || bset FRCT
  000213C6  5808              mpy     T2, AC0
  000213C8  5C05              sfts    AC0, T1
  000213CA  121400            cmp     AC1 < AC0, TC1
  000213CD  3C04              mov     #0, T0
  000213CF  9EF4              xccpart !TC1
  000213D1  3A76              pop     T3, T2
  000213D3  3C14              mov     #1, T0
  000213D5  9EE4              xccpart TC1
  000213D7  4662              bclr    FRCT
  000213D9  4804              ret
