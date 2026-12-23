; ============================================================================
; Function: sub_FFF388ED
; Address:  0xFFF388ED - 0xFFF38917 (size=42 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF37AFC (sub_FFF37AFC) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF388ED:
  ; XREF IN: 0xFFF80A6C(Data_Offset)
  FFF388ED  7EA6              push.l  r6
  FFF388EF  EF16              mov.l   r1, r6
  FFF388F1  390BF2            bsr.w   sub_FFF37AFC  ; XREF OUT: 0xFFF37AFC:sub_FFF37AFC
  FFF388F4  6101              cmp     #0, r1
  FFF388F6  2010              beq.b   loc_FFF38906  ; XREF OUT: 0xFFF38906:loc_FFF38906
  FFF388F8  FB12D988F3FF      mov.l   #sub_FFF388D9, r1  ; XREF OUT: 0xFFF388D9:sub_FFF388D9
  FFF388FE  395EEC            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38901  F86401            mov.b   #1, [r6]
  FFF38904  2E0E              bra.b   loc_FFF38912  ; XREF OUT: 0xFFF38912:loc_FFF38912
loc_FFF38906:
  ; XREF IN: 0xFFF388F6(Code_Near_Jump)
  FFF38906  FB12E988F3FF      mov.l   #sub_FFF388E9, r1  ; XREF OUT: 0xFFF388E9:sub_FFF388E9
  FFF3890C  3950EC            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3890F  F86402            mov.b   #2, [r6]
loc_FFF38912:
  ; XREF IN: 0xFFF38904(Code_Near_Jump)
  FFF38912  6611              mov.l   #1, r1
  FFF38914  3F6601            rtsd    #4, r6-r6
