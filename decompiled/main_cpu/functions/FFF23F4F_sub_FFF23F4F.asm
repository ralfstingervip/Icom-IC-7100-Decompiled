; ============================================================================
; Function: sub_FFF23F4F
; Address:  0xFFF23F4F - 0xFFF23F53 (size=4 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23F59 (sub_FFF23F53) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF156B8 (sub_FFF156B8) [Code_Near_Jump]
; ============================================================================

sub_FFF23F4F:
  ; XREF IN: 0xFFF23F59(Code_Near_Jump), 0xFFF23F76(Data_Offset)
  FFF23F4F  046917FF          bra.a   sub_FFF156B8  ; XREF OUT: 0xFFF156B8:sub_FFF156B8
