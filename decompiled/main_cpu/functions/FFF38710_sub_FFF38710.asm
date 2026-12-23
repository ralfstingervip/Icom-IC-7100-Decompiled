; ============================================================================
; Function: sub_FFF38710
; Address:  0xFFF38710 - 0xFFF38725 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38710:
  ; XREF IN: 0xFFF8088C(Data_Offset)
  FFF38710  7EA6              push.l  r6
  FFF38712  EF16              mov.l   r1, r6
  FFF38714  FB120687F3FF      mov.l   #sub_FFF38706, r1  ; XREF OUT: 0xFFF38706:sub_FFF38706
  FFF3871A  3942EE            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3871D  F86401            mov.b   #1, [r6]
  FFF38720  6611              mov.l   #1, r1
  FFF38722  3F6601            rtsd    #4, r6-r6
