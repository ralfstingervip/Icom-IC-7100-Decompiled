; ============================================================================
; Function: sub_FFF0AED9
; Address:  0xFFF0AED9 - 0xFFF0AEE4 (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AED9:
  ; XREF IN: 0xFFF7D7D8(Data_Offset)
  FFF0AED9  FB52BED50000      mov.l   #byte_D5BE, r5  ; XREF OUT: 0x0000D5BE:byte_D5BE
  FFF0AEDF  5852              movu.b  [r5], r2
  FFF0AEE1  38FEFC            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
