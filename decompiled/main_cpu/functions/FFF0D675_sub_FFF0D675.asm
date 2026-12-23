; ============================================================================
; Function: sub_FFF0D675
; Address:  0xFFF0D675 - 0xFFF0D6AF (size=58 bytes, chunks=1)
; ============================================================================

sub_FFF0D675:
  ; XREF IN: 0xFFF0D661(Data_Offset)
  FFF0D675  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0D67B  F55213            btst    #2, 13h[r5].b
  FFF0D67E  FCDB42            scgeu.l r4
  FFF0D681  212B              bne.b   loc_FFF0D6AC  ; XREF OUT: 0xFFF0D6AC:loc_FFF0D6AC
  FFF0D683  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0D689  5834              movu.b  [r3], r4
  FFF0D68B  6114              cmp     #1, r4
  FFF0D68D  211F              bne.b   loc_FFF0D6AC  ; XREF OUT: 0xFFF0D6AC:loc_FFF0D6AC
  FFF0D68F  F55211            btst    #2, 11h[r5].b
  FFF0D692  FCDB42            scgeu.l r4
  FFF0D695  2017              beq.b   loc_FFF0D6AC  ; XREF OUT: 0xFFF0D6AC:loc_FFF0D6AC
  FFF0D697  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF0D69D  F15311            bset    #3, 11h[r5].b
  FFF0D6A0  3C4800            mov.b   #0, 8[r4]
  FFF0D6A3  F15413            bset    #4, 13h[r5].b
  FFF0D6A6  F15213            bset    #2, 13h[r5].b
  FFF0D6A9  3C3DEE            mov.b   #-12h, 0Dh[r3]
loc_FFF0D6AC:
  ; XREF IN: 0xFFF0D681(Code_Near_Jump), 0xFFF0D68D(Code_Near_Jump), 0xFFF0D695(Code_Near_Jump)
  FFF0D6AC  6601              mov.l   #0, r1
  FFF0D6AE  02                rts
