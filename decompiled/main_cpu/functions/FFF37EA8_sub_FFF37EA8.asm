; ============================================================================
; Function: sub_FFF37EA8
; Address:  0xFFF37EA8 - 0xFFF37EB3 (size=11 bytes, chunks=1)
; ============================================================================

sub_FFF37EA8:
  ; XREF IN: 0xFFF801C8(Data_Offset)
  FFF37EA8  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF37EAE  5A415D01          movu.b  15Dh[r4], r1
  FFF37EB2  02                rts
