; ============================================================================
; Function: sub_FFF2B05E
; Address:  0xFFF2B05E - 0xFFF2B06D (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2B044 (sub_FFF2B044) [Code_Near_Call]
; ============================================================================

sub_FFF2B05E:
  ; XREF IN: 0xFFF23487(Data_Offset), 0xFFF38C5B(Data_Offset)
  FFF2B05E  7EA6              push.l  r6
  FFF2B060  EF16              mov.l   r1, r6
  FFF2B062  39E2FF            bsr.w   sub_FFF2B044  ; XREF OUT: 0xFFF2B044:sub_FFF2B044
  FFF2B065  F86403            mov.b   #3, [r6]
  FFF2B068  6621              mov.l   #2, r1
  FFF2B06A  3F6601            rtsd    #4, r6-r6
