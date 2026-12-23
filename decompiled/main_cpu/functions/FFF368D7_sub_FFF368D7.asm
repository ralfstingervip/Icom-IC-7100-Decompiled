; ============================================================================
; Function: sub_FFF368D7
; Address:  0xFFF368D7 - 0xFFF368DF (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36B62 (sub_FFF3698E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF06F1B (sub_FFF06F1B) [Code_Near_Call]
;   -> 0xFFF06EED (sub_FFF06EED) [Code_Near_Jump]
; ============================================================================

sub_FFF368D7:
  ; XREF IN: 0xFFF36B62(Code_Near_Call)
  FFF368D7  054406FD          bsr.a   sub_FFF06F1B  ; XREF OUT: 0xFFF06F1B:sub_FFF06F1B
  FFF368DB  041206FD          bra.a   sub_FFF06EED  ; XREF OUT: 0xFFF06EED:sub_FFF06EED
