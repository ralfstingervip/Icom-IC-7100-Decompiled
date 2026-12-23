; ============================================================================
; Function: sub_FFF38EBE
; Address:  0xFFF38EBE - 0xFFF38ED3 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38EBE:
  ; XREF IN: 0xFFF8145C(Data_Offset)
  FFF38EBE  7EA6              push.l  r6
  FFF38EC0  EF16              mov.l   r1, r6
  FFF38EC2  FB12968EF3FF      mov.l   #sub_FFF38E96, r1  ; XREF OUT: 0xFFF38E96:sub_FFF38E96
  FFF38EC8  3994E6            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38ECB  F86401            mov.b   #1, [r6]
  FFF38ECE  6611              mov.l   #1, r1
  FFF38ED0  3F6601            rtsd    #4, r6-r6
