; ============================================================================
; Function: sub_FFF50945
; Address:  0xFFF50945 - 0xFFF50960 (size=27 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF31DF6 (sub_FFF31D7E) [Code_Near_Call]
;   <- 0xFFF37F58 (sub_FFF37ED7) [Code_Near_Call]
;   <- 0xFFF511E7 (sub_FFF511AB) [Code_Near_Call]
;   <- 0xFFF51291 (sub_FFF51217) [Code_Near_Call]
;   <- 0xFFF5188C (sub_FFF5185C) [Code_Near_Call]
;   <- 0xFFF5209A (sub_FFF52032) [Code_Near_Call]
;   <- 0xFFF52211 (sub_FFF521EF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Jump]
; ============================================================================

sub_FFF50945:
  ; XREF IN: 0xFFF31DF6(Code_Near_Call), 0xFFF37F58(Code_Near_Call), 0xFFF511E7(Code_Near_Call), 0xFFF51291(Code_Near_Call), 0xFFF5188C(Code_Near_Call), 0xFFF5209A(Code_Near_Call), 0xFFF52211(Code_Near_Call)
  FFF50945  6603              mov.l   #0, r3
  FFF50947  5B22              movu.b  r2, r2
  FFF50949  6C42              shll    #4, r2
  FFF5094B  7335378601        add     #18637h, r3, r5
  FFF50950  EF1F              mov.l   r1, r15
  FFF50952  FF2152            add     r5, r2, r1
  FFF50955  4331              sub     r3, r1
  FFF50957  754310            mov.l   #10h, r3
  FFF5095A  EFF2              mov.l   r15, r2
  FFF5095C  04526CFC          bra.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
