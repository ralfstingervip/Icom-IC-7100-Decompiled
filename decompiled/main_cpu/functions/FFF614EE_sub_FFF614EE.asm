; ============================================================================
; Function: sub_FFF614EE
; Address:  0xFFF614EE - 0xFFF61516 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5EEEF (sub_FFF5EED2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF614EE:
  ; XREF IN: 0xFFF5EEEF(Code_Near_Call)
  FFF614EE  7100D0            add     #-30h, sp, sp
  FFF614F1  6605              mov.l   #0, r5
  FFF614F3  F8060C            mov.l   #0Ch, 30h+var_30[sp]
  FFF614F6  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF614F8  A081              mov.l   r1, 30h+var_28[sp]
  FFF614FA  A08A              mov.l   r2, 30h+var_24[sp]
  FFF614FC  A105              mov.l   r5, 30h+var_20[sp]
  FFF614FE  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61500  A185              mov.l   r5, 30h+var_18[sp]
  FFF61502  A18D              mov.l   r5, 30h+var_14[sp]
  FFF61504  7100D0            add     #-30h, sp, sp
  FFF61507  710230            add     #60h+var_30, sp, r2
  FFF6150A  EF01              mov.l   sp, r1
  FFF6150C  754330            mov.l   #30h, r3 ; '0'
  FFF6150F  7F8F              smovf
  FFF61511  398DFD            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF61514  6718              rtsd    #18h
