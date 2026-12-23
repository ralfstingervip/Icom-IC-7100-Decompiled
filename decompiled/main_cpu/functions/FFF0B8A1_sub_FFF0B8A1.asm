; ============================================================================
; Function: sub_FFF0B8A1
; Address:  0xFFF0B8A1 - 0xFFF0B8D1 (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0B833 (sub_FFF0B833) [Code_Near_Call]
; ============================================================================

sub_FFF0B8A1:
  ; XREF IN: 0xFFF7DD08(Data_Offset)
  FFF0B8A1  FB32C3890000      mov.l   #byte_89C3, r3  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B8A7  B0BD              movu.b  3[r3], r5
  FFF0B8A9  EF14              mov.l   r1, r4
  FFF0B8AB  FD2045            mov.b   r5, [r4+]
  FFF0B8AE  B0BD              movu.b  3[r3], r5
  FFF0B8B0  6105              cmp     #0, r5
  FFF0B8B2  2112              bne.b   loc_FFF0B8C4  ; XREF OUT: 0xFFF0B8C4:loc_FFF0B8C4
  FFF0B8B4  FB523C8A0000      mov.l   #byte_8A3C, r5  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF0B8BA  F457              btst    #7, [r5].b
  FFF0B8BC  FCDB52            scgeu.l r5
  FFF0B8BF  FD2045            mov.b   r5, [r4+]
  FFF0B8C2  2E0C              bra.b   loc_FFF0B8CE  ; XREF OUT: 0xFFF0B8CE:loc_FFF0B8CE
loc_FFF0B8C4:
  ; XREF IN: 0xFFF0B8B2(Code_Near_Jump)
  FFF0B8C4  6125              cmp     #2, r5
  FFF0B8C6  18                bne.s   loc_FFF0B8CE  ; XREF OUT: 0xFFF0B8CE:loc_FFF0B8CE
  FFF0B8C7  EF41              mov.l   r4, r1
  FFF0B8C9  396AFF            bsr.w   sub_FFF0B833  ; XREF OUT: 0xFFF0B833:sub_FFF0B833
  FFF0B8CC  EF14              mov.l   r1, r4
loc_FFF0B8CE:
  ; XREF IN: 0xFFF0B8C2(Code_Near_Jump), 0xFFF0B8C6(Code_Near_Jump)
  FFF0B8CE  EF41              mov.l   r4, r1
  FFF0B8D0  02                rts
