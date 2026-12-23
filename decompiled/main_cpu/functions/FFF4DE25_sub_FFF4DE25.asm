; ============================================================================
; Function: sub_FFF4DE25
; Address:  0xFFF4DE25 - 0xFFF4DE2F (size=10 bytes, chunks=1)
; ============================================================================

sub_FFF4DE25:
  FFF4DE25  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4DE2B  594196            movu.b  96h[r4], r1
  FFF4DE2E  02                rts
