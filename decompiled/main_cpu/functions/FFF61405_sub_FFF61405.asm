; ============================================================================
; Function: sub_FFF61405
; Address:  0xFFF61405 - 0xFFF6142D (size=40 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF5D10D (sub_FFF5D0F8) [Code_Near_Call]
;   <- 0xFFF5D5DE (sub_FFF5D5D6) [Code_Near_Call]
;   <- 0xFFF5D727 (sub_FFF5D642) [Code_Near_Call]
;   <- 0xFFF5D82A (sub_FFF5D742) [Code_Near_Call]
;   <- 0xFFF5D883 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DABC (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5E03D (sub_FFF5E035) [Code_Near_Call]
;   <- 0xFFF5ED64 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F0D1 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F1AB (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F2CB (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF628A3 (sub_FFF628A3) [Code_Near_Call]
;   <- 0xFFF6336B (sub_FFF63319) [Code_Near_Call]
;   <- 0xFFF63504 (sub_FFF634B1) [Code_Near_Call]
;   <- 0xFFF636AE (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF6544C (sub_FFF652BD) [Code_Near_Call]
;   <- 0xFFF6DEA2 (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E2A3 (sub_FFF6E395) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF61405:
  ; XREF IN: 0xFFF5D10D(Code_Near_Call), 0xFFF5D5DE(Code_Near_Call), 0xFFF5D727(Code_Near_Call), 0xFFF5D82A(Code_Near_Call), 0xFFF5D883(Code_Near_Call), 0xFFF5DABC(Code_Near_Call), 0xFFF5E03D(Code_Near_Call), 0xFFF5ED64(Code_Near_Call), ... (+10)
  FFF61405  7100D0            add     #-30h, sp, sp
  FFF61408  6605              mov.l   #0, r5
  FFF6140A  F80607            mov.l   #7, 30h+var_30[sp]
  FFF6140D  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF6140F  A081              mov.l   r1, 30h+var_28[sp]
  FFF61411  A08D              mov.l   r5, 30h+var_24[sp]
  FFF61413  A105              mov.l   r5, 30h+var_20[sp]
  FFF61415  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61417  A185              mov.l   r5, 30h+var_18[sp]
  FFF61419  A18D              mov.l   r5, 30h+var_14[sp]
  FFF6141B  7100D0            add     #-30h, sp, sp
  FFF6141E  710230            add     #60h+var_30, sp, r2
  FFF61421  EF01              mov.l   sp, r1
  FFF61423  754330            mov.l   #30h, r3 ; '0'
  FFF61426  7F8F              smovf
  FFF61428  3976FE            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF6142B  6718              rtsd    #18h
