; ============================================================================
; Function: sub_FFF38D7D
; Address:  0xFFF38D7D - 0xFFF38D92 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38D7D:
  ; XREF IN: 0xFFF812AC(Data_Offset)
  FFF38D7D  7EA6              push.l  r6
  FFF38D7F  EF16              mov.l   r1, r6
  FFF38D81  FB126A8DF3FF      mov.l   #sub_FFF38D6A, r1  ; XREF OUT: 0xFFF38D6A:sub_FFF38D6A
  FFF38D87  39D5E7            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38D8A  F86401            mov.b   #1, [r6]
  FFF38D8D  6611              mov.l   #1, r1
  FFF38D8F  3F6601            rtsd    #4, r6-r6
