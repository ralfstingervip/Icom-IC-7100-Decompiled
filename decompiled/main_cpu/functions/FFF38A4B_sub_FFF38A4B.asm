; ============================================================================
; Function: sub_FFF38A4B
; Address:  0xFFF38A4B - 0xFFF38A5B (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF50E1C (sub_FFF50E1C) [Code_Near_Call]
; ============================================================================

sub_FFF38A4B:
  ; XREF IN: 0xFFF38A5D(Data_Offset)
  FFF38A4B  7EA6              push.l  r6
  FFF38A4D  EF16              mov.l   r1, r6
  FFF38A4F  05CD8301          bsr.a   sub_FFF50E1C  ; XREF OUT: 0xFFF50E1C:sub_FFF50E1C
  FFF38A53  F86403            mov.b   #3, [r6]
  FFF38A56  6621              mov.l   #2, r1
  FFF38A58  3F6601            rtsd    #4, r6-r6
