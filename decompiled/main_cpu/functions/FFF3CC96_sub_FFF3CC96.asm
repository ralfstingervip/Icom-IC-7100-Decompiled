; ============================================================================
; Function: sub_FFF3CC96
; Address:  0xFFF3CC96 - 0xFFF3CC9F (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF3CC96:
  ; XREF IN: 0xFFF82BF0(Data_Offset)
  FFF3CC96  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CC9C  F054              bset    #4, [r5].b
  FFF3CC9E  02                rts
