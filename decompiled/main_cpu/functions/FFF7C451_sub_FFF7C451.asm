; ============================================================================
; Function: sub_FFF7C451
; Address:  0xFFF7C451 - 0xFFF7C462 (size=17 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF7AE31 (sub_FFF7ADB7) [Code_Near_Call]
;   <- 0xFFF7AFB0 (sub_FFF7AF85) [Code_Near_Jump]
;   <- 0xFFF7B383 (sub_FFF7B349) [Code_Near_Call]
;   <- 0xFFF7B4CD (sub_FFF7B493) [Code_Near_Call]
;   <- 0xFFF7C1C6 (sub_FFF7C0B4) [Code_Near_Call]
; ============================================================================

sub_FFF7C451:
  ; XREF IN: 0xFFF7AE31(Code_Near_Call), 0xFFF7AFB0(Code_Near_Jump), 0xFFF7B383(Code_Near_Call), 0xFFF7B4CD(Code_Near_Call), 0xFFF7C1C6(Code_Near_Call)
  FFF7C451  6080              sub     #8, sp
  FFF7C453  F8020000F87F      mov.l   #7FF80000h, 8+var_8[sp]
  FFF7C459  3E0100            mov.l   #0, 8+var_4[sp]
  FFF7C45C  EC02              mov.l   8+var_8[sp], r2
  FFF7C45E  A809              mov.l   8+var_4[sp], r1
  FFF7C460  6702              rtsd    #2
