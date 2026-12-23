; ============================================================================
; Function: sub_FFF0E4E0
; Address:  0xFFF0E4E0 - 0xFFF0E4F2 (size=18 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2177A (sub_FFF21764) [Code_Near_Call]
;   <- 0xFFF3AEA3 (sub_FFF3AE65) [Code_Near_Call]
;   <- 0xFFF3AF51 (sub_FFF3AF15) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF10C0D (sub_FFF10C0D) [Code_Near_Call]
;   -> 0xFFF0E4D1 (sub_FFF0E4D1) [Code_Near_Jump]
; ============================================================================

sub_FFF0E4E0:
  ; XREF IN: 0xFFF2177A(Code_Near_Call), 0xFFF3AEA3(Code_Near_Call), 0xFFF3AF51(Code_Near_Call)
  FFF0E4E0  7EA6              push.l  r6
  FFF0E4E2  EF16              mov.l   r1, r6
  FFF0E4E4  05292700          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF0E4E8  EF12              mov.l   r1, r2
  FFF0E4EA  6613              mov.l   #1, r3
  FFF0E4EC  EF61              mov.l   r6, r1
  FFF0E4EE  7EB6              pop     r6
  FFF0E4F0  2EE1              bra.b   sub_FFF0E4D1  ; XREF OUT: 0xFFF0E4D1:sub_FFF0E4D1
