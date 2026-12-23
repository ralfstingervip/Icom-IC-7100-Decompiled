; ============================================================================
; Function: sub_FFF6138D
; Address:  0xFFF6138D - 0xFFF613B5 (size=40 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF6138D:
  FFF6138D  7100D0            add     #-30h, sp, sp
  FFF61390  6605              mov.l   #0, r5
  FFF61392  F80604            mov.l   #4, 30h+var_30[sp]
  FFF61395  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61397  A081              mov.l   r1, 30h+var_28[sp]
  FFF61399  A08A              mov.l   r2, 30h+var_24[sp]
  FFF6139B  A105              mov.l   r5, 30h+var_20[sp]
  FFF6139D  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF6139F  A185              mov.l   r5, 30h+var_18[sp]
  FFF613A1  A18D              mov.l   r5, 30h+var_14[sp]
  FFF613A3  7100D0            add     #-30h, sp, sp
  FFF613A6  710230            add     #60h+var_30, sp, r2
  FFF613A9  EF01              mov.l   sp, r1
  FFF613AB  754330            mov.l   #30h, r3 ; '0'
  FFF613AE  7F8F              smovf
  FFF613B0  39EEFE            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF613B3  6718              rtsd    #18h
