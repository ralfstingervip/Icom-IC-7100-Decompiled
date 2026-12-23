; ============================================================================
; Function: sub_FFF3CD4C
; Address:  0xFFF3CD4C - 0xFFF3CD5A (size=14 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2C8DA (sub_FFF2C8DA) [Code_Near_Call]
; ============================================================================

sub_FFF3CD4C:
  ; XREF IN: 0xFFF830F0(Data_Offset), 0xFFF83110(Data_Offset), 0xFFF83130(Data_Offset), 0xFFF83150(Data_Offset), 0xFFF83170(Data_Offset), 0xFFF83190(Data_Offset)
  FFF3CD4C  058EFBFE          bsr.a   sub_FFF2C8DA  ; XREF OUT: 0xFFF2C8DA:sub_FFF2C8DA
  FFF3CD50  FB42E6E60000      mov.l   #byte_E6E6, r4  ; XREF OUT: 0x0000E6E6:byte_E6E6
  FFF3CD56  F84401            mov.b   #1, [r4]
  FFF3CD59  02                rts
