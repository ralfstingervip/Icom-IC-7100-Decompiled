; ============================================================================
; Function: sub_FFF156DF
; Address:  0xFFF156DF - 0xFFF156E3 (size=4 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF146AA (sub_FFF146A7) [Code_Near_Call]
;   <- 0xFFF23B98 (sub_FFF23B7A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF156DF:
  ; XREF IN: 0xFFF146AA(Code_Near_Call), 0xFFF23B98(Code_Near_Call)
  FFF156DF  04906802          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
