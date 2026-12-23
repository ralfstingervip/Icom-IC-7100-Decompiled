; ============================================================================
; Function: sub_FFF38DBA
; Address:  0xFFF38DBA - 0xFFF38DCF (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38DBA:
  ; XREF IN: 0xFFF8130C(Data_Offset)
  FFF38DBA  7EA6              push.l  r6
  FFF38DBC  EF16              mov.l   r1, r6
  FFF38DBE  FB12B38DF3FF      mov.l   #sub_FFF38DB3, r1  ; XREF OUT: 0xFFF38DB3:sub_FFF38DB3
  FFF38DC4  3998E7            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38DC7  F86403            mov.b   #3, [r6]
  FFF38DCA  6611              mov.l   #1, r1
  FFF38DCC  3F6601            rtsd    #4, r6-r6
