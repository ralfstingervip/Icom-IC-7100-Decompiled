; ============================================================================
; Function: sub_FFF0A4CF
; Address:  0xFFF0A4CF - 0xFFF0A529 (size=90 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4E3C5 (sub_FFF4E3C5) [Code_Near_Call]
; ============================================================================

sub_FFF0A4CF:
  ; XREF IN: 0xFFF7DD24(Data_Offset)
  FFF0A4CF  FB22C3890000      mov.l   #byte_89C3, r2  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A4D5  B0AD              movu.b  3[r2], r5
  FFF0A4D7  6621              mov.l   #2, r1
  FFF0A4D9  6105              cmp     #0, r5
  FFF0A4DB  214D              bne.b   loc_FFF0A528  ; XREF OUT: 0xFFF0A528:loc_FFF0A528
  FFF0A4DD  B125              movu.b  4[r2], r5
  FFF0A4DF  6115              cmp     #1, r5
  FFF0A4E1  2A47              bgt.b   loc_FFF0A528  ; XREF OUT: 0xFFF0A528:loc_FFF0A528
  FFF0A4E3  FB32DFE90000      mov.l   #byte_E9DF, r3  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0A4E9  5834              movu.b  [r3], r4
  FFF0A4EB  6104              cmp     #0, r4
  FFF0A4ED  203B              beq.b   loc_FFF0A528  ; XREF OUT: 0xFFF0A528:loc_FFF0A528
  FFF0A4EF  FB323C8A0000      mov.l   #byte_8A3C, r3  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF0A4F5  7C05              btst    #0, r5
  FFF0A4F7  FCF432            bmgeu   #5, [r3].b
  FFF0A4FA  05CB3E04          bsr.a   sub_FFF4E3C5  ; XREF OUT: 0xFFF4E3C5:sub_FFF4E3C5
  FFF0A4FE  FB5217D60000      mov.l   #byte_D617, r5  ; XREF OUT: 0x0000D617:byte_D617
  FFF0A504  C351              mov.b   r1, [r5]
  FFF0A506  FB523E8A0000      mov.l   #byte_8A3E, r5  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF0A50C  FB423C8A0000      mov.l   #byte_8A3C, r4  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF0A512  F05D              bclr    #5, [r5].b
  FFF0A514  F445              btst    #5, [r4].b
  FFF0A516  2010              beq.b   loc_FFF0A526  ; XREF OUT: 0xFFF0A526:loc_FFF0A526
  FFF0A518  FB22C3890000      mov.l   #byte_89C3, r2  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A51E  FB42438A0000      mov.l   #byte_8A43, r4  ; XREF OUT: 0x00008A43:byte_8A43
  FFF0A524  C024              mov.b   [r2], [r4]
loc_FFF0A526:
  ; XREF IN: 0xFFF0A516(Code_Near_Jump)
  FFF0A526  6601              mov.l   #0, r1
loc_FFF0A528:
  ; XREF IN: 0xFFF0A4DB(Code_Near_Jump), 0xFFF0A4E1(Code_Near_Jump), 0xFFF0A4ED(Code_Near_Jump)
  FFF0A528  02                rts
