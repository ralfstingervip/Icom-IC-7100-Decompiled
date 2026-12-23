; ============================================================================
; Function: sub_FFF38826
; Address:  0xFFF38826 - 0xFFF3883B (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38826:
  ; XREF IN: 0xFFF809AC(Data_Offset)
  FFF38826  7EA6              push.l  r6
  FFF38828  EF16              mov.l   r1, r6
  FFF3882A  FB121488F3FF      mov.l   #sub_FFF38814, r1  ; XREF OUT: 0xFFF38814:sub_FFF38814
  FFF38830  392CED            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38833  F86403            mov.b   #3, [r6]
  FFF38836  6611              mov.l   #1, r1
  FFF38838  3F6601            rtsd    #4, r6-r6
