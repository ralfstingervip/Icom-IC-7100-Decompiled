; ============================================================================
; Function: sub_FFF61606
; Address:  0xFFF61606 - 0xFFF6162E (size=40 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF5F670 (sub_FFF5F656) [Code_Near_Call]
;   <- 0xFFF62F6D (sub_FFF62F5B) [Code_Near_Call]
;   <- 0xFFF642A5 (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF643D7 (sub_FFF643D1) [Code_Near_Call]
;   <- 0xFFF643F5 (sub_FFF643E3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF61606:
  ; XREF IN: 0xFFF5F670(Code_Near_Call), 0xFFF62F6D(Code_Near_Call), 0xFFF642A5(Code_Near_Call), 0xFFF643D7(Code_Near_Call), 0xFFF643F5(Code_Near_Call)
  FFF61606  7100D0            add     #-30h, sp, sp
  FFF61609  6605              mov.l   #0, r5
  FFF6160B  F80613            mov.l   #13h, 30h+var_30[sp]
  FFF6160E  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61610  A081              mov.l   r1, 30h+var_28[sp]
  FFF61612  A08A              mov.l   r2, 30h+var_24[sp]
  FFF61614  A103              mov.l   r3, 30h+var_20[sp]
  FFF61616  A10C              mov.l   r4, 30h+var_1C[sp]
  FFF61618  A185              mov.l   r5, 30h+var_18[sp]
  FFF6161A  A18D              mov.l   r5, 30h+var_14[sp]
  FFF6161C  7100D0            add     #-30h, sp, sp
  FFF6161F  710230            add     #60h+var_30, sp, r2
  FFF61622  EF01              mov.l   sp, r1
  FFF61624  754330            mov.l   #30h, r3 ; '0'
  FFF61627  7F8F              smovf
  FFF61629  3975FC            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF6162C  6718              rtsd    #18h
