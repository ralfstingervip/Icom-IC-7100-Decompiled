; ============================================================================
; Function: sub_FFF0EA22
; Address:  0xFFF0EA22 - 0xFFF0EA2B (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF0EA22:
  FFF0EA22  FB42F88C0000      mov.l   #byte_8CF8, r4  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0EA28  5841              movu.b  [r4], r1
  FFF0EA2A  02                rts
