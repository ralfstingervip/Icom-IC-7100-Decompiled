; ============================================================================
; Function: sub_FFF4D508
; Address:  0xFFF4D508 - 0xFFF4D50E (size=6 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF3448E (sub_FFF34425) [Code_Near_Call]
;   <- 0xFFF34509 (sub_FFF344AC) [Code_Near_Call]
;   <- 0xFFF4CF81 (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4CFA4 (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4D5A4 (sub_FFF4D576) [Code_Near_Call]
;   <- 0xFFF530C6 (sub_FFF37B54) [Code_Near_Call]
;   <- 0xFFF530E7 (sub_FFF37B54) [Code_Near_Call]
;   <- 0xFFF532D6 (sub_FFF532AD) [Code_Near_Call]
;   <- 0xFFF5337F (sub_FFF53336) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5A997 (sub_FFF5A997) [Code_Near_Jump]
; ============================================================================

sub_FFF4D508:
  ; XREF IN: 0xFFF3448E(Code_Near_Call), 0xFFF34509(Code_Near_Call), 0xFFF4CF81(Code_Near_Call), 0xFFF4CFA4(Code_Near_Call), 0xFFF4D5A4(Code_Near_Call), 0xFFF530C6(Code_Near_Call), 0xFFF530E7(Code_Near_Call), 0xFFF532D6(Code_Near_Call), ... (+1)
  FFF4D508  5B22              movu.b  r2, r2
  FFF4D50A  048DD400          bra.a   sub_FFF5A997  ; XREF OUT: 0xFFF5A997:sub_FFF5A997
