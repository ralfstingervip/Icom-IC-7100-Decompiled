; ============================================================================
; Function: sub_FFF3CA8E
; Address:  0xFFF3CA8E - 0xFFF3CA99 (size=11 bytes, chunks=1)
; ============================================================================

sub_FFF3CA8E:
  ; XREF IN: 0xFFF82790(Data_Offset), 0xFFF82890(Data_Offset), 0xFFF828B0(Data_Offset), 0xFFF828D0(Data_Offset), 0xFFF828F0(Data_Offset), 0xFFF82910(Data_Offset)
  FFF3CA8E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CA94  F055              bset    #5, [r5].b
  FFF3CA96  F056              bset    #6, [r5].b
  FFF3CA98  02                rts
