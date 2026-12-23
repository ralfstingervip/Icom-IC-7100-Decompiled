; ============================================================================
; Function: sub_FFF3886E
; Address:  0xFFF3886E - 0xFFF3887C (size=14 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF53C1C (sub_FFF53C1C) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF3886E:
  ; XREF IN: 0xFFF3888B(Data_Offset)
  FFF3886E  05AEB301          bsr.a   sub_FFF53C1C  ; XREF OUT: 0xFFF53C1C:sub_FFF53C1C
  FFF38872  7541A8            mov.l   #-58h, r1
  FFF38875  05783800          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF38879  3865EB            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
