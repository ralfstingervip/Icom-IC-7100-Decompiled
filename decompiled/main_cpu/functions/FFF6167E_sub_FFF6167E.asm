; ============================================================================
; Function: sub_FFF6167E
; Address:  0xFFF6167E - 0xFFF616A6 (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5F3C7 (sub_FFF5F3B9) [Code_Near_Call]
;   <- 0xFFF5F3D8 (sub_FFF5F3B9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF6167E:
  ; XREF IN: 0xFFF5F3C7(Code_Near_Call), 0xFFF5F3D8(Code_Near_Call)
  FFF6167E  7100D0            add     #-30h, sp, sp
  FFF61681  6605              mov.l   #0, r5
  FFF61683  F80616            mov.l   #16h, 30h+var_30[sp]
  FFF61686  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61688  A081              mov.l   r1, 30h+var_28[sp]
  FFF6168A  A08A              mov.l   r2, 30h+var_24[sp]
  FFF6168C  A105              mov.l   r5, 30h+var_20[sp]
  FFF6168E  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61690  A185              mov.l   r5, 30h+var_18[sp]
  FFF61692  A18D              mov.l   r5, 30h+var_14[sp]
  FFF61694  7100D0            add     #-30h, sp, sp
  FFF61697  710230            add     #60h+var_30, sp, r2
  FFF6169A  EF01              mov.l   sp, r1
  FFF6169C  754330            mov.l   #30h, r3 ; '0'
  FFF6169F  7F8F              smovf
  FFF616A1  39FDFB            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF616A4  6718              rtsd    #18h
