; ============================================================================
; Function: sub_FFF53DAF
; Address:  0xFFF53DAF - 0xFFF53DB9 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3887C (sub_FFF3887C) [Code_Near_Jump]
;   <- 0xFFF388E9 (sub_FFF388E9) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF53DAF:
  ; XREF IN: 0xFFF3887C(Code_Near_Jump), 0xFFF388E9(Code_Near_Jump)
  FFF53DAF  6603              mov.l   #0, r3
  FFF53DB1  6612              mov.l   #1, r2
  FFF53DB3  66E1              mov.l   #0Eh, r1
  FFF53DB5  04F9D1FB          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
