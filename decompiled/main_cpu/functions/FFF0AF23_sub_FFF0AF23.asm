; ============================================================================
; Function: sub_FFF0AF23
; Address:  0xFFF0AF23 - 0xFFF0AF2E (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AF23:
  ; XREF IN: 0xFFF7D828(Data_Offset)
  FFF0AF23  FB52BCD50000      mov.l   #byte_D5BC, r5  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF0AF29  5852              movu.b  [r5], r2
  FFF0AF2B  38B4FC            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
