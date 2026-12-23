; ============================================================================
; Function: sub_FFF42CCD
; Address:  0xFFF42CCD - 0xFFF42CCF (size=2 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF04EE7 (sub_FFF04EE7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF42CEB (sub_FFF42CEB) [Code_Near_Jump]
; ============================================================================

sub_FFF42CCD:
  ; XREF IN: 0xFFF04EE7(Code_Near_Call)
  FFF42CCD  2E1E              bra.b   sub_FFF42CEB  ; XREF OUT: 0xFFF42CEB:sub_FFF42CEB
