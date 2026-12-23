; ============================================================================
; Function: sub_FFF41DAC
; Address:  0xFFF41DAC - 0xFFF41DBF (size=19 bytes, chunks=1)
; ============================================================================

sub_FFF41DAC:
  ; XREF IN: 0xFFF875E8(Data_Offset)
  FFF41DAC  FB32FCD90000      mov.l   #byte_D9FC, r3  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF41DB2  5835              movu.b  [r3], r5
  FFF41DB4  EF14              mov.l   r1, r4
  FFF41DB6  61A5              cmp     #0Ah, r5
  FFF41DB8  2904              blt.b   loc_FFF41DBC  ; XREF OUT: 0xFFF41DBC:loc_FFF41DBC
  FFF41DBA  6674              mov.l   #7, r4
loc_FFF41DBC:
  ; XREF IN: 0xFFF41DB8(Code_Near_Jump)
  FFF41DBC  5B41              movu.b  r4, r1
  FFF41DBE  02                rts
