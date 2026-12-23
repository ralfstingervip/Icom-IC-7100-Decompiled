; ============================================================================
; Function: sub_FFF6153E
; Address:  0xFFF6153E - 0xFFF61566 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F538 (sub_FFF5F525) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF6153E:
  ; XREF IN: 0xFFF5F538(Code_Near_Call)
  FFF6153E  7100D0            add     #-30h, sp, sp
  FFF61541  6605              mov.l   #0, r5
  FFF61543  F8060E            mov.l   #0Eh, 30h+var_30[sp]
  FFF61546  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61548  A081              mov.l   r1, 30h+var_28[sp]
  FFF6154A  A08A              mov.l   r2, 30h+var_24[sp]
  FFF6154C  A105              mov.l   r5, 30h+var_20[sp]
  FFF6154E  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61550  A185              mov.l   r5, 30h+var_18[sp]
  FFF61552  A18D              mov.l   r5, 30h+var_14[sp]
  FFF61554  7100D0            add     #-30h, sp, sp
  FFF61557  710230            add     #60h+var_30, sp, r2
  FFF6155A  EF01              mov.l   sp, r1
  FFF6155C  754330            mov.l   #30h, r3 ; '0'
  FFF6155F  7F8F              smovf
  FFF61561  393DFD            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF61564  6718              rtsd    #18h
