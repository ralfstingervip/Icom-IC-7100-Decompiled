; ============================================================================
; Function: sub_FFF50BFB
; Address:  0xFFF50BFB - 0xFFF50C65 (size=106 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF345E4 (sub_FFF345E4) [Code_Near_Call]
;   <- 0xFFF38ACC (sub_FFF38ACC) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF522D2 (sub_FFF522D2) [Code_Near_Call]
;   -> 0xFFF50A76 (sub_FFF50A76) [Code_Near_Call]
;   -> 0xFFF512D3 (sub_FFF512D3) [Code_Near_Call]
;   -> 0xFFF4F71E (sub_FFF4F71E) [Code_Near_Call]
; ============================================================================

sub_FFF50BFB:
  ; XREF IN: 0xFFF345E4(Code_Near_Call), 0xFFF38ACC(Code_Near_Call)
  FFF50BFB  6E67              pushm   r6-r7
  FFF50BFD  EF17              mov.l   r1, r7
  FFF50BFF  39D316            bsr.w   sub_FFF522D2  ; XREF OUT: 0xFFF522D2:sub_FFF522D2
  FFF50C02  6606              mov.l   #0, r6
  FFF50C04  6101              cmp     #0, r1
  FFF50C06  210D              bne.b   loc_FFF50C13  ; XREF OUT: 0xFFF50C13:loc_FFF50C13
  FFF50C08  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF50C0E  F84403            mov.b   #3, [r4]
  FFF50C11  2E29              bra.b   loc_FFF50C3A  ; XREF OUT: 0xFFF50C3A:loc_FFF50C3A
loc_FFF50C13:
  ; XREF IN: 0xFFF50C06(Code_Near_Jump)
  FFF50C13  3963FE            bsr.w   sub_FFF50A76  ; XREF OUT: 0xFFF50A76:sub_FFF50A76
  FFF50C16  6101              cmp     #0, r1
  FFF50C18  2010              beq.b   loc_FFF50C28  ; XREF OUT: 0xFFF50C28:loc_FFF50C28
  FFF50C1A  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF50C20  F84409            mov.b   #9, [r4]
  FFF50C23  F87401            mov.b   #1, [r7]
  FFF50C26  2E3A              bra.b   loc_FFF50C60  ; XREF OUT: 0xFFF50C60:loc_FFF50C60
loc_FFF50C28:
  ; XREF IN: 0xFFF50C18(Code_Near_Jump)
  FFF50C28  6601              mov.l   #0, r1
  FFF50C2A  39A906            bsr.w   sub_FFF512D3  ; XREF OUT: 0xFFF512D3:sub_FFF512D3
  FFF50C2D  6101              cmp     #0, r1
  FFF50C2F  2012              beq.b   loc_FFF50C41  ; XREF OUT: 0xFFF50C41:loc_FFF50C41
  FFF50C31  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF50C37  F8440D            mov.b   #0Dh, [r4]
loc_FFF50C3A:
  ; XREF IN: 0xFFF50C11(Code_Near_Jump)
  FFF50C3A  F87402            mov.b   #2, [r7]
  FFF50C3D  6616              mov.l   #1, r6
  FFF50C3F  2E21              bra.b   loc_FFF50C60  ; XREF OUT: 0xFFF50C60:loc_FFF50C60
loc_FFF50C41:
  ; XREF IN: 0xFFF50C2F(Code_Near_Jump)
  FFF50C41  FB12920D0000      mov.l   #byte_D92, r1  ; XREF OUT: 0x00000D92:byte_D92
  FFF50C47  05D7EAFF          bsr.a   sub_FFF4F71E  ; XREF OUT: 0xFFF4F71E:sub_FFF4F71E
  FFF50C4B  FB42ECEA0000      mov.l   #byte_EAEC, r4  ; XREF OUT: 0x0000EAEC:byte_EAEC
  FFF50C51  F84401            mov.b   #1, [r4]
  FFF50C54  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF50C5A  F84400            mov.b   #0, [r4]
  FFF50C5D  F87400            mov.b   #0, [r7]
loc_FFF50C60:
  ; XREF IN: 0xFFF50C26(Code_Near_Jump), 0xFFF50C3F(Code_Near_Jump)
  FFF50C60  EF61              mov.l   r6, r1
  FFF50C62  3F6702            rtsd    #8, r6-r7
