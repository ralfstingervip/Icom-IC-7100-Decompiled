; ============================================================================
; Function: sub_FFF427FE
; Address:  0xFFF427FE - 0xFFF4281B (size=29 bytes, chunks=1)
; ============================================================================

sub_FFF427FE:
  ; XREF IN: 0xFFF8760C(Data_Offset)
  FFF427FE  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF42804  B1C5              movu.b  6[r4], r5
  FFF42806  61D5              cmp     #0Dh, r5
  FFF42808  2910              blt.b   loc_FFF42818  ; XREF OUT: 0xFFF42818:loc_FFF42818
  FFF4280A  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF42810  6661              mov.l   #6, r1
  FFF42812  F450              btst    #0, [r5].b
  FFF42814  14                beq.s   loc_FFF42818  ; XREF OUT: 0xFFF42818:loc_FFF42818
  FFF42815  7541F0            mov.l   #-10h, r1
loc_FFF42818:
  ; XREF IN: 0xFFF42808(Code_Near_Jump), 0xFFF42814(Code_Near_Jump)
  FFF42818  5B11              movu.b  r1, r1
  FFF4281A  02                rts
