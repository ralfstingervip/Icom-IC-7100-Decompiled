; ============================================================================
; Function: sub_FFF0ACB6
; Address:  0xFFF0ACB6 - 0xFFF0ACBA (size=4 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0BDE7 (sub_FFF0BDC3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0ACBD (sub_FFF0ACBA) [Code_Near_Jump]
; ============================================================================

sub_FFF0ACB6:
  ; XREF IN: 0xFFF0BDE7(Code_Near_Call)
  FFF0ACB6  7541FB            mov.l   #-5, r1
  FFF0ACB9  0C                bra.s   loc_FFF0ACBD  ; XREF OUT: 0xFFF0ACBD:loc_FFF0ACBD
