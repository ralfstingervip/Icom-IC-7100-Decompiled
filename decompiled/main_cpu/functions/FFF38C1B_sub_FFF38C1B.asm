; ============================================================================
; Function: sub_FFF38C1B
; Address:  0xFFF38C1B - 0xFFF38C30 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38C1B:
  ; XREF IN: 0xFFF8115C(Data_Offset), 0xFFF8118C(Data_Offset)
  FFF38C1B  7EA6              push.l  r6
  FFF38C1D  EF16              mov.l   r1, r6
  FFF38C1F  FB12148CF3FF      mov.l   #sub_FFF38C14, r1  ; XREF OUT: 0xFFF38C14:sub_FFF38C14
  FFF38C25  3937E9            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38C28  F86401            mov.b   #1, [r6]
  FFF38C2B  6611              mov.l   #1, r1
  FFF38C2D  3F6601            rtsd    #4, r6-r6
