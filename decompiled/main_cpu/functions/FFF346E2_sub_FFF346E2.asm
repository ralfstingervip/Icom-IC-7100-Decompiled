; ============================================================================
; Function: sub_FFF346E2
; Address:  0xFFF346E2 - 0xFFF34706 (size=36 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4E555 (sub_FFF4E555) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF346E2:
  ; XREF IN: 0xFFF7FCF0(Data_Offset)
  FFF346E2  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF346E8  5855              movu.b  [r5], r5
  FFF346EA  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF346F0  63C5              mul     #0Ch, r5
  FFF346F2  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF346F8  4B52              add     r5, r2
  FFF346FA  5C45              movu.w  [r4], r5
  FFF346FC  5B51              movu.b  r5, r1
  FFF346FE  05579E01          bsr.a   sub_FFF4E555  ; XREF OUT: 0xFFF4E555:sub_FFF4E555
  FFF34702  046D7800          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
