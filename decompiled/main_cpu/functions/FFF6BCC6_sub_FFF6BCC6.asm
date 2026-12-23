; ============================================================================
; Function: sub_FFF6BCC6
; Address:  0xFFF6BCC6 - 0xFFF6BCCA (size=4 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1FCEE (sub_FFF1FCB0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF660DD (sub_FFF660DD) [Code_Near_Jump]
; ============================================================================

sub_FFF6BCC6:
  ; XREF IN: 0xFFF1FCEE(Code_Near_Call)
  FFF6BCC6  0417A4FF          bra.a   sub_FFF660DD  ; XREF OUT: 0xFFF660DD:sub_FFF660DD
