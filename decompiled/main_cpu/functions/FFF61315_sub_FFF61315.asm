; ============================================================================
; Function: sub_FFF61315
; Address:  0xFFF61315 - 0xFFF6133D (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5E2C0 (sub_FFF5E2BC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF61315:
  ; XREF IN: 0xFFF5E2C0(Code_Near_Call)
  FFF61315  7100D0            add     #-30h, sp, sp
  FFF61318  6605              mov.l   #0, r5
  FFF6131A  F80601            mov.l   #1, 30h+var_30[sp]
  FFF6131D  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF6131F  A081              mov.l   r1, 30h+var_28[sp]
  FFF61321  A08A              mov.l   r2, 30h+var_24[sp]
  FFF61323  A103              mov.l   r3, 30h+var_20[sp]
  FFF61325  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61327  A185              mov.l   r5, 30h+var_18[sp]
  FFF61329  A18D              mov.l   r5, 30h+var_14[sp]
  FFF6132B  7100D0            add     #-30h, sp, sp
  FFF6132E  710230            add     #60h+var_30, sp, r2
  FFF61331  EF01              mov.l   sp, r1
  FFF61333  754330            mov.l   #30h, r3 ; '0'
  FFF61336  7F8F              smovf
  FFF61338  3966FF            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF6133B  6718              rtsd    #18h
