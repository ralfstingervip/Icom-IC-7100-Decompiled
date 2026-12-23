; ============================================================================
; Function: sub_FFF6AA7B
; Address:  0xFFF6AA7B - 0xFFF6AABE (size=67 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
; ============================================================================

sub_FFF6AA7B:
  ; XREF IN: 0xFFF7FB2C(Data_Offset)
  FFF6AA7B  7EA6              push.l  r6
  FFF6AA7D  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6AA83  5A453001          movu.b  130h[r4], r5
  FFF6AA87  EF16              mov.l   r1, r6
  FFF6AA89  6115              cmp     #1, r5
  FFF6AA8B  202B              beq.b   loc_FFF6AAB6  ; XREF OUT: 0xFFF6AAB6:loc_FFF6AAB6
  FFF6AA8D  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6AA93  5845              movu.b  [r4], r5
  FFF6AA95  6115              cmp     #1, r5
  FFF6AA97  201F              beq.b   loc_FFF6AAB6  ; XREF OUT: 0xFFF6AAB6:loc_FFF6AAB6
  FFF6AA99  0596DCFF          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF6AA9D  6101              cmp     #0, r1
  FFF6AA9F  11                beq.s   loc_FFF6AAA8  ; XREF OUT: 0xFFF6AAA8:loc_FFF6AAA8
  FFF6AAA0  053E9BFD          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF6AAA4  6101              cmp     #0, r1
  FFF6AAA6  2110              bne.b   loc_FFF6AAB6  ; XREF OUT: 0xFFF6AAB6:loc_FFF6AAB6
loc_FFF6AAA8:
  ; XREF IN: 0xFFF6AA9F(Code_Near_Jump)
  FFF6AAA8  F86401            mov.b   #1, [r6]
  FFF6AAAB  6651              mov.l   #5, r1
  FFF6AAAD  39B808            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6AAB0  391009            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6AAB3  6101              cmp     #0, r1
  FFF6AAB5  14                beq.s   loc_FFF6AAB9  ; XREF OUT: 0xFFF6AAB9:loc_FFF6AAB9
loc_FFF6AAB6:
  ; XREF IN: 0xFFF6AA8B(Code_Near_Jump), 0xFFF6AA97(Code_Near_Jump), 0xFFF6AAA6(Code_Near_Jump)
  FFF6AAB6  F86402            mov.b   #2, [r6]
loc_FFF6AAB9:
  ; XREF IN: 0xFFF6AAB5(Code_Near_Jump)
  FFF6AAB9  6601              mov.l   #0, r1
  FFF6AABB  3F6601            rtsd    #4, r6-r6
