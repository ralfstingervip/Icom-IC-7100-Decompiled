; ============================================================================
; Function: sub_FFF38C41
; Address:  0xFFF38C41 - 0xFFF38C56 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38C41:
  ; XREF IN: 0xFFF811BC(Data_Offset)
  FFF38C41  7EA6              push.l  r6
  FFF38C43  EF16              mov.l   r1, r6
  FFF38C45  FB12308CF3FF      mov.l   #sub_FFF38C30, r1  ; XREF OUT: 0xFFF38C30:sub_FFF38C30
  FFF38C4B  3911E9            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38C4E  F86401            mov.b   #1, [r6]
  FFF38C51  6611              mov.l   #1, r1
  FFF38C53  3F6601            rtsd    #4, r6-r6
