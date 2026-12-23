; ============================================================================
; Function: sub_FFF6149E
; Address:  0xFFF6149E - 0xFFF614C6 (size=40 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5D26E (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D600 (sub_FFF5D5D6) [Code_Near_Call]
;   <- 0xFFF5DFE1 (sub_FFF5DFAA) [Code_Near_Call]
;   <- 0xFFF5E05B (sub_FFF5E035) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF6149E:
  ; XREF IN: 0xFFF5D26E(Code_Near_Call), 0xFFF5D600(Code_Near_Call), 0xFFF5DFE1(Code_Near_Call), 0xFFF5E05B(Code_Near_Call)
  FFF6149E  7100D0            add     #-30h, sp, sp
  FFF614A1  6605              mov.l   #0, r5
  FFF614A3  F8060A            mov.l   #0Ah, 30h+var_30[sp]
  FFF614A6  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF614A8  A081              mov.l   r1, 30h+var_28[sp]
  FFF614AA  A08A              mov.l   r2, 30h+var_24[sp]
  FFF614AC  A105              mov.l   r5, 30h+var_20[sp]
  FFF614AE  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF614B0  A185              mov.l   r5, 30h+var_18[sp]
  FFF614B2  A18D              mov.l   r5, 30h+var_14[sp]
  FFF614B4  7100D0            add     #-30h, sp, sp
  FFF614B7  710230            add     #60h+var_30, sp, r2
  FFF614BA  EF01              mov.l   sp, r1
  FFF614BC  754330            mov.l   #30h, r3 ; '0'
  FFF614BF  7F8F              smovf
  FFF614C1  39DDFD            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF614C4  6718              rtsd    #18h
