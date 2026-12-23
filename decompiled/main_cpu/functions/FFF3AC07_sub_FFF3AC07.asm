; ============================================================================
; Function: sub_FFF3AC07
; Address:  0xFFF3AC07 - 0xFFF3AC26 (size=31 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3EEC4 (sub_FFF3EEC4) [Code_Near_Call]
; ============================================================================

sub_FFF3AC07:
  ; XREF IN: 0xFFF3ABE8(Data_Offset)
  FFF3AC07  052D3D00          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3AC0B  05073E00          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3AC0F  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AC15  A8CD              mov.l   0Ch[r4], r5
  FFF3AC17  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3AC1D  E345              mov.l   r5, [r4]
  FFF3AC1F  05A54200          bsr.a   sub_FFF3EEC4  ; XREF OUT: 0xFFF3EEC4:sub_FFF3EEC4
  FFF3AC23  6631              mov.l   #3, r1
  FFF3AC25  02                rts
