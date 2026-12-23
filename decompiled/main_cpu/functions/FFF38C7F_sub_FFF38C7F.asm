; ============================================================================
; Function: sub_FFF38C7F
; Address:  0xFFF38C7F - 0xFFF38C9B (size=28 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2A90F (sub_FFF2A90F) [Code_Near_Call]
; ============================================================================

sub_FFF38C7F:
  ; XREF IN: 0xFFF38CA0(Data_Offset)
  FFF38C7F  7EA6              push.l  r6
  FFF38C81  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF38C87  5C45              movu.w  [r4], r5
  FFF38C89  EF16              mov.l   r1, r6
  FFF38C8B  6215              add     #1, r5
  FFF38C8D  5B51              movu.b  r5, r1
  FFF38C8F  05801CFF          bsr.a   sub_FFF2A90F  ; XREF OUT: 0xFFF2A90F:sub_FFF2A90F
  FFF38C93  F86403            mov.b   #3, [r6]
  FFF38C96  6621              mov.l   #2, r1
  FFF38C98  3F6601            rtsd    #4, r6-r6
