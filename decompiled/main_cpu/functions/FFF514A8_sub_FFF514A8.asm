; ============================================================================
; Function: sub_FFF514A8
; Address:  0xFFF514A8 - 0xFFF514AE (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34279 (sub_FFF341FC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58EA6 (sub_FFF58EA6) [Code_Near_Jump]
; ============================================================================

sub_FFF514A8:
  ; XREF IN: 0xFFF34279(Code_Near_Call)
  FFF514A8  5F22              movu.w  r2, r2
  FFF514AA  04FC7900          bra.a   sub_FFF58EA6  ; XREF OUT: 0xFFF58EA6:sub_FFF58EA6
