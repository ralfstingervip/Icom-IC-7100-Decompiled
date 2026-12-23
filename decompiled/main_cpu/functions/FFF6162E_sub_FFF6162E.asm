; ============================================================================
; Function: sub_FFF6162E
; Address:  0xFFF6162E - 0xFFF61656 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5EFDA (sub_FFF5EF90) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF6162E:
  ; XREF IN: 0xFFF5EFDA(Code_Near_Call)
  FFF6162E  7100D0            add     #-30h, sp, sp
  FFF61631  6605              mov.l   #0, r5
  FFF61633  F80614            mov.l   #14h, 30h+var_30[sp]
  FFF61636  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61638  A081              mov.l   r1, 30h+var_28[sp]
  FFF6163A  A08A              mov.l   r2, 30h+var_24[sp]
  FFF6163C  A103              mov.l   r3, 30h+var_20[sp]
  FFF6163E  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61640  A185              mov.l   r5, 30h+var_18[sp]
  FFF61642  A18D              mov.l   r5, 30h+var_14[sp]
  FFF61644  7100D0            add     #-30h, sp, sp
  FFF61647  710230            add     #60h+var_30, sp, r2
  FFF6164A  EF01              mov.l   sp, r1
  FFF6164C  754330            mov.l   #30h, r3 ; '0'
  FFF6164F  7F8F              smovf
  FFF61651  394DFC            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF61654  6718              rtsd    #18h
