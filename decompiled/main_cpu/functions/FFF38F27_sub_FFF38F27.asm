; ============================================================================
; Function: sub_FFF38F27
; Address:  0xFFF38F27 - 0xFFF38F37 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6B52F (sub_FFF6B52F) [Code_Near_Call]
; ============================================================================

sub_FFF38F27:
  ; XREF IN: 0xFFF3903C(Data_Offset)
  FFF38F27  7EA6              push.l  r6
  FFF38F29  EF16              mov.l   r1, r6
  FFF38F2B  05042603          bsr.a   sub_FFF6B52F  ; XREF OUT: 0xFFF6B52F:sub_FFF6B52F
  FFF38F2F  F86403            mov.b   #3, [r6]
  FFF38F32  6621              mov.l   #2, r1
  FFF38F34  3F6601            rtsd    #4, r6-r6
