; ============================================================================
; Function: sub_FFF083D1
; Address:  0xFFF083D1 - 0xFFF08408 (size=55 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF3DBA9 (sub_FFF3DBA9) [Code_Near_Call]
;   -> 0xFFF3DA51 (sub_FFF3DA51) [Code_Near_Call]
;   -> 0xFFF3DBF2 (sub_FFF3DBF2) [Code_Near_Call]
;   -> 0xFFF3DA3B (sub_FFF3DA3B) [Code_Near_Call]
;   -> 0xFFF3DA0B (sub_FFF3DA0B) [Code_Near_Call]
;   -> 0xFFF3D0F0 (sub_FFF3D0F0) [Code_Near_Call]
; ============================================================================

sub_FFF083D1:
  ; XREF IN: 0xFFF7D7A4(Data_Offset)
  FFF083D1  7EA6              push.l  r6
  FFF083D3  6601              mov.l   #0, r1
  FFF083D5  05D45703          bsr.a   sub_FFF3DBA9  ; XREF OUT: 0xFFF3DBA9:sub_FFF3DBA9
  FFF083D9  05785603          bsr.a   sub_FFF3DA51  ; XREF OUT: 0xFFF3DA51:sub_FFF3DA51
  FFF083DD  6626              mov.l   #2, r6
  FFF083DF  6101              cmp     #0, r1
  FFF083E1  12                beq.s   loc_FFF083EB  ; XREF OUT: 0xFFF083EB:loc_FFF083EB
  FFF083E2  05105803          bsr.a   sub_FFF3DBF2  ; XREF OUT: 0xFFF3DBF2:sub_FFF3DBF2
  FFF083E6  6101              cmp     #0, r1
  FFF083E8  1A                bne.s   loc_FFF083F2  ; XREF OUT: 0xFFF083F2:loc_FFF083F2
  FFF083E9  2E0D              bra.b   loc_FFF083F6  ; XREF OUT: 0xFFF083F6:loc_FFF083F6
loc_FFF083EB:
  ; XREF IN: 0xFFF083E1(Code_Near_Jump)
  FFF083EB  05505603          bsr.a   sub_FFF3DA3B  ; XREF OUT: 0xFFF3DA3B:sub_FFF3DA3B
  FFF083EF  6101              cmp     #0, r1
  FFF083F1  1D                bne.s   loc_FFF083F6  ; XREF OUT: 0xFFF083F6:loc_FFF083F6
loc_FFF083F2:
  ; XREF IN: 0xFFF083E8(Code_Near_Jump)
  FFF083F2  05195603          bsr.a   sub_FFF3DA0B  ; XREF OUT: 0xFFF3DA0B:sub_FFF3DA0B
loc_FFF083F6:
  ; XREF IN: 0xFFF083E9(Code_Near_Jump), 0xFFF083F1(Code_Near_Jump)
  FFF083F6  05FA4C03          bsr.a   sub_FFF3D0F0  ; XREF OUT: 0xFFF3D0F0:sub_FFF3D0F0
  FFF083FA  05415603          bsr.a   sub_FFF3DA3B  ; XREF OUT: 0xFFF3DA3B:sub_FFF3DA3B
  FFF083FE  6101              cmp     #0, r1
  FFF08400  13                beq.s   loc_FFF08403  ; XREF OUT: 0xFFF08403:loc_FFF08403
  FFF08401  6606              mov.l   #0, r6
loc_FFF08403:
  ; XREF IN: 0xFFF08400(Code_Near_Jump)
  FFF08403  EF61              mov.l   r6, r1
  FFF08405  3F6601            rtsd    #4, r6-r6
