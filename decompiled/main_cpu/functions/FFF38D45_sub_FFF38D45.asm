; ============================================================================
; Function: sub_FFF38D45
; Address:  0xFFF38D45 - 0xFFF38D5A (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38D45:
  ; XREF IN: 0xFFF8127C(Data_Offset)
  FFF38D45  7EA6              push.l  r6
  FFF38D47  EF16              mov.l   r1, r6
  FFF38D49  FB12318DF3FF      mov.l   #sub_FFF38D31, r1  ; XREF OUT: 0xFFF38D31:sub_FFF38D31
  FFF38D4F  390DE8            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38D52  F86401            mov.b   #1, [r6]
  FFF38D55  6611              mov.l   #1, r1
  FFF38D57  3F6601            rtsd    #4, r6-r6
