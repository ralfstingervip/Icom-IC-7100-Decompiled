; ============================================================================
; Function: sub_FFF61566
; Address:  0xFFF61566 - 0xFFF6158E (size=40 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF5D12D (sub_FFF5D118) [Code_Near_Call]
;   <- 0xFFF5D15F (sub_FFF5D14A) [Code_Near_Call]
;   <- 0xFFF5E7F9 (sub_FFF5E7DB) [Code_Near_Call]
;   <- 0xFFF5F5BF (sub_FFF5F58E) [Code_Near_Call]
;   <- 0xFFF62EC2 (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF62EF9 (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF63744 (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF6421B (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF64245 (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF643AC (sub_FFF6438C) [Code_Near_Call]
;   <- 0xFFF6DE4D (sub_FFF6DE4D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF61566:
  ; XREF IN: 0xFFF5D12D(Code_Near_Call), 0xFFF5D15F(Code_Near_Call), 0xFFF5E7F9(Code_Near_Call), 0xFFF5F5BF(Code_Near_Call), 0xFFF62EC2(Code_Near_Call), 0xFFF62EF9(Code_Near_Call), 0xFFF63744(Code_Near_Call), 0xFFF6421B(Code_Near_Call), ... (+3)
  FFF61566  7100D0            add     #-30h, sp, sp
  FFF61569  6605              mov.l   #0, r5
  FFF6156B  F8060F            mov.l   #0Fh, 30h+var_30[sp]
  FFF6156E  A00D              mov.l   r5, 30h+var_2C[sp]
  FFF61570  A081              mov.l   r1, 30h+var_28[sp]
  FFF61572  A08A              mov.l   r2, 30h+var_24[sp]
  FFF61574  A103              mov.l   r3, 30h+var_20[sp]
  FFF61576  A10C              mov.l   r4, 30h+var_1C[sp]
  FFF61578  A185              mov.l   r5, 30h+var_18[sp]
  FFF6157A  A18D              mov.l   r5, 30h+var_14[sp]
  FFF6157C  7100D0            add     #-30h, sp, sp
  FFF6157F  710230            add     #60h+var_30, sp, r2
  FFF61582  EF01              mov.l   sp, r1
  FFF61584  754330            mov.l   #30h, r3 ; '0'
  FFF61587  7F8F              smovf
  FFF61589  3915FD            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF6158C  6718              rtsd    #18h
