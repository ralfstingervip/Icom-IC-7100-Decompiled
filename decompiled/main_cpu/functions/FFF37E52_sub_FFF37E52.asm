; ============================================================================
; Function: sub_FFF37E52
; Address:  0xFFF37E52 - 0xFFF37E5A (size=8 bytes, chunks=1)
; ============================================================================

sub_FFF37E52:
  ; XREF IN: 0xFFF801D8(Data_Offset)
  FFF37E52  5B11              movu.b  r1, r1
  FFF37E54  6131              cmp     #3, r1
  FFF37E56  FCDB10            sceq.l  r1
  FFF37E59  02                rts
