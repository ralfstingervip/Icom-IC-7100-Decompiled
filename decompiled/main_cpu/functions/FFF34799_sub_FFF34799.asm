; ============================================================================
; Function: sub_FFF34799
; Address:  0xFFF34799 - 0xFFF347B3 (size=26 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4D0A0 (sub_FFF4D0A0) [Code_Near_Call]
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Jump]
; ============================================================================

sub_FFF34799:
  ; XREF IN: 0xFFF7FD14(Data_Offset)
  FFF34799  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF3479F  5C41              movu.w  [r4], r1
  FFF347A1  FB42FBAA0000      mov.l   #byte_AAFB, r4  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF347A7  4841              add     [r4], r1
  FFF347A9  5B11              movu.b  r1, r1
  FFF347AB  05F58801          bsr.a   sub_FFF4D0A0  ; XREF OUT: 0xFFF4D0A0:sub_FFF4D0A0
  FFF347AF  04277B00          bra.a   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
