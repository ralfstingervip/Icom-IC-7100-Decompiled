; ============================================================================
; Function: sub_FFF437F8
; Address:  0xFFF437F8 - 0xFFF43801 (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF437F8:
  FFF437F8  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF437FE  B0C9              movu.b  3[r4], r1
  FFF43800  02                rts
