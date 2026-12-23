; ============================================================================
; Function: sub_FFF3835B
; Address:  0xFFF3835B - 0xFFF38365 (size=10 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF3835B:
  ; XREF IN: 0xFFF38369(Data_Offset)
  FFF3835B  754179            mov.l   #79h, r1 ; 'y'
  FFF3835E  058F3D00          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF38362  387CF0            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
