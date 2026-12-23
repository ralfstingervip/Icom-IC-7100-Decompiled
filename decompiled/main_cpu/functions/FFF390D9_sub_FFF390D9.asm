; ============================================================================
; Function: sub_FFF390D9
; Address:  0xFFF390D9 - 0xFFF390E3 (size=10 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF390D9:
  ; XREF IN: 0xFFF390E7(Data_Offset)
  FFF390D9  3905E3            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF390DC  75415B            mov.l   #5Bh, r1 ; '['
  FFF390DF  040E3000          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
