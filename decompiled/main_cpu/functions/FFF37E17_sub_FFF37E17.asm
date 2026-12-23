; ============================================================================
; Function: sub_FFF37E17
; Address:  0xFFF37E17 - 0xFFF37E22 (size=11 bytes, chunks=1)
; ============================================================================

sub_FFF37E17:
  ; XREF IN: 0xFFF80168(Data_Offset)
  FFF37E17  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF37E1D  5A41E101          movu.b  1E1h[r4], r1
  FFF37E21  02                rts
