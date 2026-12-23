; ============================================================================
; Function: sub_FFF0A7CD
; Address:  0xFFF0A7CD - 0xFFF0A7DB (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF0A7CD:
  ; XREF IN: 0xFFF7DB2C(Data_Offset)
  FFF0A7CD  FB4262340000      mov.l   #byte_3462, r4  ; XREF OUT: 0x00003462:byte_3462
  FFF0A7D3  5845              movu.b  [r4], r5
  FFF0A7D5  6115              cmp     #1, r5
  FFF0A7D7  FCDB11            scne.l  r1
  FFF0A7DA  02                rts
