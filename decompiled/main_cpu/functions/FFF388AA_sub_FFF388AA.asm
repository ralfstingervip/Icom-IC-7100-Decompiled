; ============================================================================
; Function: sub_FFF388AA
; Address:  0xFFF388AA - 0xFFF388B4 (size=10 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF388AA:
  ; XREF IN: 0xFFF388B8(Data_Offset)
  FFF388AA  7541A3            mov.l   #-5Dh, r1
  FFF388AD  05403800          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF388B1  382DEB            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
