; ============================================================================
; Function: sub_FFF210C1
; Address:  0xFFF210C1 - 0xFFF210FB (size=58 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF3DA5F (sub_FFF3DA5F) [Code_Near_Call]
;   -> 0xFFF36DF5 (sub_FFF36DF5) [Code_Near_Call]
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF3D9DE (sub_FFF3D9DE) [Code_Near_Call]
;   -> 0xFFF210FB (sub_FFF210FB) [Code_Near_Call]
;   -> 0xFFF3DA51 (sub_FFF3DA51) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3D9C6 (sub_FFF3D9C6) [Code_Near_Call]
; ============================================================================

sub_FFF210C1:
  ; XREF IN: 0xFFF21080(Data_Offset), 0xFFF2118A(Data_Offset), 0xFFF2124B(Data_Offset)
  FFF210C1  7EA6              push.l  r6
  FFF210C3  059CC901          bsr.a   sub_FFF3DA5F  ; XREF OUT: 0xFFF3DA5F:sub_FFF3DA5F
  FFF210C7  6606              mov.l   #0, r6
  FFF210C9  6101              cmp     #0, r1
  FFF210CB  2123              bne.b   loc_FFF210EE  ; XREF OUT: 0xFFF210EE:loc_FFF210EE
  FFF210CD  05285D01          bsr.a   sub_FFF36DF5  ; XREF OUT: 0xFFF36DF5:sub_FFF36DF5
  FFF210D1  6101              cmp     #0, r1
  FFF210D3  15                beq.s   loc_FFF210D8  ; XREF OUT: 0xFFF210D8:loc_FFF210D8
  FFF210D4  053C5C01          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
loc_FFF210D8:
  ; XREF IN: 0xFFF210D3(Code_Near_Jump)
  FFF210D8  0506C901          bsr.a   sub_FFF3D9DE  ; XREF OUT: 0xFFF3D9DE:sub_FFF3D9DE
  FFF210DC  6612              mov.l   #1, r2
  FFF210DE  EF21              mov.l   r2, r1
  FFF210E0  391B00            bsr.w   sub_FFF210FB  ; XREF OUT: 0xFFF210FB:sub_FFF210FB
  FFF210E3  056EC901          bsr.a   sub_FFF3DA51  ; XREF OUT: 0xFFF3DA51:sub_FFF3DA51
  FFF210E7  6101              cmp     #0, r1
  FFF210E9  210D              bne.b   loc_FFF210F6  ; XREF OUT: 0xFFF210F6:loc_FFF210F6
  FFF210EB  6626              mov.l   #2, r6
  FFF210ED  09                bra.s   loc_FFF210F6  ; XREF OUT: 0xFFF210F6:loc_FFF210F6
loc_FFF210EE:
  ; XREF IN: 0xFFF210CB(Code_Near_Jump)
  FFF210EE  0546D801          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF210F2  05D4C801          bsr.a   sub_FFF3D9C6  ; XREF OUT: 0xFFF3D9C6:sub_FFF3D9C6
loc_FFF210F6:
  ; XREF IN: 0xFFF210E9(Code_Near_Jump), 0xFFF210ED(Code_Near_Jump)
  FFF210F6  EF61              mov.l   r6, r1
  FFF210F8  3F6601            rtsd    #4, r6-r6
