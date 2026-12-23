; ============================================================================
; Function: sub_FFF38F37
; Address:  0xFFF38F37 - 0xFFF38F47 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6B502 (sub_FFF6B502) [Code_Near_Call]
; ============================================================================

sub_FFF38F37:
  ; XREF IN: 0xFFF38FB2(Data_Offset)
  FFF38F37  7EA6              push.l  r6
  FFF38F39  EF16              mov.l   r1, r6
  FFF38F3B  05C72503          bsr.a   sub_FFF6B502  ; XREF OUT: 0xFFF6B502:sub_FFF6B502
  FFF38F3F  F86403            mov.b   #3, [r6]
  FFF38F42  6621              mov.l   #2, r1
  FFF38F44  3F6601            rtsd    #4, r6-r6
