; ============================================================================
; Function: sub_FFF0AAB4
; Address:  0xFFF0AAB4 - 0xFFF0AAC6 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0AB78 (sub_FFF0AB3C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF0AAB4:
  ; XREF IN: 0xFFF0AB78(Code_Near_Call)
  FFF0AAB4  7EA6              push.l  r6
  FFF0AAB6  EF16              mov.l   r1, r6
  FFF0AAB8  5B21              movu.b  r2, r1
  FFF0AABA  050FFF00          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0AABE  C361              mov.b   r1, [r6]
  FFF0AAC0  716101            add     #1, r6, r1
  FFF0AAC3  3F6601            rtsd    #4, r6-r6
