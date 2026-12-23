; ============================================================================
; Function: sub_FFF34A04
; Address:  0xFFF34A04 - 0xFFF34A18 (size=20 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF11039 (sub_FFF11039) [Code_Near_Call]
;   -> 0xFFF0C1FC (sub_FFF0C1FC) [Code_Near_Call]
; ============================================================================

sub_FFF34A04:
  ; XREF IN: 0xFFF34A1A(Data_Offset)
  FFF34A04  7EA6              push.l  r6
  FFF34A06  EF16              mov.l   r1, r6
  FFF34A08  0531C6FD          bsr.a   sub_FFF11039  ; XREF OUT: 0xFFF11039:sub_FFF11039
  FFF34A0C  05F077FD          bsr.a   sub_FFF0C1FC  ; XREF OUT: 0xFFF0C1FC:sub_FFF0C1FC
  FFF34A10  F86404            mov.b   #4, [r6]
  FFF34A13  6631              mov.l   #3, r1
  FFF34A15  3F6601            rtsd    #4, r6-r6
