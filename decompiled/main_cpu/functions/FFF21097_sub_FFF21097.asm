; ============================================================================
; Function: sub_FFF21097
; Address:  0xFFF21097 - 0xFFF210C1 (size=42 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF3DA5F (sub_FFF3DA5F) [Code_Near_Call]
;   -> 0xFFF36DF5 (sub_FFF36DF5) [Code_Near_Call]
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF3D9DE (sub_FFF3D9DE) [Code_Near_Call]
;   -> 0xFFF210FB (sub_FFF210FB) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3D9C6 (sub_FFF3D9C6) [Code_Near_Call]
; ============================================================================

sub_FFF21097:
  ; XREF IN: 0xFFF21078(Data_Offset), 0xFFF21182(Data_Offset), 0xFFF21243(Data_Offset)
  FFF21097  05C8C901          bsr.a   sub_FFF3DA5F  ; XREF OUT: 0xFFF3DA5F:sub_FFF3DA5F
  FFF2109B  6101              cmp     #0, r1
  FFF2109D  2119              bne.b   loc_FFF210B6  ; XREF OUT: 0xFFF210B6:loc_FFF210B6
  FFF2109F  05565D01          bsr.a   sub_FFF36DF5  ; XREF OUT: 0xFFF36DF5:sub_FFF36DF5
  FFF210A3  6101              cmp     #0, r1
  FFF210A5  15                beq.s   loc_FFF210AA  ; XREF OUT: 0xFFF210AA:loc_FFF210AA
  FFF210A6  056A5C01          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
loc_FFF210AA:
  ; XREF IN: 0xFFF210A5(Code_Near_Jump)
  FFF210AA  0534C901          bsr.a   sub_FFF3D9DE  ; XREF OUT: 0xFFF3D9DE:sub_FFF3D9DE
  FFF210AE  6612              mov.l   #1, r2
  FFF210B0  EF21              mov.l   r2, r1
  FFF210B2  394900            bsr.w   sub_FFF210FB  ; XREF OUT: 0xFFF210FB:sub_FFF210FB
  FFF210B5  09                bra.s   loc_FFF210BE  ; XREF OUT: 0xFFF210BE:loc_FFF210BE
loc_FFF210B6:
  ; XREF IN: 0xFFF2109D(Code_Near_Jump)
  FFF210B6  057ED801          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF210BA  050CC901          bsr.a   sub_FFF3D9C6  ; XREF OUT: 0xFFF3D9C6:sub_FFF3D9C6
loc_FFF210BE:
  ; XREF IN: 0xFFF210B5(Code_Near_Jump)
  FFF210BE  6601              mov.l   #0, r1
  FFF210C0  02                rts
