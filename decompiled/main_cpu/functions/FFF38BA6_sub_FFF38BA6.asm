; ============================================================================
; Function: sub_FFF38BA6
; Address:  0xFFF38BA6 - 0xFFF38BB6 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF53180 (sub_FFF53180) [Code_Near_Call]
; ============================================================================

sub_FFF38BA6:
  ; XREF IN: 0xFFF38BF1(Data_Offset)
  FFF38BA6  7EA6              push.l  r6
  FFF38BA8  EF16              mov.l   r1, r6
  FFF38BAA  05D6A501          bsr.a   sub_FFF53180  ; XREF OUT: 0xFFF53180:sub_FFF53180
  FFF38BAE  F86403            mov.b   #3, [r6]
  FFF38BB1  6621              mov.l   #2, r1
  FFF38BB3  3F6601            rtsd    #4, r6-r6
