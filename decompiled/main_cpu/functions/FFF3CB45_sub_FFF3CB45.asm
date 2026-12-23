; ============================================================================
; Function: sub_FFF3CB45
; Address:  0xFFF3CB45 - 0xFFF3CB54 (size=15 bytes, chunks=1)
; ============================================================================

sub_FFF3CB45:
  ; XREF IN: 0xFFF82110(Data_Offset)
  FFF3CB45  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CB4B  5845              movu.b  [r4], r5
  FFF3CB4D  7635E000          or      #0E0h, r5
  FFF3CB51  C345              mov.b   r5, [r4]
  FFF3CB53  02                rts
