; ============================================================================
; Function: sub_FFF11285
; Address:  0xFFF11285 - 0xFFF112B2 (size=45 bytes, chunks=1)
; ============================================================================

sub_FFF11285:
  ; XREF IN: 0xFFF7E488(Data_Offset)
  FFF11285  FB5210040000      mov.l   #byte_410, r5  ; XREF OUT: 0x00000410:byte_410
  FFF1128B  FB22D41A0100      mov.l   #byte_11AD4, r2  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF11291  F420              btst    #0, [r2].b
  FFF11293  FCFD5204          bmgeu   #7, 4[r5].b
  FFF11297  FB22EDC30000      mov.l   #byte_C3ED, r2  ; XREF OUT: 0x0000C3ED:byte_C3ED
  FFF1129D  F420              btst    #0, [r2].b
  FFF1129F  FCF55204          bmgeu   #5, 4[r5].b
  FFF112A3  F52001            btst    #0, 1[r2].b
  FFF112A6  FCF15204          bmgeu   #4, 4[r5].b
  FFF112AA  F52043            btst    #0, 43h[r2].b
  FFF112AD  FCE95204          bmgeu   #2, 4[r5].b
  FFF112B1  02                rts
