; ============================================================================
; Function: sub_FFF3CB75
; Address:  0xFFF3CB75 - 0xFFF3CB7E (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF3CB75:
  ; XREF IN: 0xFFF81D30(Data_Offset), 0xFFF81D50(Data_Offset), 0xFFF825D0(Data_Offset), 0xFFF825F0(Data_Offset), 0xFFF82610(Data_Offset), 0xFFF82630(Data_Offset), 0xFFF82650(Data_Offset), 0xFFF82670(Data_Offset), ... (+21)
  FFF3CB75  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CB7B  F056              bset    #6, [r5].b
  FFF3CB7D  02                rts
