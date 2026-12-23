; ============================================================================
; Function: sub_FFF38A96
; Address:  0xFFF38A96 - 0xFFF38AAF (size=25 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF5133B (sub_FFF5133B) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38A96:
  ; XREF IN: 0xFFF80C7C(Data_Offset)
  FFF38A96  7EA6              push.l  r6
  FFF38A98  EF16              mov.l   r1, r6
  FFF38A9A  05A18801          bsr.a   sub_FFF5133B  ; XREF OUT: 0xFFF5133B:sub_FFF5133B
  FFF38A9E  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF38AA4  39B8EA            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38AA7  F86403            mov.b   #3, [r6]
  FFF38AAA  6611              mov.l   #1, r1
  FFF38AAC  3F6601            rtsd    #4, r6-r6
