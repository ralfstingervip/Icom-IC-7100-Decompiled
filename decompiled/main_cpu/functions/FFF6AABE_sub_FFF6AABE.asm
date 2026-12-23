; ============================================================================
; Function: sub_FFF6AABE
; Address:  0xFFF6AABE - 0xFFF6AB01 (size=67 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
; ============================================================================

sub_FFF6AABE:
  ; XREF IN: 0xFFF7FB38(Data_Offset)
  FFF6AABE  7EA6              push.l  r6
  FFF6AAC0  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6AAC6  5A453001          movu.b  130h[r4], r5
  FFF6AACA  EF16              mov.l   r1, r6
  FFF6AACC  6115              cmp     #1, r5
  FFF6AACE  202B              beq.b   loc_FFF6AAF9  ; XREF OUT: 0xFFF6AAF9:loc_FFF6AAF9
  FFF6AAD0  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6AAD6  5845              movu.b  [r4], r5
  FFF6AAD8  6115              cmp     #1, r5
  FFF6AADA  201F              beq.b   loc_FFF6AAF9  ; XREF OUT: 0xFFF6AAF9:loc_FFF6AAF9
  FFF6AADC  0553DCFF          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF6AAE0  6101              cmp     #0, r1
  FFF6AAE2  11                beq.s   loc_FFF6AAEB  ; XREF OUT: 0xFFF6AAEB:loc_FFF6AAEB
  FFF6AAE3  05FB9AFD          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF6AAE7  6101              cmp     #0, r1
  FFF6AAE9  2110              bne.b   loc_FFF6AAF9  ; XREF OUT: 0xFFF6AAF9:loc_FFF6AAF9
loc_FFF6AAEB:
  ; XREF IN: 0xFFF6AAE2(Code_Near_Jump)
  FFF6AAEB  F86401            mov.b   #1, [r6]
  FFF6AAEE  6661              mov.l   #6, r1
  FFF6AAF0  397508            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6AAF3  39CD08            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6AAF6  6101              cmp     #0, r1
  FFF6AAF8  14                beq.s   loc_FFF6AAFC  ; XREF OUT: 0xFFF6AAFC:loc_FFF6AAFC
loc_FFF6AAF9:
  ; XREF IN: 0xFFF6AACE(Code_Near_Jump), 0xFFF6AADA(Code_Near_Jump), 0xFFF6AAE9(Code_Near_Jump)
  FFF6AAF9  F86402            mov.b   #2, [r6]
loc_FFF6AAFC:
  ; XREF IN: 0xFFF6AAF8(Code_Near_Jump)
  FFF6AAFC  6601              mov.l   #0, r1
  FFF6AAFE  3F6601            rtsd    #4, r6-r6
