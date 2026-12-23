; ============================================================================
; Function: sub_FFF41CF9
; Address:  0xFFF41CF9 - 0xFFF41D0C (size=19 bytes, chunks=1)
; ============================================================================

sub_FFF41CF9:
  ; XREF IN: 0xFFF875C4(Data_Offset)
  FFF41CF9  FB32FCD90000      mov.l   #byte_D9FC, r3  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF41CFF  5835              movu.b  [r3], r5
  FFF41D01  EF14              mov.l   r1, r4
  FFF41D03  6175              cmp     #7, r5
  FFF41D05  2904              blt.b   loc_FFF41D09  ; XREF OUT: 0xFFF41D09:loc_FFF41D09
  FFF41D07  6624              mov.l   #2, r4
loc_FFF41D09:
  ; XREF IN: 0xFFF41D05(Code_Near_Jump)
  FFF41D09  5B41              movu.b  r4, r1
  FFF41D0B  02                rts
