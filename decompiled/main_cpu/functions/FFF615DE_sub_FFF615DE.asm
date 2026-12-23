; ============================================================================
; Function: sub_FFF615DE
; Address:  0xFFF615DE - 0xFFF61606 (size=40 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF5F5E8 (sub_FFF5F5C8) [Code_Near_Call]
;   <- 0xFFF62F36 (sub_FFF62F32) [Code_Near_Call]
;   <- 0xFFF62F4C (sub_FFF62F42) [Code_Near_Call]
;   <- 0xFFF62F84 (sub_FFF62F5B) [Code_Near_Call]
;   <- 0xFFF6DE67 (sub_FFF6DE67) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF615DE:
  ; XREF IN: 0xFFF5F5E8(Code_Near_Call), 0xFFF62F36(Code_Near_Call), 0xFFF62F4C(Code_Near_Call), 0xFFF62F84(Code_Near_Call), 0xFFF6DE67(Code_Near_Call)
  FFF615DE  7100D0            add     #-30h, sp, sp
  FFF615E1  6605              mov.l   #0, r5
  FFF615E3  F80612            mov.l   #12h, 30h+var_30[sp]
  FFF615E6  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF615E8  A081              mov.l   r1, 30h+var_28[sp]
  FFF615EA  A08A              mov.l   r2, 30h+var_24[sp]
  FFF615EC  A103              mov.l   r3, 30h+var_20[sp]
  FFF615EE  A10C              mov.l   r4, 30h+var_1C[sp]
  FFF615F0  A185              mov.l   r5, 30h+var_18[sp]
  FFF615F2  A18D              mov.l   r5, 30h+var_14[sp]
  FFF615F4  7100D0            add     #-30h, sp, sp
  FFF615F7  710230            add     #60h+var_30, sp, r2
  FFF615FA  EF01              mov.l   sp, r1
  FFF615FC  754330            mov.l   #30h, r3 ; '0'
  FFF615FF  7F8F              smovf
  FFF61601  399DFC            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF61604  6718              rtsd    #18h
