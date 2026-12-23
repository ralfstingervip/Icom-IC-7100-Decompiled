; ============================================================================
; Function: sub_FFF38706
; Address:  0xFFF38706 - 0xFFF38710 (size=10 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38706:
  ; XREF IN: 0xFFF38714(Data_Offset)
  FFF38706  7541B6            mov.l   #-4Ah, r1
  FFF38709  05E43900          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF3870D  38D1EC            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
