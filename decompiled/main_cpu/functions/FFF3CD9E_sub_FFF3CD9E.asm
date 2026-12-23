; ============================================================================
; Function: sub_FFF3CD9E
; Address:  0xFFF3CD9E - 0xFFF3CDAA (size=12 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF287BA (sub_FFF287BA) [Code_Near_Jump]
; ============================================================================

sub_FFF3CD9E:
  ; XREF IN: 0xFFF83D70(Data_Offset)
  FFF3CD9E  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3CDA4  B959              movu.w  0Ah[r5], r1
  FFF3CDA6  0414BAFE          bra.a   sub_FFF287BA  ; XREF OUT: 0xFFF287BA:sub_FFF287BA
