; ============================================================================
; Function: sub_FFF3878C
; Address:  0xFFF3878C - 0xFFF3879C (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF556B8 (sub_FFF556B8) [Code_Near_Call]
; ============================================================================

sub_FFF3878C:
  ; XREF IN: 0xFFF387A1(Data_Offset)
  FFF3878C  7EA6              push.l  r6
  FFF3878E  EF16              mov.l   r1, r6
  FFF38790  0528CF01          bsr.a   sub_FFF556B8  ; XREF OUT: 0xFFF556B8:sub_FFF556B8
  FFF38794  F86403            mov.b   #3, [r6]
  FFF38797  6621              mov.l   #2, r1
  FFF38799  3F6601            rtsd    #4, r6-r6
