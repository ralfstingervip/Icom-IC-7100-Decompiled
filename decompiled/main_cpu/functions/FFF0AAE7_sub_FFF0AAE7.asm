; ============================================================================
; Function: sub_FFF0AAE7
; Address:  0xFFF0AAE7 - 0xFFF0AAF5 (size=14 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0AB86 (sub_FFF0AB3C) [Code_Near_Call]
;   <- 0xFFF0AB8C (sub_FFF0AB3C) [Code_Near_Call]
;   <- 0xFFF0AB94 (sub_FFF0AB3C) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
; ============================================================================

sub_FFF0AAE7:
  ; XREF IN: 0xFFF0AB86(Code_Near_Call), 0xFFF0AB8C(Code_Near_Call), 0xFFF0AB94(Code_Near_Jump)
  FFF0AAE7  7EA6              push.l  r6
  FFF0AAE9  EF16              mov.l   r1, r6
  FFF0AAEB  0582D004          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF0AAEF  716108            add     #8, r6, r1
  FFF0AAF2  3F6601            rtsd    #4, r6-r6
