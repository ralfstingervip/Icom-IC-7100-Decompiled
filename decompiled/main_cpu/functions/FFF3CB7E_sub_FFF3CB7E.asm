; ============================================================================
; Function: sub_FFF3CB7E
; Address:  0xFFF3CB7E - 0xFFF3CB87 (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF3CB7E:
  ; XREF IN: 0xFFF82170(Data_Offset)
  FFF3CB7E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CB84  F055              bset    #5, [r5].b
  FFF3CB86  02                rts
