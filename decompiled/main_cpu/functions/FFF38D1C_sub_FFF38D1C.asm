; ============================================================================
; Function: sub_FFF38D1C
; Address:  0xFFF38D1C - 0xFFF38D31 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38D1C:
  ; XREF IN: 0xFFF8124C(Data_Offset)
  FFF38D1C  7EA6              push.l  r6
  FFF38D1E  EF16              mov.l   r1, r6
  FFF38D20  FB120B8DF3FF      mov.l   #sub_FFF38D0B, r1  ; XREF OUT: 0xFFF38D0B:sub_FFF38D0B
  FFF38D26  3936E8            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38D29  F86401            mov.b   #1, [r6]
  FFF38D2C  6611              mov.l   #1, r1
  FFF38D2E  3F6601            rtsd    #4, r6-r6
