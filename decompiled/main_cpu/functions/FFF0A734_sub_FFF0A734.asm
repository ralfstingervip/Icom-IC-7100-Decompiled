; ============================================================================
; Function: sub_FFF0A734
; Address:  0xFFF0A734 - 0xFFF0A775 (size=65 bytes, chunks=1)
; ============================================================================

sub_FFF0A734:
  ; XREF IN: 0xFFF7D7FC(Data_Offset)
  FFF0A734  6601              mov.l   #0, r1
  FFF0A736  0B                bra.s   loc_FFF0A739  ; XREF OUT: 0xFFF0A739:loc_FFF0A739
loc_FFF0A737:
  ; XREF IN: 0xFFF7D80C(Data_Offset)
  FFF0A737  6611              mov.l   #1, r1
loc_FFF0A739:
  ; XREF IN: 0xFFF0A736(Code_Near_Jump)
  FFF0A739  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0A73F  6611              mov.l   #1, r1
  FFF0A741  F55707            btst    #7, 7[r5].b
  FFF0A744  2130              bne.b   loc_FFF0A774  ; XREF OUT: 0xFFF0A774:loc_FFF0A774
  FFF0A746  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0A74C  F447              btst    #7, [r4].b
  FFF0A74E  FCDB32            scgeu.l r3
  FFF0A751  7E03              not     r3
  FFF0A753  F446              btst    #6, [r4].b
  FFF0A755  FCDB52            scgeu.l r5
  FFF0A758  FC3353            tst     r5, r3
  FFF0A75B  2119              bne.b   loc_FFF0A774  ; XREF OUT: 0xFFF0A774:loc_FFF0A774
  FFF0A75D  FB4262340000      mov.l   #byte_3462, r4  ; XREF OUT: 0x00003462:byte_3462
  FFF0A763  5845              movu.b  [r4], r5
  FFF0A765  6115              cmp     #1, r5
  FFF0A767  210D              bne.b   loc_FFF0A774  ; XREF OUT: 0xFFF0A774:loc_FFF0A774
  FFF0A769  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF0A76F  F456              btst    #6, [r5].b
  FFF0A771  1B                bne.s   loc_FFF0A774  ; XREF OUT: 0xFFF0A774:loc_FFF0A774
  FFF0A772  6601              mov.l   #0, r1
loc_FFF0A774:
  ; XREF IN: 0xFFF0A744(Code_Near_Jump), 0xFFF0A75B(Code_Near_Jump), 0xFFF0A767(Code_Near_Jump), 0xFFF0A771(Code_Near_Jump)
  FFF0A774  02                rts
