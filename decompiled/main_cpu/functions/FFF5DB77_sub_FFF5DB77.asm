; ============================================================================
; Function: sub_FFF5DB77
; Address:  0xFFF5DB77 - 0xFFF5DB7D (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5E937 (sub_FFF5E91A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF5DB77:
  ; XREF IN: 0xFFF5E937(Code_Near_Call)
  FFF5DB77  6671              mov.l   #7, r1
  FFF5DB79  04D72AFA          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
