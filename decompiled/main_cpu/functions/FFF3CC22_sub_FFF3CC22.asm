; ============================================================================
; Function: sub_FFF3CC22
; Address:  0xFFF3CC22 - 0xFFF3CC2B (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF3CC22:
  ; XREF IN: 0xFFF82510(Data_Offset), 0xFFF82530(Data_Offset)
  FFF3CC22  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CC28  F056              bset    #6, [r5].b
  FFF3CC2A  02                rts
