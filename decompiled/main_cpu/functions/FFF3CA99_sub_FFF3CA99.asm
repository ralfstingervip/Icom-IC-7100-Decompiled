; ============================================================================
; Function: sub_FFF3CA99
; Address:  0xFFF3CA99 - 0xFFF3CAA2 (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF3CA99:
  ; XREF IN: 0xFFF81DD0(Data_Offset)
  FFF3CA99  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CA9F  F057              bset    #7, [r5].b
  FFF3CAA1  02                rts
