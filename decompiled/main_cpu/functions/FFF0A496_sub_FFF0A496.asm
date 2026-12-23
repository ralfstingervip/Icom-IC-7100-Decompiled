; ============================================================================
; Function: sub_FFF0A496
; Address:  0xFFF0A496 - 0xFFF0A4CF (size=57 bytes, chunks=1)
; ============================================================================

sub_FFF0A496:
  ; XREF IN: 0xFFF7DD14(Data_Offset)
  FFF0A496  FB32C3890000      mov.l   #byte_89C3, r3  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A49C  B0BD              movu.b  3[r3], r5
  FFF0A49E  6621              mov.l   #2, r1
  FFF0A4A0  6105              cmp     #0, r5
  FFF0A4A2  212C              bne.b   loc_FFF0A4CE  ; XREF OUT: 0xFFF0A4CE:loc_FFF0A4CE
  FFF0A4A4  B135              movu.b  4[r3], r5
  FFF0A4A6  6115              cmp     #1, r5
  FFF0A4A8  2A26              bgt.b   loc_FFF0A4CE  ; XREF OUT: 0xFFF0A4CE:loc_FFF0A4CE
  FFF0A4AA  FB22DFE90000      mov.l   #byte_E9DF, r2  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0A4B0  5824              movu.b  [r2], r4
  FFF0A4B2  6104              cmp     #0, r4
  FFF0A4B4  201A              beq.b   loc_FFF0A4CE  ; XREF OUT: 0xFFF0A4CE:loc_FFF0A4CE
  FFF0A4B6  FB423C8A0000      mov.l   #byte_8A3C, r4  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF0A4BC  7C05              btst    #0, r5
  FFF0A4BE  FCF842            bmgeu   #6, [r4].b
  FFF0A4C1  F446              btst    #6, [r4].b
  FFF0A4C3  11                beq.s   loc_FFF0A4CC  ; XREF OUT: 0xFFF0A4CC:loc_FFF0A4CC
  FFF0A4C4  FB42438A0000      mov.l   #byte_8A43, r4  ; XREF OUT: 0x00008A43:byte_8A43
  FFF0A4CA  C034              mov.b   [r3], [r4]
loc_FFF0A4CC:
  ; XREF IN: 0xFFF0A4C3(Code_Near_Jump)
  FFF0A4CC  6601              mov.l   #0, r1
loc_FFF0A4CE:
  ; XREF IN: 0xFFF0A4A2(Code_Near_Jump), 0xFFF0A4A8(Code_Near_Jump), 0xFFF0A4B4(Code_Near_Jump)
  FFF0A4CE  02                rts
