; ============================================================================
; Function: sub_FFF0AF2E
; Address:  0xFFF0AF2E - 0xFFF0AF39 (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AF2E:
  ; XREF IN: 0xFFF7D838(Data_Offset)
  FFF0AF2E  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0AF34  B0D2              movu.b  2[r5], r2
  FFF0AF36  38A9FC            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
