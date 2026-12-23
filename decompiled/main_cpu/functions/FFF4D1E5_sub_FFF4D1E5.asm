; ============================================================================
; Function: sub_FFF4D1E5
; Address:  0xFFF4D1E5 - 0xFFF4D1E9 (size=4 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF37B06 (sub_FFF37AFC) [Code_Near_Call]
;   <- 0xFFF3B706 (sub_FFF3B6FA) [Code_Near_Call]
;   <- 0xFFF52301 (sub_FFF522DE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Jump]
; ============================================================================

sub_FFF4D1E5:
  ; XREF IN: 0xFFF37B06(Code_Near_Call), 0xFFF3B706(Code_Near_Call), 0xFFF52301(Code_Near_Call)
  FFF4D1E5  0420A200          bra.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
