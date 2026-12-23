; ============================================================================
; Function: sub_FFF68F71
; Address:  0xFFF68F71 - 0xFFF68F7F (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF68F71:
  ; XREF IN: 0xFFF69180(Data_Offset), 0xFFF691A9(Data_Offset), 0xFFF691C1(Data_Offset), 0xFFF6AE4C(Data_Offset), 0xFFF6AE69(Data_Offset)
  FFF68F71  FB42C68A0000      mov.l   #byte_8AC6, r4  ; XREF OUT: 0x00008AC6:byte_8AC6
  FFF68F77  F84400            mov.b   #0, [r4]
  FFF68F7A  C011              mov.b   [r1], [r1]
  FFF68F7C  6621              mov.l   #2, r1
  FFF68F7E  02                rts
