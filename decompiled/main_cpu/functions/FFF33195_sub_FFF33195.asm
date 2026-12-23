; ============================================================================
; Function: sub_FFF33195
; Address:  0xFFF33195 - 0xFFF33197 (size=2 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3322B (sub_FFF331AB) [Code_Near_Call]
;   <- 0xFFF3336C (sub_FFF3324E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF331A4 (sub_FFF331A4) [Code_Near_Jump]
; ============================================================================

sub_FFF33195:
  ; XREF IN: 0xFFF3322B(Code_Near_Call), 0xFFF3336C(Code_Near_Call)
  FFF33195  2E0F              bra.b   sub_FFF331A4  ; XREF OUT: 0xFFF331A4:sub_FFF331A4
