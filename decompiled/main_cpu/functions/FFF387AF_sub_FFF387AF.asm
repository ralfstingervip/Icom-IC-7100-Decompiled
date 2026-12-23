; ============================================================================
; Function: sub_FFF387AF
; Address:  0xFFF387AF - 0xFFF387C4 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF387AF:
  ; XREF IN: 0xFFF8091C(Data_Offset)
  FFF387AF  7EA6              push.l  r6
  FFF387B1  EF16              mov.l   r1, r6
  FFF387B3  FB129C87F3FF      mov.l   #sub_FFF3879C, r1  ; XREF OUT: 0xFFF3879C:sub_FFF3879C
  FFF387B9  39A3ED            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF387BC  F86401            mov.b   #1, [r6]
  FFF387BF  6611              mov.l   #1, r1
  FFF387C1  3F6601            rtsd    #4, r6-r6
