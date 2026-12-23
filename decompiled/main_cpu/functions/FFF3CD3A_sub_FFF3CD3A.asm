; ============================================================================
; Function: sub_FFF3CD3A
; Address:  0xFFF3CD3A - 0xFFF3CD48 (size=14 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2C8DA (sub_FFF2C8DA) [Code_Near_Call]
; ============================================================================

sub_FFF3CD3A:
  ; XREF IN: 0xFFF82F50(Data_Offset)
  FFF3CD3A  05A0FBFE          bsr.a   sub_FFF2C8DA  ; XREF OUT: 0xFFF2C8DA:sub_FFF2C8DA
  FFF3CD3E  FB42E6E60000      mov.l   #byte_E6E6, r4  ; XREF OUT: 0x0000E6E6:byte_E6E6
  FFF3CD44  F84401            mov.b   #1, [r4]
  FFF3CD47  02                rts
