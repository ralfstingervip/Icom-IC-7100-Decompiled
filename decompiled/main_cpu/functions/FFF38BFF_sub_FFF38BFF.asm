; ============================================================================
; Function: sub_FFF38BFF
; Address:  0xFFF38BFF - 0xFFF38C14 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38BFF:
  ; XREF IN: 0xFFF80DCC(Data_Offset), 0xFFF80DFC(Data_Offset)
  FFF38BFF  7EA6              push.l  r6
  FFF38C01  EF16              mov.l   r1, r6
  FFF38C03  FB12B68BF3FF      mov.l   #sub_FFF38BB6, r1  ; XREF OUT: 0xFFF38BB6:sub_FFF38BB6
  FFF38C09  3953E9            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38C0C  F86401            mov.b   #1, [r6]
  FFF38C0F  6611              mov.l   #1, r1
  FFF38C11  3F6601            rtsd    #4, r6-r6
