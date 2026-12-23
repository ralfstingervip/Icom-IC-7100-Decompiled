; ============================================================================
; Function: sub_FFF5864C
; Address:  0xFFF5864C - 0xFFF5865A (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF5864C:
  FFF5864C  FB4228F70000      mov.l   #byte_F728, r4  ; XREF OUT: 0x0000F728:byte_F728
  FFF58652  B04D              movu.b  1[r4], r5
  FFF58654  6105              cmp     #0, r5
  FFF58656  FCDB11            scne.l  r1
  FFF58659  02                rts
