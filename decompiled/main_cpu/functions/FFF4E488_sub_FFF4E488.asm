; ============================================================================
; Function: sub_FFF4E488
; Address:  0xFFF4E488 - 0xFFF4E48E (size=6 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0B7CB (sub_FFF0B7BF) [Code_Near_Call]
;   <- 0xFFF2EA98 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2EB37 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF4BFAE (sub_FFF4BD49) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EEB5 (sub_FFF4EEB5) [Code_Near_Jump]
; ============================================================================

sub_FFF4E488:
  ; XREF IN: 0xFFF0B7CB(Code_Near_Call), 0xFFF2EA98(Code_Near_Call), 0xFFF2EB37(Code_Near_Call), 0xFFF4BFAE(Code_Near_Call)
  FFF4E488  5B22              movu.b  r2, r2
  FFF4E48A  042B0A00          bra.a   sub_FFF4EEB5  ; XREF OUT: 0xFFF4EEB5:sub_FFF4EEB5
