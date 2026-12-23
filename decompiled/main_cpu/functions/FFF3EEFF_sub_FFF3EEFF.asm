; ============================================================================
; Function: sub_FFF3EEFF
; Address:  0xFFF3EEFF - 0xFFF3EF02 (size=3 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF341DE (sub_FFF341BC) [Code_Near_Call]
;   <- 0xFFF3429A (sub_FFF341FC) [Code_Near_Call]
;   <- 0xFFF34321 (sub_FFF342B3) [Code_Near_Call]
;   <- 0xFFF343A2 (sub_FFF34336) [Code_Near_Call]
;   <- 0xFFF3449E (sub_FFF34425) [Code_Near_Call]
;   <- 0xFFF346D2 (sub_FFF3469E) [Code_Near_Call]
;   <- 0xFFF3EFF4 (sub_FFF3EFEA) [Code_Near_Jump]
;   <- 0xFFF4C155 (sub_FFF4C0BF) [Code_Near_Call]
;   <- 0xFFF4C328 (sub_FFF4C291) [Code_Near_Call]
;   <- 0xFFF4E4A7 (sub_FFF4E48E) [Code_Near_Jump]
;   <- 0xFFF4E4F3 (sub_FFF4E4AB) [Code_Near_Call]
;   <- 0xFFF4E54C (sub_FFF4E4FC) [Code_Near_Call]
;   <- 0xFFF4F2FB (sub_FFF4F2FB) [Code_Near_Jump]
;   <- 0xFFF56DAB (sub_FFF56CE8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3EA31 (sub_FFF3EA31) [Code_Near_Jump]
; ============================================================================

sub_FFF3EEFF:
  ; XREF IN: 0xFFF341DE(Code_Near_Call), 0xFFF3429A(Code_Near_Call), 0xFFF34321(Code_Near_Call), 0xFFF343A2(Code_Near_Call), 0xFFF3449E(Code_Near_Call), 0xFFF346D2(Code_Near_Call), 0xFFF3EFF4(Code_Near_Jump), 0xFFF4C155(Code_Near_Call), ... (+6)
  FFF3EEFF  3832FB            bra.w   sub_FFF3EA31  ; XREF OUT: 0xFFF3EA31:sub_FFF3EA31
