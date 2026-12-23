; ============================================================================
; Function: sub_FFF38040
; Address:  0xFFF38040 - 0xFFF3804B (size=11 bytes, chunks=1)
; ============================================================================

sub_FFF38040:
  ; XREF IN: 0xFFF802B8(Data_Offset)
  FFF38040  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF38046  5A415F01          movu.b  15Fh[r4], r1
  FFF3804A  02                rts
