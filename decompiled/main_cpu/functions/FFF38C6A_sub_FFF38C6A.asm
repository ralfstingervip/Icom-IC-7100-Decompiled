; ============================================================================
; Function: sub_FFF38C6A
; Address:  0xFFF38C6A - 0xFFF38C7F (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38C6A:
  ; XREF IN: 0xFFF811EC(Data_Offset)
  FFF38C6A  7EA6              push.l  r6
  FFF38C6C  EF16              mov.l   r1, r6
  FFF38C6E  FB12568CF3FF      mov.l   #sub_FFF38C56, r1  ; XREF OUT: 0xFFF38C56:sub_FFF38C56
  FFF38C74  39E8E8            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38C77  F86401            mov.b   #1, [r6]
  FFF38C7A  6611              mov.l   #1, r1
  FFF38C7C  3F6601            rtsd    #4, r6-r6
