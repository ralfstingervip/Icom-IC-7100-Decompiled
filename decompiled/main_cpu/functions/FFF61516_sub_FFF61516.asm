; ============================================================================
; Function: sub_FFF61516
; Address:  0xFFF61516 - 0xFFF6153E (size=40 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF61516:
  FFF61516  7100D0            add     #-30h, sp, sp
  FFF61519  6605              mov.l   #0, r5
  FFF6151B  F8060D            mov.l   #0Dh, 30h+var_30[sp]
  FFF6151E  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61520  A081              mov.l   r1, 30h+var_28[sp]
  FFF61522  A08A              mov.l   r2, 30h+var_24[sp]
  FFF61524  A105              mov.l   r5, 30h+var_20[sp]
  FFF61526  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61528  A185              mov.l   r5, 30h+var_18[sp]
  FFF6152A  A18D              mov.l   r5, 30h+var_14[sp]
  FFF6152C  7100D0            add     #-30h, sp, sp
  FFF6152F  710230            add     #60h+var_30, sp, r2
  FFF61532  EF01              mov.l   sp, r1
  FFF61534  754330            mov.l   #30h, r3 ; '0'
  FFF61537  7F8F              smovf
  FFF61539  3965FD            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF6153C  6718              rtsd    #18h
