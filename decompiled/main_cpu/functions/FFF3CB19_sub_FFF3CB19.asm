; ============================================================================
; Function: sub_FFF3CB19
; Address:  0xFFF3CB19 - 0xFFF3CB41 (size=40 bytes, chunks=1)
; ============================================================================

sub_FFF3CB19:
  ; XREF IN: 0xFFF82030(Data_Offset)
  FFF3CB19  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3CB1F  B64D              movu.b  19h[r4], r5
  FFF3CB21  6105              cmp     #0, r5
  FFF3CB23  2010              beq.b   loc_FFF3CB33  ; XREF OUT: 0xFFF3CB33:loc_FFF3CB33
  FFF3CB25  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3CB2B  F454              btst    #4, [r5].b
  FFF3CB2D  FCEC52            bmgeu   #3, [r5].b
  FFF3CB30  F05C              bclr    #4, [r5].b
  FFF3CB32  02                rts
loc_FFF3CB33:
  ; XREF IN: 0xFFF3CB23(Code_Near_Jump)
  FFF3CB33  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3CB39  F453              btst    #3, [r5].b
  FFF3CB3B  FCF052            bmgeu   #4, [r5].b
  FFF3CB3E  F05B              bclr    #3, [r5].b
  FFF3CB40  02                rts
