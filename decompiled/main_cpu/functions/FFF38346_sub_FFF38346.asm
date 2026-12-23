; ============================================================================
; Function: sub_FFF38346
; Address:  0xFFF38346 - 0xFFF3835B (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38346:
  ; XREF IN: 0xFFF803DC(Data_Offset)
  FFF38346  7EA6              push.l  r6
  FFF38348  EF16              mov.l   r1, r6
  FFF3834A  FB123C83F3FF      mov.l   #sub_FFF3833C, r1  ; XREF OUT: 0xFFF3833C:sub_FFF3833C
  FFF38350  390CF2            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38353  F86401            mov.b   #1, [r6]
  FFF38356  6611              mov.l   #1, r1
  FFF38358  3F6601            rtsd    #4, r6-r6
