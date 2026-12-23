; ============================================================================
; Function: sub_FFF37B72
; Address:  0xFFF37B72 - 0xFFF37B83 (size=17 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3A970 (sub_FFF3A970) [Code_Near_Call]
;   -> 0xFFF36FBC (sub_FFF36FBC) [Code_Near_Jump]
; ============================================================================

sub_FFF37B72:
  ; XREF IN: 0xFFF800D8(Data_Offset), 0xFFF80108(Data_Offset)
  FFF37B72  05FE2D00          bsr.a   sub_FFF3A970  ; XREF OUT: 0xFFF3A970:sub_FFF3A970
  FFF37B76  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37B7C  EF12              mov.l   r1, r2
  FFF37B7E  5851              movu.b  [r5], r1
  FFF37B80  383CF4            bra.w   sub_FFF36FBC  ; XREF OUT: 0xFFF36FBC:sub_FFF36FBC
