; ============================================================================
; Function: sub_FFF26150
; Address:  0xFFF26150 - 0xFFF2616C (size=28 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF11680 (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF1169B (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF26219 (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF2629A (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF262A9 (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF31794 (sub_FFF316AD) [Code_Near_Call]
;   <- 0xFFF33BB1 (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF55BAD (sub_FFF55B61) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
; ============================================================================

sub_FFF26150:
  ; XREF IN: 0xFFF11680(Code_Near_Call), 0xFFF1169B(Code_Near_Call), 0xFFF26219(Code_Near_Call), 0xFFF2629A(Code_Near_Call), 0xFFF262A9(Code_Near_Call), 0xFFF31794(Code_Near_Call), 0xFFF33BB1(Code_Near_Call), 0xFFF55BAD(Code_Near_Call)
  FFF26150  6E67              pushm   r6-r7
  FFF26152  EF17              mov.l   r1, r7
  FFF26154  EF26              mov.l   r2, r6
  FFF26156  05CB5C00          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2615A  EF13              mov.l   r1, r3
  FFF2615C  EF71              mov.l   r7, r1
  FFF2615E  5B62              movu.b  r6, r2
  FFF26160  052752FF          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF26164  6101              cmp     #0, r1
  FFF26166  FCDB10            sceq.l  r1
  FFF26169  3F6702            rtsd    #8, r6-r7
