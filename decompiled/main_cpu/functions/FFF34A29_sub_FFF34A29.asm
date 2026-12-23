; ============================================================================
; Function: sub_FFF34A29
; Address:  0xFFF34A29 - 0xFFF34A3D (size=20 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF11039 (sub_FFF11039) [Code_Near_Call]
;   -> 0xFFF0C1E9 (sub_FFF0C1E9) [Code_Near_Call]
; ============================================================================

sub_FFF34A29:
  ; XREF IN: 0xFFF34A3F(Data_Offset)
  FFF34A29  7EA6              push.l  r6
  FFF34A2B  EF16              mov.l   r1, r6
  FFF34A2D  050CC6FD          bsr.a   sub_FFF11039  ; XREF OUT: 0xFFF11039:sub_FFF11039
  FFF34A31  05B877FD          bsr.a   sub_FFF0C1E9  ; XREF OUT: 0xFFF0C1E9:sub_FFF0C1E9
  FFF34A35  F86404            mov.b   #4, [r6]
  FFF34A38  6631              mov.l   #3, r1
  FFF34A3A  3F6601            rtsd    #4, r6-r6
