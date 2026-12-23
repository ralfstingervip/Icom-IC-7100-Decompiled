; ============================================================================
; Function: sub_FFF6BD4F
; Address:  0xFFF6BD4F - 0xFFF6BD59 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6BD96 (sub_FFF6BD78) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF66158 (sub_FFF66158) [Code_Near_Jump]
; ============================================================================

sub_FFF6BD4F:
  ; XREF IN: 0xFFF6BD96(Code_Near_Call)
  FFF6BD4F  FB1201000080      mov.l   #-7FFFFFFFh, r1
  FFF6BD55  0403A4FF          bra.a   sub_FFF66158  ; XREF OUT: 0xFFF66158:sub_FFF66158
