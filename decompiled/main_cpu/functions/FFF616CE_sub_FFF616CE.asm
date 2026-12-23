; ============================================================================
; Function: sub_FFF616CE
; Address:  0xFFF616CE - 0xFFF616F6 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5EFBC (sub_FFF5EF90) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF616CE:
  ; XREF IN: 0xFFF5EFBC(Code_Near_Call)
  FFF616CE  7100D0            add     #-30h, sp, sp
  FFF616D1  6605              mov.l   #0, r5
  FFF616D3  F80618            mov.l   #18h, 30h+var_30[sp]
  FFF616D6  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF616D8  A081              mov.l   r1, 30h+var_28[sp]
  FFF616DA  A08A              mov.l   r2, 30h+var_24[sp]
  FFF616DC  A103              mov.l   r3, 30h+var_20[sp]
  FFF616DE  A10C              mov.l   r4, 30h+var_1C[sp]
  FFF616E0  A185              mov.l   r5, 30h+var_18[sp]
  FFF616E2  A18D              mov.l   r5, 30h+var_14[sp]
  FFF616E4  7100D0            add     #-30h, sp, sp
  FFF616E7  710230            add     #60h+var_30, sp, r2
  FFF616EA  EF01              mov.l   sp, r1
  FFF616EC  754330            mov.l   #30h, r3 ; '0'
  FFF616EF  7F8F              smovf
  FFF616F1  39ADFB            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF616F4  6718              rtsd    #18h
