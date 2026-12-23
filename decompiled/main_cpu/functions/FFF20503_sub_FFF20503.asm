; ============================================================================
; Function: sub_FFF20503
; Address:  0xFFF20503 - 0xFFF20532 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF079FB (sub_FFF07938) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF204DA (sub_FFF204DA) [Code_Near_Call]
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
; ============================================================================

sub_FFF20503:
  ; XREF IN: 0xFFF079FB(Code_Near_Call)
  FFF20503  6E68              pushm   r6-r8
  FFF20505  EF18              mov.l   r1, r8
  FFF20507  5B31              movu.b  r3, r1
  FFF20509  EF27              mov.l   r2, r7
  FFF2050B  39CFFF            bsr.w   sub_FFF204DA  ; XREF OUT: 0xFFF204DA:sub_FFF204DA
  FFF2050E  FB52D473F8FF      mov.l   #unk_FFF873D4, r5  ; XREF OUT: 0xFFF873D4:unk_FFF873D4
  FFF20514  6C41              shll    #4, r1
  FFF20516  FEC154            movu.b  [r1, r5], r4
  FFF20519  FB6264B5F9FF      mov.l   #unk_FFF9B564, r6  ; XREF OUT: 0xFFF9B564:unk_FFF9B564
  FFF2051F  6C34              shll    #3, r4
  FFF20521  5B81              movu.b  r8, r1
  FFF20523  5B72              movu.b  r7, r2
  FFF20525  4B46              add     r4, r6
  FFF20527  0560DFFE          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF2052B  4B16              add     r1, r6
  FFF2052D  5861              movu.b  [r6], r1
  FFF2052F  3F6803            rtsd    #0Ch, r6-r8
