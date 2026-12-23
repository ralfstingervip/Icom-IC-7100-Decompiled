; ============================================================================
; Function: sub_FFF390E3
; Address:  0xFFF390E3 - 0xFFF390F8 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF390E3:
  ; XREF IN: 0xFFF815DC(Data_Offset)
  FFF390E3  7EA6              push.l  r6
  FFF390E5  EF16              mov.l   r1, r6
  FFF390E7  FB12D990F3FF      mov.l   #sub_FFF390D9, r1  ; XREF OUT: 0xFFF390D9:sub_FFF390D9
  FFF390ED  396FE4            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF390F0  F86401            mov.b   #1, [r6]
  FFF390F3  6611              mov.l   #1, r1
  FFF390F5  3F6601            rtsd    #4, r6-r6
