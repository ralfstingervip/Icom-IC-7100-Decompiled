; ============================================================================
; Function: sub_FFF38A2C
; Address:  0xFFF38A2C - 0xFFF38A36 (size=10 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38A2C:
  ; XREF IN: 0xFFF38A3A(Data_Offset)
  FFF38A2C  7541A4            mov.l   #-5Ch, r1
  FFF38A2F  05BE3600          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF38A33  38ABE9            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
