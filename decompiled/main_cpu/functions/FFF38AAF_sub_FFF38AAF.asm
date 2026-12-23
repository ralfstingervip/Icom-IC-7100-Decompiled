; ============================================================================
; Function: sub_FFF38AAF
; Address:  0xFFF38AAF - 0xFFF38AC8 (size=25 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF51355 (sub_FFF51355) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38AAF:
  ; XREF IN: 0xFFF80CAC(Data_Offset)
  FFF38AAF  7EA6              push.l  r6
  FFF38AB1  EF16              mov.l   r1, r6
  FFF38AB3  05A28801          bsr.a   sub_FFF51355  ; XREF OUT: 0xFFF51355:sub_FFF51355
  FFF38AB7  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF38ABD  399FEA            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38AC0  F86403            mov.b   #3, [r6]
  FFF38AC3  6611              mov.l   #1, r1
  FFF38AC5  3F6601            rtsd    #4, r6-r6
