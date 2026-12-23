; ============================================================================
; Function: sub_FFF347FE
; Address:  0xFFF347FE - 0xFFF34812 (size=20 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF53EAF (sub_FFF53EAF) [Code_Near_Call]
;   -> 0xFFF53AA8 (sub_FFF53AA8) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF347FE:
  ; XREF IN: 0xFFF7FD38(Data_Offset)
  FFF347FE  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF34804  5851              movu.b  [r5], r1
  FFF34806  05A9F601          bsr.a   sub_FFF53EAF  ; XREF OUT: 0xFFF53EAF:sub_FFF53EAF
  FFF3480A  059EF201          bsr.a   sub_FFF53AA8  ; XREF OUT: 0xFFF53AA8:sub_FFF53AA8
  FFF3480E  04617700          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
