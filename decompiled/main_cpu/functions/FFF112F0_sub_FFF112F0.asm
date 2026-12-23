; ============================================================================
; Function: sub_FFF112F0
; Address:  0xFFF112F0 - 0xFFF112FF (size=15 bytes, chunks=1)
; ============================================================================

sub_FFF112F0:
  ; XREF IN: 0xFFF7E484(Data_Offset), 0xFFF7E494(Data_Offset), 0xFFF7E4A4(Data_Offset)
  FFF112F0  FB4214040000      mov.l   #byte_414, r4  ; XREF OUT: 0x00000414:byte_414
  FFF112F6  FB520FB50000      mov.l   #byte_B50F, r5  ; XREF OUT: 0x0000B50F:byte_B50F
  FFF112FC  C045              mov.b   [r4], [r5]
  FFF112FE  02                rts
