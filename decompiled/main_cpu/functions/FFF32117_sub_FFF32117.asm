; ============================================================================
; Function: sub_FFF32117
; Address:  0xFFF32117 - 0xFFF32128 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31CAE (sub_FFF31C77) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3207C (sub_FFF3207C) [Code_Near_Call]
; ============================================================================

sub_FFF32117:
  ; XREF IN: 0xFFF31CAE(Code_Near_Call)
  FFF32117  7EA2              push.l  r2
  FFF32119  711402            add     #2, r1, r4
  FFF3211C  711203            add     #3, r1, r2
  FFF3211F  6643              mov.l   #4, r3
  FFF32121  6611              mov.l   #1, r1
  FFF32123  3959FF            bsr.w   sub_FFF3207C  ; XREF OUT: 0xFFF3207C:sub_FFF3207C
  FFF32126  6701              rtsd    #1
