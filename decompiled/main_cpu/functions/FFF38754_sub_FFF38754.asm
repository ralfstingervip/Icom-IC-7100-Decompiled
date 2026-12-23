; ============================================================================
; Function: sub_FFF38754
; Address:  0xFFF38754 - 0xFFF38764 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5566A (sub_FFF5566A) [Code_Near_Call]
; ============================================================================

sub_FFF38754:
  ; XREF IN: 0xFFF38769(Data_Offset)
  FFF38754  7EA6              push.l  r6
  FFF38756  EF16              mov.l   r1, r6
  FFF38758  0512CF01          bsr.a   sub_FFF5566A  ; XREF OUT: 0xFFF5566A:sub_FFF5566A
  FFF3875C  F86403            mov.b   #3, [r6]
  FFF3875F  6621              mov.l   #2, r1
  FFF38761  3F6601            rtsd    #4, r6-r6
