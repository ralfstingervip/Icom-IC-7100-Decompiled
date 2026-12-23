; ============================================================================
; Function: sub_FFF3469E
; Address:  0xFFF3469E - 0xFFF346DC (size=62 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF4C5E1 (sub_FFF4C5E1) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF4C334 (sub_FFF4C334) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF3469E:
  ; XREF IN: 0xFFF7FCC0(Data_Offset), 0xFFF7FCCC(Data_Offset), 0xFFF7FCE4(Data_Offset)
  FFF3469E  6080              sub     #8, sp
  FFF346A0  0594A200          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF346A4  056EA300          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF346A8  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF346AE  5852              movu.b  [r5], r2
  FFF346B0  EF01              mov.l   sp, r1
  FFF346B2  052F7F01          bsr.a   sub_FFF4C5E1  ; XREF OUT: 0xFFF4C5E1:sub_FFF4C5E1
  FFF346B6  EF02              mov.l   sp, r2
  FFF346B8  FB12DED50000      mov.l   #byte_D5DE, r1  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF346BE  054C3402          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF346C2  FB22DED50000      mov.l   #byte_D5DE, r2  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF346C8  FB12D7D50000      mov.l   #byte_D5D7, r1  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF346CE  05667C01          bsr.a   sub_FFF4C334  ; XREF OUT: 0xFFF4C334:sub_FFF4C334
  FFF346D2  052DA800          bsr.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
  FFF346D6  05997800          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF346DA  6702              rtsd    #2
