; ============================================================================
; Function: sub_FFF38D92
; Address:  0xFFF38D92 - 0xFFF38DB3 (size=33 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2E4F0 (sub_FFF2E4F0) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38D92:
  ; XREF IN: 0xFFF812DC(Data_Offset)
  FFF38D92  7EA6              push.l  r6
  FFF38D94  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF38D9A  EF16              mov.l   r1, r6
  FFF38D9C  B959              movu.w  0Ah[r5], r1
  FFF38D9E  055257FF          bsr.a   sub_FFF2E4F0  ; XREF OUT: 0xFFF2E4F0:sub_FFF2E4F0
  FFF38DA2  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF38DA8  39B4E7            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38DAB  F86403            mov.b   #3, [r6]
  FFF38DAE  6611              mov.l   #1, r1
  FFF38DB0  3F6601            rtsd    #4, r6-r6
