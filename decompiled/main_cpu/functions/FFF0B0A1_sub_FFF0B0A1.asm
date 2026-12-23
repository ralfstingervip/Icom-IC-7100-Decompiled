; ============================================================================
; Function: sub_FFF0B0A1
; Address:  0xFFF0B0A1 - 0xFFF0B0AD (size=12 bytes, chunks=1)
; ============================================================================

sub_FFF0B0A1:
  ; XREF IN: 0xFFF7D9F8(Data_Offset)
  FFF0B0A1  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0B0A7  5845              movu.b  [r4], r5
  FFF0B0A9  FD2015            mov.b   r5, [r1+]
  FFF0B0AC  02                rts
