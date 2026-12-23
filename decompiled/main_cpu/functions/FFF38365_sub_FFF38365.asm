; ============================================================================
; Function: sub_FFF38365
; Address:  0xFFF38365 - 0xFFF3837A (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38365:
  ; XREF IN: 0xFFF803AC(Data_Offset)
  FFF38365  7EA6              push.l  r6
  FFF38367  EF16              mov.l   r1, r6
  FFF38369  FB125B83F3FF      mov.l   #sub_FFF3835B, r1  ; XREF OUT: 0xFFF3835B:sub_FFF3835B
  FFF3836F  39EDF1            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38372  F86401            mov.b   #1, [r6]
  FFF38375  6611              mov.l   #1, r1
  FFF38377  3F6601            rtsd    #4, r6-r6
