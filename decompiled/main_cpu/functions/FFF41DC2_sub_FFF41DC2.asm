; ============================================================================
; Function: sub_FFF41DC2
; Address:  0xFFF41DC2 - 0xFFF41DD5 (size=19 bytes, chunks=1)
; ============================================================================

sub_FFF41DC2:
  ; XREF IN: 0xFFF875F0(Data_Offset)
  FFF41DC2  FB32FCD90000      mov.l   #byte_D9FC, r3  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF41DC8  5835              movu.b  [r3], r5
  FFF41DCA  EF14              mov.l   r1, r4
  FFF41DCC  6175              cmp     #7, r5
  FFF41DCE  2904              blt.b   loc_FFF41DD2  ; XREF OUT: 0xFFF41DD2:loc_FFF41DD2
  FFF41DD0  6604              mov.l   #0, r4
loc_FFF41DD2:
  ; XREF IN: 0xFFF41DCE(Code_Near_Jump)
  FFF41DD2  5B41              movu.b  r4, r1
  FFF41DD4  02                rts
