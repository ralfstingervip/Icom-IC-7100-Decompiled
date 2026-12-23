; ============================================================================
; Function: sub_FFF454A3
; Address:  0xFFF454A3 - 0xFFF454AC (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF454A3:
  FFF454A3  FB42E2DB0000      mov.l   #byte_DBE2, r4  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF454A9  B0C1              movu.b  2[r4], r1
  FFF454AB  02                rts
