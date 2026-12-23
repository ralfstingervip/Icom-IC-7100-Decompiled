; ============================================================================
; Function: sub_FFF08385
; Address:  0xFFF08385 - 0xFFF083D1 (size=76 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF3DA51 (sub_FFF3DA51) [Code_Near_Call]
;   -> 0xFFF3DBF2 (sub_FFF3DBF2) [Code_Near_Call]
;   -> 0xFFF3DA3B (sub_FFF3DA3B) [Code_Near_Call]
;   -> 0xFFF3DA0B (sub_FFF3DA0B) [Code_Near_Call]
;   -> 0xFFF210FB (sub_FFF210FB) [Code_Near_Call]
;   -> 0xFFF3DBA9 (sub_FFF3DBA9) [Code_Near_Call]
;   -> 0xFFF3D0F0 (sub_FFF3D0F0) [Code_Near_Call]
; ============================================================================

sub_FFF08385:
  ; XREF IN: 0xFFF7D784(Data_Offset), 0xFFF7D794(Data_Offset)
  FFF08385  7EA6              push.l  r6
  FFF08387  05CA5603          bsr.a   sub_FFF3DA51  ; XREF OUT: 0xFFF3DA51:sub_FFF3DA51
  FFF0838B  6626              mov.l   #2, r6
  FFF0838D  6101              cmp     #0, r1
  FFF0838F  12                beq.s   loc_FFF08399  ; XREF OUT: 0xFFF08399:loc_FFF08399
  FFF08390  05625803          bsr.a   sub_FFF3DBF2  ; XREF OUT: 0xFFF3DBF2:sub_FFF3DBF2
  FFF08394  6101              cmp     #0, r1
  FFF08396  1A                bne.s   loc_FFF083A0  ; XREF OUT: 0xFFF083A0:loc_FFF083A0
  FFF08397  2E15              bra.b   loc_FFF083AC  ; XREF OUT: 0xFFF083AC:loc_FFF083AC
loc_FFF08399:
  ; XREF IN: 0xFFF0838F(Code_Near_Jump)
  FFF08399  05A25603          bsr.a   sub_FFF3DA3B  ; XREF OUT: 0xFFF3DA3B:sub_FFF3DA3B
  FFF0839D  6101              cmp     #0, r1
  FFF0839F  1D                bne.s   loc_FFF083A4  ; XREF OUT: 0xFFF083A4:loc_FFF083A4
loc_FFF083A0:
  ; XREF IN: 0xFFF08396(Code_Near_Jump)
  FFF083A0  056B5603          bsr.a   sub_FFF3DA0B  ; XREF OUT: 0xFFF3DA0B:sub_FFF3DA0B
loc_FFF083A4:
  ; XREF IN: 0xFFF0839F(Code_Near_Jump)
  FFF083A4  6602              mov.l   #0, r2
  FFF083A6  EF21              mov.l   r2, r1
  FFF083A8  05538D01          bsr.a   sub_FFF210FB  ; XREF OUT: 0xFFF210FB:sub_FFF210FB
loc_FFF083AC:
  ; XREF IN: 0xFFF08397(Code_Near_Jump)
  FFF083AC  05A55603          bsr.a   sub_FFF3DA51  ; XREF OUT: 0xFFF3DA51:sub_FFF3DA51
  FFF083B0  6101              cmp     #0, r1
  FFF083B2  201A              beq.b   loc_FFF083CC  ; XREF OUT: 0xFFF083CC:loc_FFF083CC
  FFF083B4  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF083BA  B0C5              movu.b  2[r4], r5
  FFF083BC  6105              cmp     #0, r5
  FFF083BE  210C              bne.b   loc_FFF083CA  ; XREF OUT: 0xFFF083CA:loc_FFF083CA
  FFF083C0  6601              mov.l   #0, r1
  FFF083C2  05E75703          bsr.a   sub_FFF3DBA9  ; XREF OUT: 0xFFF3DBA9:sub_FFF3DBA9
  FFF083C6  052A4D03          bsr.a   sub_FFF3D0F0  ; XREF OUT: 0xFFF3D0F0:sub_FFF3D0F0
loc_FFF083CA:
  ; XREF IN: 0xFFF083BE(Code_Near_Jump)
  FFF083CA  6606              mov.l   #0, r6
loc_FFF083CC:
  ; XREF IN: 0xFFF083B2(Code_Near_Jump)
  FFF083CC  EF61              mov.l   r6, r1
  FFF083CE  3F6601            rtsd    #4, r6-r6
