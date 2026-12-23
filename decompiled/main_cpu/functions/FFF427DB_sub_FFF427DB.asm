; ============================================================================
; Function: sub_FFF427DB
; Address:  0xFFF427DB - 0xFFF427FE (size=35 bytes, chunks=1)
; ============================================================================

sub_FFF427DB:
  ; XREF IN: 0xFFF87608(Data_Offset)
  FFF427DB  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF427E1  EF14              mov.l   r1, r4
  FFF427E3  F450              btst    #0, [r5].b
  FFF427E5  2016              beq.b   loc_FFF427FB  ; XREF OUT: 0xFFF427FB:loc_FFF427FB
  FFF427E7  FB427ADA0000      mov.l   #byte_DA7A, r4  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF427ED  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF427F3  F84500            mov.w   #0, [r4]
  FFF427F6  6654              mov.l   #5, r4
  FFF427F8  3C5600            mov.b   #0, 6[r5]
loc_FFF427FB:
  ; XREF IN: 0xFFF427E5(Code_Near_Jump)
  FFF427FB  5B41              movu.b  r4, r1
  FFF427FD  02                rts
