; ============================================================================
; Function: sub_FFF34818
; Address:  0xFFF34818 - 0xFFF3482C (size=20 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF53EAF (sub_FFF53EAF) [Code_Near_Call]
;   -> 0xFFF53AA8 (sub_FFF53AA8) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF34818:
  ; XREF IN: 0xFFF7FD44(Data_Offset)
  FFF34818  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF3481E  5851              movu.b  [r5], r1
  FFF34820  058FF601          bsr.a   sub_FFF53EAF  ; XREF OUT: 0xFFF53EAF:sub_FFF53EAF
  FFF34824  0584F201          bsr.a   sub_FFF53AA8  ; XREF OUT: 0xFFF53AA8:sub_FFF53AA8
  FFF34828  04477700          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
