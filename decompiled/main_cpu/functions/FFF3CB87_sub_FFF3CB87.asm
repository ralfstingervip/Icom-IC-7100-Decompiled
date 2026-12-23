; ============================================================================
; Function: sub_FFF3CB87
; Address:  0xFFF3CB87 - 0xFFF3CBB0 (size=41 bytes, chunks=1)
; ============================================================================

sub_FFF3CB87:
  ; XREF IN: 0xFFF82190(Data_Offset)
  FFF3CB87  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3CB8D  594524            movu.b  24h[r4], r5
  FFF3CB90  6105              cmp     #0, r5
  FFF3CB92  2115              bne.b   loc_FFF3CBA7  ; XREF OUT: 0xFFF3CBA7:loc_FFF3CBA7
  FFF3CB94  FB5245AA0000      mov.l   #byte_AA45, r5  ; XREF OUT: 0x0000AA45:byte_AA45
  FFF3CB9A  F05E              bclr    #6, [r5].b
  FFF3CB9C  F055              bset    #5, [r5].b
  FFF3CB9E  FB52FCD90000      mov.l   #byte_D9FC, r5  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF3CBA4  3C5400            mov.b   #0, 4[r5]
loc_FFF3CBA7:
  ; XREF IN: 0xFFF3CB92(Code_Near_Jump)
  FFF3CBA7  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CBAD  F055              bset    #5, [r5].b
  FFF3CBAF  02                rts
