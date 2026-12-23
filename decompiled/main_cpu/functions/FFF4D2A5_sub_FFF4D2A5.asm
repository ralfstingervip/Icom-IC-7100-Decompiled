; ============================================================================
; Function: sub_FFF4D2A5
; Address:  0xFFF4D2A5 - 0xFFF4D2AB (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53A19 (sub_FFF53958) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF5772B (sub_FFF5772B) [Code_Near_Jump]
; ============================================================================

sub_FFF4D2A5:
  ; XREF IN: 0xFFF53A19(Code_Near_Jump)
  FFF4D2A5  5B11              movu.b  r1, r1
  FFF4D2A7  0484A400          bra.a   sub_FFF5772B  ; XREF OUT: 0xFFF5772B:sub_FFF5772B
