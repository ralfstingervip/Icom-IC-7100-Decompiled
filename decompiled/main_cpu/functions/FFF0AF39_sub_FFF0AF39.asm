; ============================================================================
; Function: sub_FFF0AF39
; Address:  0xFFF0AF39 - 0xFFF0AF44 (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AF39:
  ; XREF IN: 0xFFF7D848(Data_Offset)
  FFF0AF39  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0AF3F  B0DA              movu.b  3[r5], r2
  FFF0AF41  389EFC            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
