; ============================================================================
; Function: sub_FFF38017
; Address:  0xFFF38017 - 0xFFF38022 (size=11 bytes, chunks=1)
; ============================================================================

sub_FFF38017:
  ; XREF IN: 0xFFF80288(Data_Offset)
  FFF38017  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3801D  5A415E01          movu.b  15Eh[r4], r1
  FFF38021  02                rts
