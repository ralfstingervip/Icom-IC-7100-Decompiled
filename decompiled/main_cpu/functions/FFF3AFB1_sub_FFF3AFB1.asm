; ============================================================================
; Function: sub_FFF3AFB1
; Address:  0xFFF3AFB1 - 0xFFF3AFB9 (size=8 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF101FE (sub_FFF101CE) [Code_Near_Call]
;   <- 0xFFF1024A (sub_FFF101CE) [Code_Near_Call]
;   <- 0xFFF3AFC6 (sub_FFF3AFB9) [Code_Near_Call]
; ============================================================================

sub_FFF3AFB1:
  ; XREF IN: 0xFFF101FE(Code_Near_Call), 0xFFF1024A(Code_Near_Call), 0xFFF3AFC6(Code_Near_Call)
  FFF3AFB1  5B15              movu.b  r1, r5
  FFF3AFB3  6195              cmp     #9, r5
  FFF3AFB5  FCDB18            scge.l  r1
  FFF3AFB8  02                rts
