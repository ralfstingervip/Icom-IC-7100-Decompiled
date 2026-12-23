; ============================================================================
; Function: sub_FFF38327
; Address:  0xFFF38327 - 0xFFF3833C (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38327:
  ; XREF IN: 0xFFF8037C(Data_Offset)
  FFF38327  7EA6              push.l  r6
  FFF38329  EF16              mov.l   r1, r6
  FFF3832B  FB121583F3FF      mov.l   #sub_FFF38315, r1  ; XREF OUT: 0xFFF38315:sub_FFF38315
  FFF38331  392BF2            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38334  F86404            mov.b   #4, [r6]
  FFF38337  6611              mov.l   #1, r1
  FFF38339  3F6601            rtsd    #4, r6-r6
