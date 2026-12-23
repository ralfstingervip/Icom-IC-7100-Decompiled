; ============================================================================
; Function: sub_FFF749E0
; Address:  0xFFF749E0 - 0xFFF749EB (size=11 bytes, chunks=1)
; ============================================================================

sub_FFF749E0:
  ; XREF IN: 0xFFF74CFD(Data_Offset), 0xFFF74E7F(Data_Offset)
  FFF749E0  7EA6              push.l  r6
  FFF749E2  EF36              mov.l   r3, r6
  FFF749E4  7F8F              smovf
  FFF749E6  EF61              mov.l   r6, r1
  FFF749E8  3F6601            rtsd    #4, r6-r6
