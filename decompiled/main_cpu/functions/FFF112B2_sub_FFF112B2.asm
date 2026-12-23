; ============================================================================
; Function: sub_FFF112B2
; Address:  0xFFF112B2 - 0xFFF112D5 (size=35 bytes, chunks=1)
; ============================================================================

sub_FFF112B2:
  ; XREF IN: 0xFFF7E498(Data_Offset)
  FFF112B2  FB5210040000      mov.l   #byte_410, r5  ; XREF OUT: 0x00000410:byte_410
  FFF112B8  F15F04            bclr    #7, 4[r5].b
  FFF112BB  F15E04            bclr    #6, 4[r5].b
  FFF112BE  FB22EDC30000      mov.l   #byte_C3ED, r2  ; XREF OUT: 0x0000C3ED:byte_C3ED
  FFF112C4  F420              btst    #0, [r2].b
  FFF112C6  FCF55204          bmgeu   #5, 4[r5].b
  FFF112CA  F52001            btst    #0, 1[r2].b
  FFF112CD  FCF15204          bmgeu   #4, 4[r5].b
  FFF112D1  F15A04            bclr    #2, 4[r5].b
  FFF112D4  02                rts
