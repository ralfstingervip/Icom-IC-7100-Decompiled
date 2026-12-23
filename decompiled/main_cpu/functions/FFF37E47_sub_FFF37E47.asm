; ============================================================================
; Function: sub_FFF37E47
; Address:  0xFFF37E47 - 0xFFF37E52 (size=11 bytes, chunks=1)
; ============================================================================

sub_FFF37E47:
  ; XREF IN: 0xFFF80198(Data_Offset)
  FFF37E47  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF37E4D  5A41B405          movu.b  5B4h[r4], r1
  FFF37E51  02                rts
