; ============================================================================
; Function: sub_FFF37C69
; Address:  0xFFF37C69 - 0xFFF37C81 (size=24 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
;   -> 0xFFF6AB71 (sub_FFF6AB71) [Code_Near_Call]
; ============================================================================

sub_FFF37C69:
  ; XREF IN: 0xFFF8052C(Data_Offset)
  FFF37C69  7EA6              push.l  r6
  FFF37C6B  EF16              mov.l   r1, r6
  FFF37C6D  FB12627CF3FF      mov.l   #sub_FFF37C62, r1  ; XREF OUT: 0xFFF37C62:sub_FFF37C62
  FFF37C73  39E9F8            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF37C76  EF61              mov.l   r6, r1
  FFF37C78  05F92E03          bsr.a   sub_FFF6AB71  ; XREF OUT: 0xFFF6AB71:sub_FFF6AB71
  FFF37C7C  6611              mov.l   #1, r1
  FFF37C7E  3F6601            rtsd    #4, r6-r6
