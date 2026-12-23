; ============================================================================
; Function: sub_FFF427A6
; Address:  0xFFF427A6 - 0xFFF427CB (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4279E (sub_FFF4278F) [Code_Near_Call]
; ============================================================================

sub_FFF427A6:
  ; XREF IN: 0xFFF4279E(Code_Near_Call), 0xFFF87600(Data_Offset)
  FFF427A6  6040              sub     #4, sp
  FFF427A8  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF427AE  EF14              mov.l   r1, r4
  FFF427B0  F450              btst    #0, [r5].b
  FFF427B2  2115              bne.b   loc_FFF427C7  ; XREF OUT: 0xFFF427C7:loc_FFF427C7
  FFF427B4  F456              btst    #6, [r5].b
  FFF427B6  210F              bne.b   loc_FFF427C5  ; XREF OUT: 0xFFF427C5:loc_FFF427C5
  FFF427B8  F80500            mov.w   #0, 4+var_4[sp]
  FFF427BB  F000              bset    #0, [sp].b
  FFF427BD  FB527ADA0000      mov.l   #byte_DA7A, r5  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF427C3  D005              mov.w   4+var_4[sp], [r5]
loc_FFF427C5:
  ; XREF IN: 0xFFF427B6(Code_Near_Jump)
  FFF427C5  6634              mov.l   #3, r4
loc_FFF427C7:
  ; XREF IN: 0xFFF427B2(Code_Near_Jump)
  FFF427C7  5B41              movu.b  r4, r1
  FFF427C9  6701              rtsd    #1
