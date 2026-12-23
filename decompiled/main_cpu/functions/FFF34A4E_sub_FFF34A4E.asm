; ============================================================================
; Function: sub_FFF34A4E
; Address:  0xFFF34A4E - 0xFFF34A69 (size=27 bytes, chunks=1)
; ============================================================================

sub_FFF34A4E:
  ; XREF IN: 0xFFF7FDE0(Data_Offset)
  FFF34A4E  FB4289AF0000      mov.l   #byte_AF89, r4  ; XREF OUT: 0x0000AF89:byte_AF89
  FFF34A54  F84400            mov.b   #0, [r4]
  FFF34A57  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF34A5D  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF34A63  F84402            mov.b   #2, [r4]
  FFF34A66  F054              bset    #4, [r5].b
  FFF34A68  02                rts
