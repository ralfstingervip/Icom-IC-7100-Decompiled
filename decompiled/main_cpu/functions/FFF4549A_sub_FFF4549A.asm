; ============================================================================
; Function: sub_FFF4549A
; Address:  0xFFF4549A - 0xFFF454A3 (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF4549A:
  FFF4549A  FB42E2DB0000      mov.l   #byte_DBE2, r4  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF454A0  B049              movu.b  1[r4], r1
  FFF454A2  02                rts
