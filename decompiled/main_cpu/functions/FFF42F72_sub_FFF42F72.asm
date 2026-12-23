; ============================================================================
; Function: sub_FFF42F72
; Address:  0xFFF42F72 - 0xFFF42F7B (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF42F72:
  FFF42F72  FB42E3DA0000      mov.l   #byte_DAE3, r4  ; XREF OUT: 0x0000DAE3:byte_DAE3
  FFF42F78  5841              movu.b  [r4], r1
  FFF42F7A  02                rts
