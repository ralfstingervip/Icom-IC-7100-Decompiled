; ============================================================================
; Function: sub_FFF5BFA4
; Address:  0xFFF5BFA4 - 0xFFF5BFC3 (size=31 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF348B2 (sub_FFF34866) [Code_Near_Call]
;   <- 0xFFF55CFA (sub_FFF55CF4) [Code_Near_Call]
;   <- 0xFFF5B818 (sub_FFF5B74F) [Code_Near_Call]
;   <- 0xFFF5BD71 (sub_FFF5BCDC) [Code_Near_Call]
;   <- 0xFFF5C1C9 (sub_FFF5C180) [Code_Near_Call]
;   <- 0xFFF5C208 (sub_FFF5C1D3) [Code_Near_Call]
;   <- 0xFFF5C564 (sub_FFF5C4C1) [Code_Near_Call]
;   <- 0xFFF5C5FF (sub_FFF5C4C1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF56558 (sub_FFF56558) [Code_Near_Call]
;   -> 0xFFF5C3BF (sub_FFF5C3BF) [Code_Near_Call]
; ============================================================================

sub_FFF5BFA4:
  ; XREF IN: 0xFFF348B2(Code_Near_Call), 0xFFF55CFA(Code_Near_Call), 0xFFF5B818(Code_Near_Call), 0xFFF5BD71(Code_Near_Call), 0xFFF5C1C9(Code_Near_Call), 0xFFF5C208(Code_Near_Call), 0xFFF5C564(Code_Near_Call), 0xFFF5C5FF(Code_Near_Call)
  FFF5BFA4  6E68              pushm   r6-r8
  FFF5BFA6  5B16              movu.b  r1, r6
  FFF5BFA8  5B28              movu.b  r2, r8
  FFF5BFAA  5B37              movu.b  r3, r7
  FFF5BFAC  EF61              mov.l   r6, r1
  FFF5BFAE  EF82              mov.l   r8, r2
  FFF5BFB0  EF73              mov.l   r7, r3
  FFF5BFB2  05A6A5FF          bsr.a   sub_FFF56558  ; XREF OUT: 0xFFF56558:sub_FFF56558
  FFF5BFB6  6136              cmp     #3, r6
  FFF5BFB8  18                bne.s   loc_FFF5BFC0  ; XREF OUT: 0xFFF5BFC0:loc_FFF5BFC0
  FFF5BFB9  EF81              mov.l   r8, r1
  FFF5BFBB  EF72              mov.l   r7, r2
  FFF5BFBD  390204            bsr.w   sub_FFF5C3BF  ; XREF OUT: 0xFFF5C3BF:sub_FFF5C3BF
loc_FFF5BFC0:
  ; XREF IN: 0xFFF5BFB8(Code_Near_Jump)
  FFF5BFC0  3F6803            rtsd    #0Ch, r6-r8
