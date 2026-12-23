; ============================================================================
; Function: sub_FFF6ABA6
; Address:  0xFFF6ABA6 - 0xFFF6ABEB (size=69 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
; ============================================================================

sub_FFF6ABA6:
  ; XREF IN: 0xFFF7FBD4(Data_Offset)
  FFF6ABA6  7EA6              push.l  r6
  FFF6ABA8  F81402            mov.b   #2, [r1]
  FFF6ABAB  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6ABB1  5A453001          movu.b  130h[r4], r5
  FFF6ABB5  EF16              mov.l   r1, r6
  FFF6ABB7  6115              cmp     #1, r5
  FFF6ABB9  202D              beq.b   loc_FFF6ABE6  ; XREF OUT: 0xFFF6ABE6:loc_FFF6ABE6
  FFF6ABBB  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6ABC1  5845              movu.b  [r4], r5
  FFF6ABC3  6115              cmp     #1, r5
  FFF6ABC5  2021              beq.b   loc_FFF6ABE6  ; XREF OUT: 0xFFF6ABE6:loc_FFF6ABE6
  FFF6ABC7  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6ABCD  5845              movu.b  [r4], r5
  FFF6ABCF  6105              cmp     #0, r5
  FFF6ABD1  2112              bne.b   loc_FFF6ABE3  ; XREF OUT: 0xFFF6ABE3:loc_FFF6ABE3
  FFF6ABD3  754113            mov.l   #13h, r1
  FFF6ABD6  398F07            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6ABD9  39E707            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6ABDC  6101              cmp     #0, r1
  FFF6ABDE  18                bne.s   loc_FFF6ABE6  ; XREF OUT: 0xFFF6ABE6:loc_FFF6ABE6
  FFF6ABDF  F86401            mov.b   #1, [r6]
  FFF6ABE2  0C                bra.s   loc_FFF6ABE6  ; XREF OUT: 0xFFF6ABE6:loc_FFF6ABE6
loc_FFF6ABE3:
  ; XREF IN: 0xFFF6ABD1(Code_Near_Jump)
  FFF6ABE3  F86400            mov.b   #0, [r6]
loc_FFF6ABE6:
  ; XREF IN: 0xFFF6ABB9(Code_Near_Jump), 0xFFF6ABC5(Code_Near_Jump), 0xFFF6ABDE(Code_Near_Jump), 0xFFF6ABE2(Code_Near_Jump)
  FFF6ABE6  6601              mov.l   #0, r1
  FFF6ABE8  3F6601            rtsd    #4, r6-r6
