; ============================================================================
; Function: sub_FFF427CB
; Address:  0xFFF427CB - 0xFFF427DB (size=16 bytes, chunks=1)
; ============================================================================

sub_FFF427CB:
  ; XREF IN: 0xFFF87604(Data_Offset)
  FFF427CB  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF427D1  EF14              mov.l   r1, r4
  FFF427D3  F453              btst    #3, [r5].b
  FFF427D5  1B                bne.s   loc_FFF427D8  ; XREF OUT: 0xFFF427D8:loc_FFF427D8
  FFF427D6  6644              mov.l   #4, r4
loc_FFF427D8:
  ; XREF IN: 0xFFF427D5(Code_Near_Jump)
  FFF427D8  5B41              movu.b  r4, r1
  FFF427DA  02                rts
