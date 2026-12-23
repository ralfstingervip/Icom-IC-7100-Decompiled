; ============================================================================
; Function: sub_FFF0A45D
; Address:  0xFFF0A45D - 0xFFF0A496 (size=57 bytes, chunks=1)
; ============================================================================

sub_FFF0A45D:
  ; XREF IN: 0xFFF7DD04(Data_Offset)
  FFF0A45D  FB32C3890000      mov.l   #byte_89C3, r3  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A463  B0BD              movu.b  3[r3], r5
  FFF0A465  6621              mov.l   #2, r1
  FFF0A467  6105              cmp     #0, r5
  FFF0A469  212C              bne.b   loc_FFF0A495  ; XREF OUT: 0xFFF0A495:loc_FFF0A495
  FFF0A46B  B135              movu.b  4[r3], r5
  FFF0A46D  6115              cmp     #1, r5
  FFF0A46F  2A26              bgt.b   loc_FFF0A495  ; XREF OUT: 0xFFF0A495:loc_FFF0A495
  FFF0A471  FB22DFE90000      mov.l   #byte_E9DF, r2  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0A477  5824              movu.b  [r2], r4
  FFF0A479  6104              cmp     #0, r4
  FFF0A47B  201A              beq.b   loc_FFF0A495  ; XREF OUT: 0xFFF0A495:loc_FFF0A495
  FFF0A47D  FB423C8A0000      mov.l   #byte_8A3C, r4  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF0A483  7C05              btst    #0, r5
  FFF0A485  FCFC42            bmgeu   #7, [r4].b
  FFF0A488  F447              btst    #7, [r4].b
  FFF0A48A  11                beq.s   loc_FFF0A493  ; XREF OUT: 0xFFF0A493:loc_FFF0A493
  FFF0A48B  FB42438A0000      mov.l   #byte_8A43, r4  ; XREF OUT: 0x00008A43:byte_8A43
  FFF0A491  C034              mov.b   [r3], [r4]
loc_FFF0A493:
  ; XREF IN: 0xFFF0A48A(Code_Near_Jump)
  FFF0A493  6601              mov.l   #0, r1
loc_FFF0A495:
  ; XREF IN: 0xFFF0A469(Code_Near_Jump), 0xFFF0A46F(Code_Near_Jump), 0xFFF0A47B(Code_Near_Jump)
  FFF0A495  02                rts
