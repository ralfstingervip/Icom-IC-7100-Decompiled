; ============================================================================
; Function: sub_FFF2D3B0
; Address:  0xFFF2D3B0 - 0xFFF2D3E7 (size=55 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF2D3B0:
  ; XREF IN: 0xFFF85C88(Data_Offset)
  FFF2D3B0  FB1252B10000      mov.l   #byte_B152, r1  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D3B6  5815              movu.b  [r1], r5
  FFF2D3B8  FB42585BF8FF      mov.l   #unk_FFF85B58, r4  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D3BE  751524            mul     #24h, r5 ; '$'
  FFF2D3C1  4B54              add     r5, r4
  FFF2D3C3  F54A05            push.l  14h[r4]
  FFF2D3C6  6040              sub     #4, sp
  FFF2D3C8  B01A              movu.b  1[r1], r2
  FFF2D3CA  C1400D            mov.b   0Dh[r4], 8+var_8[sp]
  FFF2D3CD  594F04            movu.b  4[r4], r15
  FFF2D3D0  EF25              mov.l   r2, r5
  FFF2D3D2  FB3237BF0000      mov.l   #byte_BF37, r3  ; XREF OUT: 0x0000BF37:byte_BF37
  FFF2D3D8  751518            mul     #18h, r5
  FFF2D3DB  B341              movu.b  0Ch[r4], r1
  FFF2D3DD  4B53              add     r5, r3
  FFF2D3DF  EFF4              mov.l   r15, r4
  FFF2D3E1  053682FE          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF2D3E5  6702              rtsd    #2
