; ============================================================================
; Function: sub_FFF0B0FF
; Address:  0xFFF0B0FF - 0xFFF0B10D (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF0B0FF:
  ; XREF IN: 0xFFF7DA58(Data_Offset)
  FFF0B0FF  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0B105  5A455801          movu.b  158h[r4], r5
  FFF0B109  FD2015            mov.b   r5, [r1+]
  FFF0B10C  02                rts
