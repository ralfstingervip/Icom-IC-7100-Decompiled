; ============================================================================
; Function: sub_FFF55CF4
; Address:  0xFFF55CF4 - 0xFFF55D02 (size=14 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2E5D3 (sub_FFF38DB3) [Code_Near_Call]
;   <- 0xFFF38817 (sub_FFF38814) [Code_Near_Call]
;   <- 0xFFF5450A (sub_FFF5450A) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF5BFA4 (sub_FFF5BFA4) [Code_Near_Call]
;   -> 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Jump]
; ============================================================================

sub_FFF55CF4:
  ; XREF IN: 0xFFF2E5D3(Code_Near_Call), 0xFFF38817(Code_Near_Call), 0xFFF5450A(Code_Near_Jump)
  FFF55CF4  6603              mov.l   #0, r3
  FFF55CF6  EF32              mov.l   r3, r2
  FFF55CF8  EF31              mov.l   r3, r1
  FFF55CFA  05AA6200          bsr.a   sub_FFF5BFA4  ; XREF OUT: 0xFFF5BFA4:sub_FFF5BFA4
  FFF55CFE  041DF0FF          bra.a   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B
