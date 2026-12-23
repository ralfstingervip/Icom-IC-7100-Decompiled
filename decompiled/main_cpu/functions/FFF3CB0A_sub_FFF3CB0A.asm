; ============================================================================
; Function: sub_FFF3CB0A
; Address:  0xFFF3CB0A - 0xFFF3CB15 (size=11 bytes, chunks=1)
; ============================================================================

sub_FFF3CB0A:
  ; XREF IN: 0xFFF82A50(Data_Offset)
  FFF3CB0A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CB10  F056              bset    #6, [r5].b
  FFF3CB12  F055              bset    #5, [r5].b
  FFF3CB14  02                rts
