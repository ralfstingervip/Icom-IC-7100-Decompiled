; ============================================================================
; Function: sub_FFF3895F
; Address:  0xFFF3895F - 0xFFF38969 (size=10 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF3895F:
  ; XREF IN: 0xFFF3896D(Data_Offset)
  FFF3895F  7541BE            mov.l   #-42h, r1
  FFF38962  058B3700          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF38966  3878EA            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
