; ============================================================================
; Function: sub_FFF3CCEE
; Address:  0xFFF3CCEE - 0xFFF3CCF7 (size=9 bytes, chunks=1)
; ============================================================================

sub_FFF3CCEE:
  ; XREF IN: 0xFFF81ED0(Data_Offset)
  FFF3CCEE  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3CCF4  F05D              bclr    #5, [r5].b
  FFF3CCF6  02                rts
