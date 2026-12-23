; ============================================================================
; Function: sub_FFF51372
; Address:  0xFFF51372 - 0xFFF5137C (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF389C8 (sub_FFF389C8) [Code_Near_Jump]
;   <- 0xFFF38A6B (sub_FFF38A6B) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF51372:
  ; XREF IN: 0xFFF389C8(Code_Near_Jump), 0xFFF38A6B(Code_Near_Jump)
  FFF51372  6603              mov.l   #0, r3
  FFF51374  6612              mov.l   #1, r2
  FFF51376  66E1              mov.l   #0Eh, r1
  FFF51378  0436FCFB          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
