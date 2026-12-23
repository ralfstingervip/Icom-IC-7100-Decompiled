; ============================================================================
; Function: sub_FFF58686
; Address:  0xFFF58686 - 0xFFF58694 (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF58686:
  FFF58686  FB4228F70000      mov.l   #byte_F728, r4  ; XREF OUT: 0x0000F728:byte_F728
  FFF5868C  B0C5              movu.b  2[r4], r5
  FFF5868E  6105              cmp     #0, r5
  FFF58690  FCDB11            scne.l  r1
  FFF58693  02                rts
