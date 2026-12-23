; ============================================================================
; Function: sub_FFF0AECE
; Address:  0xFFF0AECE - 0xFFF0AED9 (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AECE:
  ; XREF IN: 0xFFF7D7C8(Data_Offset)
  FFF0AECE  FB52BDD50000      mov.l   #byte_D5BD, r5  ; XREF OUT: 0x0000D5BD:byte_D5BD
  FFF0AED4  5852              movu.b  [r5], r2
  FFF0AED6  3809FD            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
