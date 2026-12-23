; ============================================================================
; Function: sub_FFF3AB5C
; Address:  0xFFF3AB5C - 0xFFF3ABC5 (size=105 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF3AC5E (sub_FFF3AC5E) [Code_Near_Call]
; ============================================================================

sub_FFF3AB5C:
  ; XREF IN: 0xFFF7F494(Data_Offset)
  FFF3AB5C  7EA6              push.l  r6
  FFF3AB5E  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3AB64  FB620BEDF1FF      mov.l   #sub_FFF1ED0B, r6  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF3AB6A  6614              mov.l   #1, r4
  FFF3AB6C  F457              btst    #7, [r5].b
  FFF3AB6E  2132              bne.b   loc_FFF3ABA0  ; XREF OUT: 0xFFF3ABA0:loc_FFF3ABA0
  FFF3AB70  FB52FFC00000      mov.l   #byte_C0FF, r5  ; XREF OUT: 0x0000C0FF:byte_C0FF
  FFF3AB76  5851              movu.b  [r5], r1
  FFF3AB78  6663              mov.l   #6, r3
  FFF3AB7A  6602              mov.l   #0, r2
  FFF3AB7C  05E200FE          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF3AB80  FB52FFC00000      mov.l   #byte_C0FF, r5  ; XREF OUT: 0x0000C0FF:byte_C0FF
  FFF3AB86  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AB8C  C351              mov.b   r1, [r5]
  FFF3AB8E  5845              movu.b  [r4], r5
  FFF3AB90  6601              mov.l   #0, r1
  FFF3AB92  6105              cmp     #0, r5
  FFF3AB94  201B              beq.b   loc_FFF3ABAF  ; XREF OUT: 0xFFF3ABAF:loc_FFF3ABAF
  FFF3AB96  B04D              movu.b  1[r4], r5
  FFF3AB98  6105              cmp     #0, r5
  FFF3AB9A  2015              beq.b   loc_FFF3ABAF  ; XREF OUT: 0xFFF3ABAF:loc_FFF3ABAF
  FFF3AB9C  6611              mov.l   #1, r1
  FFF3AB9E  2E11              bra.b   loc_FFF3ABAF  ; XREF OUT: 0xFFF3ABAF:loc_FFF3ABAF
loc_FFF3ABA0:
  ; XREF IN: 0xFFF3AB6E(Code_Near_Jump)
  FFF3ABA0  6603              mov.l   #0, r3
  FFF3ABA2  EF61              mov.l   r6, r1
  FFF3ABA4  EF32              mov.l   r3, r2
  FFF3ABA6  05AA40FE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF3ABAA  6621              mov.l   #2, r1
  FFF3ABAC  3F6601            rtsd    #4, r6-r6
loc_FFF3ABAF:
  ; XREF IN: 0xFFF3AB94(Code_Near_Jump), 0xFFF3AB9A(Code_Near_Jump), 0xFFF3AB9E(Code_Near_Jump)
  FFF3ABAF  6602              mov.l   #0, r2
  FFF3ABB1  39AD00            bsr.w   sub_FFF3AC5E  ; XREF OUT: 0xFFF3AC5E:sub_FFF3AC5E
  FFF3ABB4  6603              mov.l   #0, r3
  FFF3ABB6  6614              mov.l   #1, r4
  FFF3ABB8  EF61              mov.l   r6, r1
  FFF3ABBA  EF32              mov.l   r3, r2
  FFF3ABBC  059440FE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF3ABC0  6611              mov.l   #1, r1
  FFF3ABC2  3F6601            rtsd    #4, r6-r6
