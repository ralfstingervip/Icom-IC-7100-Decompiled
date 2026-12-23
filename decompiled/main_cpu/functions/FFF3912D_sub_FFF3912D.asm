; ============================================================================
; Function: sub_FFF3912D
; Address:  0xFFF3912D - 0xFFF39142 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF3912D:
  ; XREF IN: 0xFFF8163C(Data_Offset)
  FFF3912D  7EA6              push.l  r6
  FFF3912F  EF16              mov.l   r1, r6
  FFF39131  FB122391F3FF      mov.l   #sub_FFF39123, r1  ; XREF OUT: 0xFFF39123:sub_FFF39123
  FFF39137  3925E4            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3913A  F86401            mov.b   #1, [r6]
  FFF3913D  6611              mov.l   #1, r1
  FFF3913F  3F6601            rtsd    #4, r6-r6
