; ============================================================================
; Function: sub_FFF0ABCD
; Address:  0xFFF0ABCD - 0xFFF0ABDF (size=18 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0B26D (sub_FFF0B238) [Code_Near_Jump]
;   <- 0xFFF0B29B (sub_FFF0B270) [Code_Near_Jump]
;   <- 0xFFF0B2BD (sub_FFF0B29E) [Code_Near_Call]
;   <- 0xFFF0B507 (sub_FFF0B3EB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF0ABCD:
  ; XREF IN: 0xFFF0B26D(Code_Near_Jump), 0xFFF0B29B(Code_Near_Jump), 0xFFF0B2BD(Code_Near_Call), 0xFFF0B507(Code_Near_Call)
  FFF0ABCD  7EA6              push.l  r6
  FFF0ABCF  EF16              mov.l   r1, r6
  FFF0ABD1  5B21              movu.b  r2, r1
  FFF0ABD3  05F6FD00          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0ABD7  C361              mov.b   r1, [r6]
  FFF0ABD9  716101            add     #1, r6, r1
  FFF0ABDC  3F6601            rtsd    #4, r6-r6
