; ============================================================================
; Function: sub_FFF0B028
; Address:  0xFFF0B028 - 0xFFF0B036 (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF0B028:
  ; XREF IN: 0xFFF7D988(Data_Offset)
  FFF0B028  FB52FFD50000      mov.l   #byte_D5FF, r5  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF0B02E  5854              movu.b  [r5], r4
  FFF0B030  6214              add     #1, r4
  FFF0B032  FD2014            mov.b   r4, [r1+]
  FFF0B035  02                rts
