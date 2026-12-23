; ============================================================================
; Function: sub_FFF4D1E9
; Address:  0xFFF4D1E9 - 0xFFF4D1EF (size=6 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF4CC79 (sub_FFF4CC77) [Code_Near_Call]
;   <- 0xFFF4CC8E (sub_FFF4CC86) [Code_Near_Call]
;   <- 0xFFF4CCAF (sub_FFF4CCA9) [Code_Near_Call]
;   <- 0xFFF4CCF3 (sub_FFF4CCC5) [Code_Near_Call]
;   <- 0xFFF4CD0F (sub_FFF4CD00) [Code_Near_Call]
;   <- 0xFFF4CFCE (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4D027 (sub_FFF4CFF7) [Code_Near_Call]
;   <- 0xFFF4D33A (sub_FFF4D2B3) [Code_Near_Call]
;   <- 0xFFF4D9BF (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4DBD7 (sub_FFF4DBB2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57411 (sub_FFF57411) [Code_Near_Jump]
; ============================================================================

sub_FFF4D1E9:
  ; XREF IN: 0xFFF4CC79(Code_Near_Call), 0xFFF4CC8E(Code_Near_Call), 0xFFF4CCAF(Code_Near_Call), 0xFFF4CCF3(Code_Near_Call), 0xFFF4CD0F(Code_Near_Call), 0xFFF4CFCE(Code_Near_Call), 0xFFF4D027(Code_Near_Call), 0xFFF4D33A(Code_Near_Call), ... (+2)
  FFF4D1E9  5B11              movu.b  r1, r1
  FFF4D1EB  0426A200          bra.a   sub_FFF57411  ; XREF OUT: 0xFFF57411:sub_FFF57411
