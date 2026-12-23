; ============================================================================
; Function: sub_FFF616A6
; Address:  0xFFF616A6 - 0xFFF616CE (size=40 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5E78E (sub_FFF5E772) [Code_Near_Call]
;   <- 0xFFF63D13 (sub_FFF63CF6) [Code_Near_Call]
;   <- 0xFFF6DE09 (sub_FFF6DDEA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF616A6:
  ; XREF IN: 0xFFF5E78E(Code_Near_Call), 0xFFF63D13(Code_Near_Call), 0xFFF6DE09(Code_Near_Call)
  FFF616A6  7100D0            add     #-30h, sp, sp
  FFF616A9  6605              mov.l   #0, r5
  FFF616AB  F80617            mov.l   #17h, 30h+var_30[sp]
  FFF616AE  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF616B0  A081              mov.l   r1, 30h+var_28[sp]
  FFF616B2  A08A              mov.l   r2, 30h+var_24[sp]
  FFF616B4  A103              mov.l   r3, 30h+var_20[sp]
  FFF616B6  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF616B8  A185              mov.l   r5, 30h+var_18[sp]
  FFF616BA  A18D              mov.l   r5, 30h+var_14[sp]
  FFF616BC  7100D0            add     #-30h, sp, sp
  FFF616BF  710230            add     #60h+var_30, sp, r2
  FFF616C2  EF01              mov.l   sp, r1
  FFF616C4  754330            mov.l   #30h, r3 ; '0'
  FFF616C7  7F8F              smovf
  FFF616C9  39D5FB            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF616CC  6718              rtsd    #18h
