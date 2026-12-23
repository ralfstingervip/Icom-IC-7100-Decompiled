; ============================================================================
; Function: sub_FFF61365
; Address:  0xFFF61365 - 0xFFF6138D (size=40 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF61365:
  FFF61365  7100D0            add     #-30h, sp, sp
  FFF61368  6605              mov.l   #0, r5
  FFF6136A  F80603            mov.l   #3, 30h+var_30[sp]
  FFF6136D  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF6136F  A081              mov.l   r1, 30h+var_28[sp]
  FFF61371  A08A              mov.l   r2, 30h+var_24[sp]
  FFF61373  A105              mov.l   r5, 30h+var_20[sp]
  FFF61375  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61377  A185              mov.l   r5, 30h+var_18[sp]
  FFF61379  A18D              mov.l   r5, 30h+var_14[sp]
  FFF6137B  7100D0            add     #-30h, sp, sp
  FFF6137E  710230            add     #60h+var_30, sp, r2
  FFF61381  EF01              mov.l   sp, r1
  FFF61383  754330            mov.l   #30h, r3 ; '0'
  FFF61386  7F8F              smovf
  FFF61388  3916FF            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF6138B  6718              rtsd    #18h
