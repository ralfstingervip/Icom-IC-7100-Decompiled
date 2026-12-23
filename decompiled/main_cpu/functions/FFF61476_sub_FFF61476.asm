; ============================================================================
; Function: sub_FFF61476
; Address:  0xFFF61476 - 0xFFF6149E (size=40 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF5D33D (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D3D8 (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D52D (sub_FFF5D47F) [Code_Near_Call]
;   <- 0xFFF5D587 (sub_FFF5D47F) [Code_Near_Call]
;   <- 0xFFF5D6D7 (sub_FFF5D642) [Code_Near_Call]
;   <- 0xFFF5D71C (sub_FFF5D642) [Code_Near_Call]
;   <- 0xFFF5D7D3 (sub_FFF5D742) [Code_Near_Call]
;   <- 0xFFF5D815 (sub_FFF5D742) [Code_Near_Call]
;   <- 0xFFF5D94E (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5D982 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5E018 (sub_FFF5E008) [Code_Near_Call]
;   <- 0xFFF5F44A (sub_FFF5F3E3) [Code_Near_Call]
;   <- 0xFFF5F477 (sub_FFF5F3E3) [Code_Near_Call]
;   <- 0xFFF628AD (sub_FFF628AD) [Code_Near_Call]
;   <- 0xFFF653C8 (sub_FFF652BD) [Code_Near_Call]
;   <- 0xFFF653EB (sub_FFF652BD) [Code_Near_Call]
;   <- 0xFFF6DFCE (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E005 (sub_FFF6E395) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF61476:
  ; XREF IN: 0xFFF5D33D(Code_Near_Call), 0xFFF5D3D8(Code_Near_Call), 0xFFF5D52D(Code_Near_Call), 0xFFF5D587(Code_Near_Call), 0xFFF5D6D7(Code_Near_Call), 0xFFF5D71C(Code_Near_Call), 0xFFF5D7D3(Code_Near_Call), 0xFFF5D815(Code_Near_Call), ... (+10)
  FFF61476  7100D0            add     #-30h, sp, sp
  FFF61479  6605              mov.l   #0, r5
  FFF6147B  F80609            mov.l   #9, 30h+var_30[sp]
  FFF6147E  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61480  A081              mov.l   r1, 30h+var_28[sp]
  FFF61482  A08A              mov.l   r2, 30h+var_24[sp]
  FFF61484  A105              mov.l   r5, 30h+var_20[sp]
  FFF61486  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61488  A185              mov.l   r5, 30h+var_18[sp]
  FFF6148A  A18D              mov.l   r5, 30h+var_14[sp]
  FFF6148C  7100D0            add     #-30h, sp, sp
  FFF6148F  710230            add     #60h+var_30, sp, r2
  FFF61492  EF01              mov.l   sp, r1
  FFF61494  754330            mov.l   #30h, r3 ; '0'
  FFF61497  7F8F              smovf
  FFF61499  3905FE            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF6149C  6718              rtsd    #18h
