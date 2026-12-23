; ============================================================================
; Function: sub_FFF38880
; Address:  0xFFF38880 - 0xFFF388AA (size=42 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF37AFC (sub_FFF37AFC) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38880:
  ; XREF IN: 0xFFF80A0C(Data_Offset)
  FFF38880  7EA6              push.l  r6
  FFF38882  EF16              mov.l   r1, r6
  FFF38884  3978F2            bsr.w   sub_FFF37AFC  ; XREF OUT: 0xFFF37AFC:sub_FFF37AFC
  FFF38887  6101              cmp     #0, r1
  FFF38889  2010              beq.b   loc_FFF38899  ; XREF OUT: 0xFFF38899:loc_FFF38899
  FFF3888B  FB126E88F3FF      mov.l   #sub_FFF3886E, r1  ; XREF OUT: 0xFFF3886E:sub_FFF3886E
  FFF38891  39CBEC            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38894  F86401            mov.b   #1, [r6]
  FFF38897  2E0E              bra.b   loc_FFF388A5  ; XREF OUT: 0xFFF388A5:loc_FFF388A5
loc_FFF38899:
  ; XREF IN: 0xFFF38889(Code_Near_Jump)
  FFF38899  FB127C88F3FF      mov.l   #sub_FFF3887C, r1  ; XREF OUT: 0xFFF3887C:sub_FFF3887C
  FFF3889F  39BDEC            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF388A2  F86402            mov.b   #2, [r6]
loc_FFF388A5:
  ; XREF IN: 0xFFF38897(Code_Near_Jump)
  FFF388A5  6611              mov.l   #1, r1
  FFF388A7  3F6601            rtsd    #4, r6-r6
