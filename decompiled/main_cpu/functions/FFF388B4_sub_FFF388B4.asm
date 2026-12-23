; ============================================================================
; Function: sub_FFF388B4
; Address:  0xFFF388B4 - 0xFFF388C9 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF388B4:
  ; XREF IN: 0xFFF80A3C(Data_Offset)
  FFF388B4  7EA6              push.l  r6
  FFF388B6  EF16              mov.l   r1, r6
  FFF388B8  FB12AA88F3FF      mov.l   #sub_FFF388AA, r1  ; XREF OUT: 0xFFF388AA:sub_FFF388AA
  FFF388BE  399EEC            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF388C1  F86401            mov.b   #1, [r6]
  FFF388C4  6611              mov.l   #1, r1
  FFF388C6  3F6601            rtsd    #4, r6-r6
