; ============================================================================
; Function: sub_FFF0E697
; Address:  0xFFF0E697 - 0xFFF0E6D2 (size=59 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF09EF2 (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF09F94 (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF13FB1 (sub_FFF13F93) [Code_Near_Call]
;   <- 0xFFF140D8 (sub_FFF140C9) [Code_Near_Call]
;   <- 0xFFF1EF1E (sub_FFF1EF1E) [Code_Near_Call]
;   <- 0xFFF1EFB1 (sub_FFF1EFB1) [Code_Near_Call]
;   <- 0xFFF22DE8 (sub_FFF22E6C) [Code_Near_Call]
;   <- 0xFFF428CE (sub_FFF42830) [Code_Near_Call]
;   <- 0xFFF429E2 (sub_FFF429AC) [Code_Near_Call]
;   <- 0xFFF4E92F (sub_FFF4E912) [Code_Near_Call]
;   <- 0xFFF6899C (sub_FFF68976) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0E62F (sub_FFF0E62F) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF0E697:
  ; XREF IN: 0xFFF09EF2(Code_Near_Call), 0xFFF09F94(Code_Near_Call), 0xFFF13FB1(Code_Near_Call), 0xFFF140D8(Code_Near_Call), 0xFFF1EF1E(Code_Near_Call), 0xFFF1EFB1(Code_Near_Call), 0xFFF22DE8(Code_Near_Call), 0xFFF428CE(Code_Near_Call), ... (+3)
  FFF0E697  7EA6              push.l  r6
  FFF0E699  3996FF            bsr.w   sub_FFF0E62F  ; XREF OUT: 0xFFF0E62F:sub_FFF0E62F
  FFF0E69C  6616              mov.l   #1, r6
  FFF0E69E  6101              cmp     #0, r1
  FFF0E6A0  212D              bne.b   loc_FFF0E6CD  ; XREF OUT: 0xFFF0E6CD:loc_FFF0E6CD
  FFF0E6A2  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0E6A8  B34D              movu.b  0Dh[r4], r5
  FFF0E6AA  6105              cmp     #0, r5
  FFF0E6AC  2121              bne.b   loc_FFF0E6CD  ; XREF OUT: 0xFFF0E6CD:loc_FFF0E6CD
  FFF0E6AE  05FC4E03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0E6B2  6101              cmp     #0, r1
  FFF0E6B4  2119              bne.b   loc_FFF0E6CD  ; XREF OUT: 0xFFF0E6CD:loc_FFF0E6CD
  FFF0E6B6  FB4287DA0000      mov.l   #byte_DA87, r4  ; XREF OUT: 0x0000DA87:byte_DA87
  FFF0E6BC  5845              movu.b  [r4], r5
  FFF0E6BE  6125              cmp     #2, r5
  FFF0E6C0  200D              beq.b   loc_FFF0E6CD  ; XREF OUT: 0xFFF0E6CD:loc_FFF0E6CD
  FFF0E6C2  FB52E6E90000      mov.l   #byte_E9E6, r5  ; XREF OUT: 0x0000E9E6:byte_E9E6
  FFF0E6C8  F457              btst    #7, [r5].b
  FFF0E6CA  1B                bne.s   loc_FFF0E6CD  ; XREF OUT: 0xFFF0E6CD:loc_FFF0E6CD
  FFF0E6CB  6606              mov.l   #0, r6
loc_FFF0E6CD:
  ; XREF IN: 0xFFF0E6A0(Code_Near_Jump), 0xFFF0E6AC(Code_Near_Jump), 0xFFF0E6B4(Code_Near_Jump), 0xFFF0E6C0(Code_Near_Jump), 0xFFF0E6CA(Code_Near_Jump)
  FFF0E6CD  EF61              mov.l   r6, r1
  FFF0E6CF  3F6601            rtsd    #4, r6-r6
