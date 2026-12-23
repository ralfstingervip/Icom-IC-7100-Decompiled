; ============================================================================
; Function: sub_FFF41D96
; Address:  0xFFF41D96 - 0xFFF41DA9 (size=19 bytes, chunks=1)
; ============================================================================

sub_FFF41D96:
  ; XREF IN: 0xFFF875E0(Data_Offset)
  FFF41D96  FB32FCD90000      mov.l   #byte_D9FC, r3  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF41D9C  5835              movu.b  [r3], r5
  FFF41D9E  EF14              mov.l   r1, r4
  FFF41DA0  6145              cmp     #4, r5
  FFF41DA2  2904              blt.b   loc_FFF41DA6  ; XREF OUT: 0xFFF41DA6:loc_FFF41DA6
  FFF41DA4  6674              mov.l   #7, r4
loc_FFF41DA6:
  ; XREF IN: 0xFFF41DA2(Code_Near_Jump)
  FFF41DA6  5B41              movu.b  r4, r1
  FFF41DA8  02                rts
