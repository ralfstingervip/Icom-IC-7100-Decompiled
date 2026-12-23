; ============================================================================
; Function: sub_FFF3CA85
; Address:  0xFFF3CA85 - 0xFFF3CA8E (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF3CA85:
  ; XREF IN: 0xFFF822F0(Data_Offset)
  FFF3CA85  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CA8B  F052              bset    #2, [r5].b
  FFF3CA8D  02                rts
