; ============================================================================
; Function: sub_FFF39248
; Address:  0xFFF39248 - 0xFFF3925D (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF39248:
  ; XREF IN: 0xFFF8112C(Data_Offset)
  FFF39248  7EA6              push.l  r6
  FFF3924A  EF16              mov.l   r1, r6
  FFF3924C  FB123E92F3FF      mov.l   #sub_FFF3923E, r1  ; XREF OUT: 0xFFF3923E:sub_FFF3923E
  FFF39252  390AE3            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF39255  F86401            mov.b   #1, [r6]
  FFF39258  6611              mov.l   #1, r1
  FFF3925A  3F6601            rtsd    #4, r6-r6
