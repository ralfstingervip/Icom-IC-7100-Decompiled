; ============================================================================
; Function: sub_FFF615B6
; Address:  0xFFF615B6 - 0xFFF615DE (size=40 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5F611 (sub_FFF5F5F1) [Code_Near_Call]
;   <- 0xFFF643C2 (sub_FFF643B8) [Code_Near_Call]
;   <- 0xFFF6440D (sub_FFF643E3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF615B6:
  ; XREF IN: 0xFFF5F611(Code_Near_Call), 0xFFF643C2(Code_Near_Call), 0xFFF6440D(Code_Near_Call)
  FFF615B6  7100D0            add     #-30h, sp, sp
  FFF615B9  6605              mov.l   #0, r5
  FFF615BB  F80611            mov.l   #11h, 30h+var_30[sp]
  FFF615BE  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF615C0  A081              mov.l   r1, 30h+var_28[sp]
  FFF615C2  A08A              mov.l   r2, 30h+var_24[sp]
  FFF615C4  A103              mov.l   r3, 30h+var_20[sp]
  FFF615C6  A10C              mov.l   r4, 30h+var_1C[sp]
  FFF615C8  A185              mov.l   r5, 30h+var_18[sp]
  FFF615CA  A18D              mov.l   r5, 30h+var_14[sp]
  FFF615CC  7100D0            add     #-30h, sp, sp
  FFF615CF  710230            add     #60h+var_30, sp, r2
  FFF615D2  EF01              mov.l   sp, r1
  FFF615D4  754330            mov.l   #30h, r3 ; '0'
  FFF615D7  7F8F              smovf
  FFF615D9  39C5FC            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF615DC  6718              rtsd    #18h
