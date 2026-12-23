; ============================================================================
; Function: sub_FFF67AF3
; Address:  0xFFF67AF3 - 0xFFF67B96 (size=163 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6845C (sub_FFF68448) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF6782F (sub_FFF6782F) [Code_Near_Call]
;   -> 0xFFF67918 (sub_FFF67918) [Code_Near_Call]
;   -> 0xFFF67ADB (sub_FFF67ADB) [Code_Near_Call]
;   -> 0xFFF67A8A (sub_FFF67A8A) [Code_Near_Call]
;   -> 0xFFF67A06 (sub_FFF67A06) [Code_Near_Call]
; ============================================================================

sub_FFF67AF3:
  ; XREF IN: 0xFFF6845C(Code_Near_Call)
  FFF67AF3  7EA6              push.l  r6
  FFF67AF5  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67AFB  B06D              movu.b  1[r6], r5
  FFF67AFD  6135              cmp     #3, r5
  FFF67AFF  2119              bne.b   loc_FFF67B18  ; XREF OUT: 0xFFF67B18:loc_FFF67B18
  FFF67B01  392EFD            bsr.w   sub_FFF6782F  ; XREF OUT: 0xFFF6782F:sub_FFF6782F
  FFF67B04  6605              mov.l   #0, r5
  FFF67B06  FB42171C0100      mov.l   #byte_11C17, r4  ; XREF OUT: 0x00011C17:byte_11C17
  FFF67B0C  C345              mov.b   r5, [r4]
  FFF67B0E  FB42161C0100      mov.l   #byte_11C16, r4  ; XREF OUT: 0x00011C16:byte_11C16
  FFF67B14  C345              mov.b   r5, [r4]
  FFF67B16  B06D              movu.b  1[r6], r5
loc_FFF67B18:
  ; XREF IN: 0xFFF67AFF(Code_Near_Jump)
  FFF67B18  6145              cmp     #4, r5
  FFF67B1A  2119              bne.b   loc_FFF67B33  ; XREF OUT: 0xFFF67B33:loc_FFF67B33
  FFF67B1C  39FCFD            bsr.w   sub_FFF67918  ; XREF OUT: 0xFFF67918:sub_FFF67918
  FFF67B1F  6605              mov.l   #0, r5
  FFF67B21  FB42171C0100      mov.l   #byte_11C17, r4  ; XREF OUT: 0x00011C17:byte_11C17
  FFF67B27  C345              mov.b   r5, [r4]
  FFF67B29  FB42161C0100      mov.l   #byte_11C16, r4  ; XREF OUT: 0x00011C16:byte_11C16
  FFF67B2F  C345              mov.b   r5, [r4]
  FFF67B31  B06D              movu.b  1[r6], r5
loc_FFF67B33:
  ; XREF IN: 0xFFF67B1A(Code_Near_Jump)
  FFF67B33  6115              cmp     #1, r5
  FFF67B35  2043              beq.b   loc_FFF67B78  ; XREF OUT: 0xFFF67B78:loc_FFF67B78
  FFF67B37  6125              cmp     #2, r5
  FFF67B39  201D              beq.b   loc_FFF67B56  ; XREF OUT: 0xFFF67B56:loc_FFF67B56
  FFF67B3B  6105              cmp     #0, r5
  FFF67B3D  2156              bne.b   loc_FFF67B93  ; XREF OUT: 0xFFF67B93:loc_FFF67B93
  FFF67B3F  399CFF            bsr.w   sub_FFF67ADB  ; XREF OUT: 0xFFF67ADB:sub_FFF67ADB
  FFF67B42  FB42171C0100      mov.l   #byte_11C17, r4  ; XREF OUT: 0x00011C17:byte_11C17
  FFF67B48  F84400            mov.b   #0, [r4]
  FFF67B4B  FB42161C0100      mov.l   #byte_11C16, r4  ; XREF OUT: 0x00011C16:byte_11C16
  FFF67B51  F84401            mov.b   #1, [r4]
  FFF67B54  2E3F              bra.b   loc_FFF67B93  ; XREF OUT: 0xFFF67B93:loc_FFF67B93
loc_FFF67B56:
  ; XREF IN: 0xFFF67B39(Code_Near_Jump)
  FFF67B56  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF67B5C  F457              btst    #7, [r5].b
  FFF67B5E  201A              beq.b   loc_FFF67B78  ; XREF OUT: 0xFFF67B78:loc_FFF67B78
  FFF67B60  392AFF            bsr.w   sub_FFF67A8A  ; XREF OUT: 0xFFF67A8A:sub_FFF67A8A
  FFF67B63  6605              mov.l   #0, r5
  FFF67B65  FB42171C0100      mov.l   #byte_11C17, r4  ; XREF OUT: 0x00011C17:byte_11C17
  FFF67B6B  C345              mov.b   r5, [r4]
  FFF67B6D  FB42161C0100      mov.l   #byte_11C16, r4  ; XREF OUT: 0x00011C16:byte_11C16
  FFF67B73  C345              mov.b   r5, [r4]
  FFF67B75  3F6601            rtsd    #4, r6-r6
loc_FFF67B78:
  ; XREF IN: 0xFFF67B35(Code_Near_Jump), 0xFFF67B5E(Code_Near_Jump)
  FFF67B78  FB42181C0100      mov.l   #byte_11C18, r4  ; XREF OUT: 0x00011C18:byte_11C18
  FFF67B7E  5845              movu.b  [r4], r5
  FFF67B80  6105              cmp     #0, r5
  FFF67B82  2111              bne.b   loc_FFF67B93  ; XREF OUT: 0xFFF67B93:loc_FFF67B93
  FFF67B84  3982FE            bsr.w   sub_FFF67A06  ; XREF OUT: 0xFFF67A06:sub_FFF67A06
  FFF67B87  FB42181C0100      mov.l   #byte_11C18, r4  ; XREF OUT: 0x00011C18:byte_11C18
  FFF67B8D  F84400            mov.b   #0, [r4]
  FFF67B90  3F6601            rtsd    #4, r6-r6
loc_FFF67B93:
  ; XREF IN: 0xFFF67B3D(Code_Near_Jump), 0xFFF67B54(Code_Near_Jump), 0xFFF67B82(Code_Near_Jump)
  FFF67B93  3F6601            rtsd    #4, r6-r6
