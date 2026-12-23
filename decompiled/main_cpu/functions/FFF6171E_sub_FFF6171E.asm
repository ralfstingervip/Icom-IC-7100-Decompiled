; ============================================================================
; Function: sub_FFF6171E
; Address:  0xFFF6171E - 0xFFF61746 (size=40 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5DB5D (sub_FFF5DB4D) [Code_Near_Call]
;   <- 0xFFF64283 (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF6DE71 (sub_FFF6DE71) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF6171E:
  ; XREF IN: 0xFFF5DB5D(Code_Near_Call), 0xFFF64283(Code_Near_Call), 0xFFF6DE71(Code_Near_Call)
  FFF6171E  7100D0            add     #-30h, sp, sp
  FFF61721  6605              mov.l   #0, r5
  FFF61723  F8061A            mov.l   #1Ah, 30h+var_30[sp]
  FFF61726  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61728  A081              mov.l   r1, 30h+var_28[sp]
  FFF6172A  A08A              mov.l   r2, 30h+var_24[sp]
  FFF6172C  A105              mov.l   r5, 30h+var_20[sp]
  FFF6172E  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61730  A185              mov.l   r5, 30h+var_18[sp]
  FFF61732  A18D              mov.l   r5, 30h+var_14[sp]
  FFF61734  7100D0            add     #-30h, sp, sp
  FFF61737  710230            add     #60h+var_30, sp, r2
  FFF6173A  EF01              mov.l   sp, r1
  FFF6173C  754330            mov.l   #30h, r3 ; '0'
  FFF6173F  7F8F              smovf
  FFF61741  395DFB            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF61744  6718              rtsd    #18h
