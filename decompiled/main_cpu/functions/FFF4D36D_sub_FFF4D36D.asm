; ============================================================================
; Function: sub_FFF4D36D
; Address:  0xFFF4D36D - 0xFFF4D373 (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D460 (sub_FFF4D43C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58EA6 (sub_FFF58EA6) [Code_Near_Jump]
; ============================================================================

sub_FFF4D36D:
  ; XREF IN: 0xFFF4D460(Code_Near_Call)
  FFF4D36D  5F22              movu.w  r2, r2
  FFF4D36F  0437BB00          bra.a   sub_FFF58EA6  ; XREF OUT: 0xFFF58EA6:sub_FFF58EA6
