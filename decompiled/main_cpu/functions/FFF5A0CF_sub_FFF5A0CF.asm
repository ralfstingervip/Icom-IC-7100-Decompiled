; ============================================================================
; Function: sub_FFF5A0CF
; Address:  0xFFF5A0CF - 0xFFF5A0ED (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF59F37 (sub_FFF59EF6) [Code_Near_Call]
;   <- 0xFFF5A2FA (sub_FFF5A21E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EEE5 (sub_FFF4EEE5) [Code_Near_Call]
; ============================================================================

sub_FFF5A0CF:
  ; XREF IN: 0xFFF59F37(Code_Near_Call), 0xFFF5A2FA(Code_Near_Call)
  FFF5A0CF  7100F0            add     #-10h, sp, sp
  FFF5A0D2  E301              mov.l   r1, 10h+var_10[sp]
  FFF5A0D4  C301              mov.b   r1, 10h+var_10[sp]
  FFF5A0D6  8103              mov.b   r3, 10h+var_C[sp]
  FFF5A0D8  3C0500            mov.b   #0, 10h+var_B[sp]
  FFF5A0DB  F909030901        mov.w   #109h, 10h+var_A[sp]
  FFF5A0E0  8202              mov.b   r2, 10h+var_8[sp]
  FFF5A0E2  A088              mov.l   sp, 10h+var_4[sp]
  FFF5A0E4  710104            add     #10h+var_C, sp, r1
  FFF5A0E7  05FE4DFF          bsr.a   sub_FFF4EEE5  ; XREF OUT: 0xFFF4EEE5:sub_FFF4EEE5
  FFF5A0EB  6704              rtsd    #4
