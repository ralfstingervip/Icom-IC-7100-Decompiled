; ============================================================================
; Function: sub_FFF6158E
; Address:  0xFFF6158E - 0xFFF615B6 (size=40 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF5D13E (sub_FFF5D118) [Code_Near_Call]
;   <- 0xFFF5D170 (sub_FFF5D14A) [Code_Near_Call]
;   <- 0xFFF5E819 (sub_FFF5E7DB) [Code_Near_Call]
;   <- 0xFFF5F624 (sub_FFF5F61A) [Code_Near_Call]
;   <- 0xFFF62870 (sub_FFF62870) [Code_Near_Call]
;   <- 0xFFF6384F (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF6DE59 (sub_FFF6DE57) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF6158E:
  ; XREF IN: 0xFFF5D13E(Code_Near_Call), 0xFFF5D170(Code_Near_Call), 0xFFF5E819(Code_Near_Call), 0xFFF5F624(Code_Near_Call), 0xFFF62870(Code_Near_Call), 0xFFF6384F(Code_Near_Call), 0xFFF6DE59(Code_Near_Call)
  FFF6158E  7100D0            add     #-30h, sp, sp
  FFF61591  6605              mov.l   #0, r5
  FFF61593  F80610            mov.l   #10h, 30h+var_30[sp]
  FFF61596  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61598  A081              mov.l   r1, 30h+var_28[sp]
  FFF6159A  A08A              mov.l   r2, 30h+var_24[sp]
  FFF6159C  A105              mov.l   r5, 30h+var_20[sp]
  FFF6159E  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF615A0  A185              mov.l   r5, 30h+var_18[sp]
  FFF615A2  A18D              mov.l   r5, 30h+var_14[sp]
  FFF615A4  7100D0            add     #-30h, sp, sp
  FFF615A7  710230            add     #60h+var_30, sp, r2
  FFF615AA  EF01              mov.l   sp, r1
  FFF615AC  754330            mov.l   #30h, r3 ; '0'
  FFF615AF  7F8F              smovf
  FFF615B1  39EDFC            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF615B4  6718              rtsd    #18h
