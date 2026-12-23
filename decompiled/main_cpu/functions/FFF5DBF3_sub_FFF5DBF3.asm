; ============================================================================
; Function: sub_FFF5DBF3
; Address:  0xFFF5DBF3 - 0xFFF5DC0C (size=25 bytes, chunks=1)
; ============================================================================

sub_FFF5DBF3:
  FFF5DBF3  FB4234690000      mov.l   #byte_6934, r4  ; XREF OUT: 0x00006934:byte_6934
  FFF5DBF9  5C41              movu.w  [r4], r1
  FFF5DBFB  FB4236690000      mov.l   #byte_6936, r4  ; XREF OUT: 0x00006936:byte_6936
  FFF5DC01  7611FF00          mul     #0FFh, r1
  FFF5DC05  06E00841          div     [r4].uw, r1
  FFF5DC09  5B11              movu.b  r1, r1
  FFF5DC0B  02                rts
