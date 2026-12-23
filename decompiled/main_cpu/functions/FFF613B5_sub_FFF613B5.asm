; ============================================================================
; Function: sub_FFF613B5
; Address:  0xFFF613B5 - 0xFFF613DD (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5E98E (sub_FFF5E95A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF613B5:
  ; XREF IN: 0xFFF5E98E(Code_Near_Call)
  FFF613B5  7100D0            add     #-30h, sp, sp
  FFF613B8  6605              mov.l   #0, r5
  FFF613BA  F80605            mov.l   #5, 30h+var_30[sp]
  FFF613BD  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF613BF  A081              mov.l   r1, 30h+var_28[sp]
  FFF613C1  A08A              mov.l   r2, 30h+var_24[sp]
  FFF613C3  A105              mov.l   r5, 30h+var_20[sp]
  FFF613C5  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF613C7  A185              mov.l   r5, 30h+var_18[sp]
  FFF613C9  A18D              mov.l   r5, 30h+var_14[sp]
  FFF613CB  7100D0            add     #-30h, sp, sp
  FFF613CE  710230            add     #60h+var_30, sp, r2
  FFF613D1  EF01              mov.l   sp, r1
  FFF613D3  754330            mov.l   #30h, r3 ; '0'
  FFF613D6  7F8F              smovf
  FFF613D8  39C6FE            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF613DB  6718              rtsd    #18h
