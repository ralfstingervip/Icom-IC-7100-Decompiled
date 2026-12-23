; ============================================================================
; Function: sub_FFF55CF1
; Address:  0xFFF55CF1 - 0xFFF55CF4 (size=3 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BFA6 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF54F8D (sub_FFF54F8D) [Code_Near_Jump]
; ============================================================================

sub_FFF55CF1:
  ; XREF IN: 0xFFF1BFA6(Code_Near_Call)
  FFF55CF1  389CF2            bra.w   sub_FFF54F8D  ; XREF OUT: 0xFFF54F8D:sub_FFF54F8D
