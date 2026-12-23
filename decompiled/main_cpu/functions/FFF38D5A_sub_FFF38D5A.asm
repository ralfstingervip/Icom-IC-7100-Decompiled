; ============================================================================
; Function: sub_FFF38D5A
; Address:  0xFFF38D5A - 0xFFF38D6A (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2E41D (sub_FFF2E41D) [Code_Near_Call]
; ============================================================================

sub_FFF38D5A:
  ; XREF IN: 0xFFF38D6F(Data_Offset)
  FFF38D5A  7EA6              push.l  r6
  FFF38D5C  EF16              mov.l   r1, r6
  FFF38D5E  05BF56FF          bsr.a   sub_FFF2E41D  ; XREF OUT: 0xFFF2E41D:sub_FFF2E41D
  FFF38D62  F86403            mov.b   #3, [r6]
  FFF38D65  6621              mov.l   #2, r1
  FFF38D67  3F6601            rtsd    #4, r6-r6
