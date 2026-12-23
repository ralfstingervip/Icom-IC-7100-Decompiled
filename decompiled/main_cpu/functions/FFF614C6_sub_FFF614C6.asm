; ============================================================================
; Function: sub_FFF614C6
; Address:  0xFFF614C6 - 0xFFF614EE (size=40 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5F585 (sub_FFF5F562) [Code_Near_Call]
;   <- 0xFFF62E2B (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF62ED3 (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF6DE43 (sub_FFF6DE3F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF614C6:
  ; XREF IN: 0xFFF5F585(Code_Near_Call), 0xFFF62E2B(Code_Near_Call), 0xFFF62ED3(Code_Near_Call), 0xFFF6DE43(Code_Near_Call)
  FFF614C6  7100D0            add     #-30h, sp, sp
  FFF614C9  6605              mov.l   #0, r5
  FFF614CB  F8060B            mov.l   #0Bh, 30h+var_30[sp]
  FFF614CE  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF614D0  A081              mov.l   r1, 30h+var_28[sp]
  FFF614D2  A08A              mov.l   r2, 30h+var_24[sp]
  FFF614D4  A103              mov.l   r3, 30h+var_20[sp]
  FFF614D6  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF614D8  A185              mov.l   r5, 30h+var_18[sp]
  FFF614DA  A18D              mov.l   r5, 30h+var_14[sp]
  FFF614DC  7100D0            add     #-30h, sp, sp
  FFF614DF  710230            add     #60h+var_30, sp, r2
  FFF614E2  EF01              mov.l   sp, r1
  FFF614E4  754330            mov.l   #30h, r3 ; '0'
  FFF614E7  7F8F              smovf
  FFF614E9  39B5FD            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF614EC  6718              rtsd    #18h
