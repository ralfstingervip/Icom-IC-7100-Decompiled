; ============================================================================
; Function: sub_FFF3CD15
; Address:  0xFFF3CD15 - 0xFFF3CD22 (size=13 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF59CC2 (sub_FFF59CC2) [Code_Near_Jump]
; ============================================================================

sub_FFF3CD15:
  ; XREF IN: 0xFFF82EB0(Data_Offset)
  FFF3CD15  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3CD1B  595190            movu.b  90h[r5], r1
  FFF3CD1E  04A4CF01          bra.a   sub_FFF59CC2  ; XREF OUT: 0xFFF59CC2:sub_FFF59CC2
