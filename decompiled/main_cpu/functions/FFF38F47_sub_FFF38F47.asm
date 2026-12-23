; ============================================================================
; Function: sub_FFF38F47
; Address:  0xFFF38F47 - 0xFFF38F57 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6B739 (sub_FFF6B739) [Code_Near_Call]
; ============================================================================

sub_FFF38F47:
  ; XREF IN: 0xFFF39080(Data_Offset)
  FFF38F47  7EA6              push.l  r6
  FFF38F49  EF16              mov.l   r1, r6
  FFF38F4B  05EE2703          bsr.a   sub_FFF6B739  ; XREF OUT: 0xFFF6B739:sub_FFF6B739
  FFF38F4F  F86403            mov.b   #3, [r6]
  FFF38F52  6621              mov.l   #2, r1
  FFF38F54  3F6601            rtsd    #4, r6-r6
