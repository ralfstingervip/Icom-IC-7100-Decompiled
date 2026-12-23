; ============================================================================
; Function: sub_FFF37FEA
; Address:  0xFFF37FEA - 0xFFF37FF9 (size=15 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF287BA (sub_FFF287BA) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF37FEA:
  ; XREF IN: 0xFFF3800B(Data_Offset)
  FFF37FEA  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF37FF0  B959              movu.w  0Ah[r5], r1
  FFF37FF2  05C807FF          bsr.a   sub_FFF287BA  ; XREF OUT: 0xFFF287BA:sub_FFF287BA
  FFF37FF6  38E8F3            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
