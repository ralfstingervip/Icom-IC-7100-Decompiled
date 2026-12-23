; ============================================================================
; Function: sub_FFF38694
; Address:  0xFFF38694 - 0xFFF3869E (size=10 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38694:
  ; XREF IN: 0xFFF386A2(Data_Offset)
  FFF38694  754178            mov.l   #78h, r1 ; 'x'
  FFF38697  05563A00          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF3869B  3843ED            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
