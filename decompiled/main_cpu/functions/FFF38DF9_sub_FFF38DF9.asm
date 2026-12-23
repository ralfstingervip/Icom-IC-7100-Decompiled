; ============================================================================
; Function: sub_FFF38DF9
; Address:  0xFFF38DF9 - 0xFFF38E0E (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38DF9:
  ; XREF IN: 0xFFF8136C(Data_Offset)
  FFF38DF9  7EA6              push.l  r6
  FFF38DFB  EF16              mov.l   r1, r6
  FFF38DFD  FB12F28DF3FF      mov.l   #sub_FFF38DF2, r1  ; XREF OUT: 0xFFF38DF2:sub_FFF38DF2
  FFF38E03  3959E7            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38E06  F86403            mov.b   #3, [r6]
  FFF38E09  6611              mov.l   #1, r1
  FFF38E0B  3F6601            rtsd    #4, r6-r6
