; ============================================================================
; Function: sub_FFF6133D
; Address:  0xFFF6133D - 0xFFF61365 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5E99F (sub_FFF5E95A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF6133D:
  ; XREF IN: 0xFFF5E99F(Code_Near_Call)
  FFF6133D  7100D0            add     #-30h, sp, sp
  FFF61340  6605              mov.l   #0, r5
  FFF61342  F80602            mov.l   #2, 30h+var_30[sp]
  FFF61345  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61347  A081              mov.l   r1, 30h+var_28[sp]
  FFF61349  A08A              mov.l   r2, 30h+var_24[sp]
  FFF6134B  A105              mov.l   r5, 30h+var_20[sp]
  FFF6134D  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF6134F  A185              mov.l   r5, 30h+var_18[sp]
  FFF61351  A18D              mov.l   r5, 30h+var_14[sp]
  FFF61353  7100D0            add     #-30h, sp, sp
  FFF61356  710230            add     #60h+var_30, sp, r2
  FFF61359  EF01              mov.l   sp, r1
  FFF6135B  754330            mov.l   #30h, r3 ; '0'
  FFF6135E  7F8F              smovf
  FFF61360  393EFF            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF61363  6718              rtsd    #18h
