; ============================================================================
; Function: sub_FFF0AEC3
; Address:  0xFFF0AEC3 - 0xFFF0AECE (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AEC3:
  ; XREF IN: 0xFFF7D7B8(Data_Offset)
  FFF0AEC3  FB52BBD50000      mov.l   #byte_D5BB, r5  ; XREF OUT: 0x0000D5BB:byte_D5BB
  FFF0AEC9  5852              movu.b  [r5], r2
  FFF0AECB  3814FD            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
