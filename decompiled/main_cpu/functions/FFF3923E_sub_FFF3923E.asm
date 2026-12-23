; ============================================================================
; Function: sub_FFF3923E
; Address:  0xFFF3923E - 0xFFF39248 (size=10 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF3923E:
  ; XREF IN: 0xFFF3924C(Data_Offset)
  FFF3923E  7541CF            mov.l   #-31h, r1
  FFF39241  05AC2E00          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF39245  3899E1            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
