; ============================================================================
; Function: sub_FFF613DD
; Address:  0xFFF613DD - 0xFFF61405 (size=40 bytes, chunks=1)
; Callers (17):
;   <- 0xFFF5D0FE (sub_FFF5D0F8) [Code_Near_Call]
;   <- 0xFFF5D25E (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D4AE (sub_FFF5D47F) [Code_Near_Call]
;   <- 0xFFF5D6B0 (sub_FFF5D642) [Code_Near_Call]
;   <- 0xFFF5D7B0 (sub_FFF5D742) [Code_Near_Call]
;   <- 0xFFF5D8B0 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DFD0 (sub_FFF5DFAA) [Code_Near_Call]
;   <- 0xFFF5EEA7 (sub_FFF5EE5C) [Code_Near_Call]
;   <- 0xFFF5F069 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F142 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F211 (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF62897 (sub_FFF62879) [Code_Near_Call]
;   <- 0xFFF632DA (sub_FFF632BA) [Code_Near_Call]
;   <- 0xFFF63447 (sub_FFF63429) [Code_Near_Call]
;   <- 0xFFF635E8 (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF6539B (sub_FFF652BD) [Code_Near_Call]
;   <- 0xFFF6DEDD (sub_FFF6E395) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF613DD:
  ; XREF IN: 0xFFF5D0FE(Code_Near_Call), 0xFFF5D25E(Code_Near_Call), 0xFFF5D4AE(Code_Near_Call), 0xFFF5D6B0(Code_Near_Call), 0xFFF5D7B0(Code_Near_Call), 0xFFF5D8B0(Code_Near_Call), 0xFFF5DFD0(Code_Near_Call), 0xFFF5EEA7(Code_Near_Call), ... (+9)
  FFF613DD  7100D0            add     #-30h, sp, sp
  FFF613E0  6605              mov.l   #0, r5
  FFF613E2  F80606            mov.l   #6, 30h+var_30[sp]
  FFF613E5  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF613E7  A081              mov.l   r1, 30h+var_28[sp]
  FFF613E9  A08A              mov.l   r2, 30h+var_24[sp]
  FFF613EB  A103              mov.l   r3, 30h+var_20[sp]
  FFF613ED  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF613EF  A185              mov.l   r5, 30h+var_18[sp]
  FFF613F1  A18D              mov.l   r5, 30h+var_14[sp]
  FFF613F3  7100D0            add     #-30h, sp, sp
  FFF613F6  710230            add     #60h+var_30, sp, r2
  FFF613F9  EF01              mov.l   sp, r1
  FFF613FB  754330            mov.l   #30h, r3 ; '0'
  FFF613FE  7F8F              smovf
  FFF61400  399EFE            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF61403  6718              rtsd    #18h
