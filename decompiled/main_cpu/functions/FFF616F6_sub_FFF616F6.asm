; ============================================================================
; Function: sub_FFF616F6
; Address:  0xFFF616F6 - 0xFFF6171E (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F64D (sub_FFF5F62D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF616F6:
  ; XREF IN: 0xFFF5F64D(Code_Near_Call)
  FFF616F6  7100D0            add     #-30h, sp, sp
  FFF616F9  6605              mov.l   #0, r5
  FFF616FB  F80619            mov.l   #19h, 30h+var_30[sp]
  FFF616FE  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61700  A081              mov.l   r1, 30h+var_28[sp]
  FFF61702  A08A              mov.l   r2, 30h+var_24[sp]
  FFF61704  A103              mov.l   r3, 30h+var_20[sp]
  FFF61706  A10C              mov.l   r4, 30h+var_1C[sp]
  FFF61708  A185              mov.l   r5, 30h+var_18[sp]
  FFF6170A  A18D              mov.l   r5, 30h+var_14[sp]
  FFF6170C  7100D0            add     #-30h, sp, sp
  FFF6170F  710230            add     #60h+var_30, sp, r2
  FFF61712  EF01              mov.l   sp, r1
  FFF61714  754330            mov.l   #30h, r3 ; '0'
  FFF61717  7F8F              smovf
  FFF61719  3985FB            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF6171C  6718              rtsd    #18h
