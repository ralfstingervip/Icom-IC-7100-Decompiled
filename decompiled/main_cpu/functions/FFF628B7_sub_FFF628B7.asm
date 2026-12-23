; ============================================================================
; Function: sub_FFF628B7
; Address:  0xFFF628B7 - 0xFFF628F9 (size=66 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF62AE0 (sub_FFF628F9) [Code_Near_Call]
;   <- 0xFFF62D57 (sub_FFF62B00) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5D03E (sub_FFF5D03E) [Code_Near_Call]
; ============================================================================

sub_FFF628B7:
  ; XREF IN: 0xFFF62AE0(Code_Near_Call), 0xFFF62D57(Code_Near_Call)
  FFF628B7  6E69              pushm   r6-r9
  FFF628B9  7100D0            add     #-30h, sp, sp
  FFF628BC  EF27              mov.l   r2, r7
  FFF628BE  AC0A              mov.l   30h+arg_0[sp], r2
  FFF628C0  EF46              mov.l   r4, r6
  FFF628C2  EF19              mov.l   r1, r9
  FFF628C4  EF01              mov.l   sp, r1
  FFF628C6  EF38              mov.l   r3, r8
  FFF628C8  0576A7FF          bsr.a   sub_FFF5D03E  ; XREF OUT: 0xFFF5D03E:sub_FFF5D03E
  FFF628CC  71021C            add     #30h+var_14, sp, r2
  FFF628CF  71611C            add     #1Ch, r6, r1
  FFF628D2  6683              mov.l   #8, r3
  FFF628D4  7F8F              smovf
  FFF628D6  710224            add     #30h+var_C, sp, r2
  FFF628D9  716124            add     #24h, r6, r1 ; '$'
  FFF628DC  6683              mov.l   #8, r3
  FFF628DE  7F8F              smovf
  FFF628E0  EF71              mov.l   r7, r1
  FFF628E2  E5060606          mov.l   30h+var_18[sp], 18h[r6]
  FFF628E6  EF82              mov.l   r8, r2
  FFF628E8  FB36FF            mov.l   #-1, r3
  FFF628EB  7F87              smovu
  FFF628ED  EF91              mov.l   r9, r1
  FFF628EF  EF82              mov.l   r8, r2
  FFF628F1  FB36FF            mov.l   #-1, r3
  FFF628F4  7F87              smovu
  FFF628F6  3F6910            rtsd    #40h, r6-r9
