; ============================================================================
; Function: sub_FFF459DE
; Address:  0xFFF459DE - 0xFFF45A15 (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF45926 (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF459DE:
  ; XREF IN: 0xFFF45926(Code_Near_Call)
  FFF459DE  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF459E4  6601              mov.l   #0, r1
  FFF459E6  F456              btst    #6, [r5].b
  FFF459E8  202C              beq.b   loc_FFF45A14  ; XREF OUT: 0xFFF45A14:loc_FFF45A14
  FFF459EA  F05E              bclr    #6, [r5].b
  FFF459EC  FB222DDC0000      mov.l   #byte_DC2D, r2  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF459F2  F8290104          mov.w   #401h, [r2]
  FFF459F6  FB3265DC0000      mov.l   #byte_DC65, r3  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF459FC  D43201            mov.w   [r3], 2[r2]
  FFF459FF  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45A05  B84D              movu.w  2[r4], r5
  FFF45A07  3C24FF            mov.b   #-1, 4[r2]
  FFF45A0A  6255              add     #5, r5
  FFF45A0C  F03A              bclr    #2, [r3].b
  FFF45A0E  904D              mov.w   r5, 2[r4]
  FFF45A10  F039              bclr    #1, [r3].b
  FFF45A12  6611              mov.l   #1, r1
loc_FFF45A14:
  ; XREF IN: 0xFFF459E8(Code_Near_Jump)
  FFF45A14  02                rts
