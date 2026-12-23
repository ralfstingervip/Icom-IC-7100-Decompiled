; ============================================================================
; Function: sub_FFF37FE2
; Address:  0xFFF37FE2 - 0xFFF37FEA (size=8 bytes, chunks=1)
; ============================================================================

sub_FFF37FE2:
  ; XREF IN: 0xFFF80298(Data_Offset)
  FFF37FE2  5B11              movu.b  r1, r1
  FFF37FE4  6121              cmp     #2, r1
  FFF37FE6  FCDB10            sceq.l  r1
  FFF37FE9  02                rts
