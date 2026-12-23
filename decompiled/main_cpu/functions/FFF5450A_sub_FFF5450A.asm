; ============================================================================
; Function: sub_FFF5450A
; Address:  0xFFF5450A - 0xFFF5450E (size=4 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C8C9 (sub_FFF1C774) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF55CF4 (sub_FFF55CF4) [Code_Near_Jump]
; ============================================================================

sub_FFF5450A:
  ; XREF IN: 0xFFF1C8C9(Code_Near_Call)
  FFF5450A  04EA1700          bra.a   sub_FFF55CF4  ; XREF OUT: 0xFFF55CF4:sub_FFF55CF4
