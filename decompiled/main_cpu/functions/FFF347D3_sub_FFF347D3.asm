; ============================================================================
; Function: sub_FFF347D3
; Address:  0xFFF347D3 - 0xFFF347F8 (size=37 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4DFD2 (sub_FFF4DFD2) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF347D3:
  ; XREF IN: 0xFFF7FD2C(Data_Offset)
  FFF347D3  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF347D9  5855              movu.b  [r5], r5
  FFF347DB  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF347E1  751514            mul     #14h, r5
  FFF347E4  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF347EA  4B52              add     r5, r2
  FFF347EC  5C45              movu.w  [r4], r5
  FFF347EE  5B51              movu.b  r5, r1
  FFF347F0  05E29701          bsr.a   sub_FFF4DFD2  ; XREF OUT: 0xFFF4DFD2:sub_FFF4DFD2
  FFF347F4  047B7700          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
