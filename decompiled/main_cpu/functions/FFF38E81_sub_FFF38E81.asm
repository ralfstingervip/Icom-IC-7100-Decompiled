; ============================================================================
; Function: sub_FFF38E81
; Address:  0xFFF38E81 - 0xFFF38E96 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38E81:
  ; XREF IN: 0xFFF8142C(Data_Offset)
  FFF38E81  7EA6              push.l  r6
  FFF38E83  EF16              mov.l   r1, r6
  FFF38E85  FB127A8EF3FF      mov.l   #sub_FFF38E7A, r1  ; XREF OUT: 0xFFF38E7A:sub_FFF38E7A
  FFF38E8B  39D1E6            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38E8E  F86401            mov.b   #1, [r6]
  FFF38E91  6611              mov.l   #1, r1
  FFF38E93  3F6601            rtsd    #4, r6-r6
