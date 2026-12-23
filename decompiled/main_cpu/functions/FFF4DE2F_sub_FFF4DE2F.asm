; ============================================================================
; Function: sub_FFF4DE2F
; Address:  0xFFF4DE2F - 0xFFF4DE39 (size=10 bytes, chunks=1)
; ============================================================================

sub_FFF4DE2F:
  FFF4DE2F  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4DE35  59418A            movu.b  8Ah[r4], r1
  FFF4DE38  02                rts
