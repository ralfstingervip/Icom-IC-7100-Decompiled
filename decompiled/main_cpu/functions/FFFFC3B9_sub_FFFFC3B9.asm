; ============================================================================
; Function: sub_FFFFC3B9
; Address:  0xFFFFC3B9 - 0xFFFFC3CB (size=18 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF063E8 (sub_FFF063A0) [Code_Near_Call]
;   <- 0xFFF065B3 (sub_FFF06567) [Code_Near_Call]
;   <- 0xFFFFC4CC (sub_FFFFC3CB) [Code_Near_Call]
; ============================================================================

sub_FFFFC3B9:
  ; XREF IN: 0xFFF063E8(Code_Near_Call), 0xFFF065B3(Code_Near_Call), 0xFFFFC4CC(Code_Near_Call)
  FFFFC3B9  5825              movu.b  [r2], r5
  FFFFC3BB  4835              add     [r3], r5
  FFFFC3BD  FC3751            xor     r5, r1
  FFFFC3C0  C321              mov.b   r1, [r2]
  FFFFC3C2  5835              movu.b  [r3], r5
  FFFFC3C4  6215              add     #1, r5
  FFFFC3C6  C335              mov.b   r5, [r3]
  FFFFC3C8  5821              movu.b  [r2], r1
  FFFFC3CA  02                rts
