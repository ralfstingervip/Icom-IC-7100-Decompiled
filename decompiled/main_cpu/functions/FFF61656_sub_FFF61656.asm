; ============================================================================
; Function: sub_FFF61656
; Address:  0xFFF61656 - 0xFFF6167E (size=40 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF61656:
  FFF61656  7100D0            add     #-30h, sp, sp
  FFF61659  6605              mov.l   #0, r5
  FFF6165B  F80615            mov.l   #15h, 30h+var_30[sp]
  FFF6165E  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61660  A081              mov.l   r1, 30h+var_28[sp]
  FFF61662  A08A              mov.l   r2, 30h+var_24[sp]
  FFF61664  A103              mov.l   r3, 30h+var_20[sp]
  FFF61666  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61668  A185              mov.l   r5, 30h+var_18[sp]
  FFF6166A  A18D              mov.l   r5, 30h+var_14[sp]
  FFF6166C  7100D0            add     #-30h, sp, sp
  FFF6166F  710230            add     #60h+var_30, sp, r2
  FFF61672  EF01              mov.l   sp, r1
  FFF61674  754330            mov.l   #30h, r3 ; '0'
  FFF61677  7F8F              smovf
  FFF61679  3925FC            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF6167C  6718              rtsd    #18h
