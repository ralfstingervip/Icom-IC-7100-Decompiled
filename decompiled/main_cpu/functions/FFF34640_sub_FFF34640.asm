; ============================================================================
; Function: sub_FFF34640
; Address:  0xFFF34640 - 0xFFF34650 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF552C0 (sub_FFF552C0) [Code_Near_Call]
; ============================================================================

sub_FFF34640:
  ; XREF IN: 0xFFF34652(Data_Offset), 0xFFF387F1(Data_Offset)
  FFF34640  7EA6              push.l  r6
  FFF34642  EF16              mov.l   r1, r6
  FFF34644  057C0C02          bsr.a   sub_FFF552C0  ; XREF OUT: 0xFFF552C0:sub_FFF552C0
  FFF34648  F86403            mov.b   #3, [r6]
  FFF3464B  6621              mov.l   #2, r1
  FFF3464D  3F6601            rtsd    #4, r6-r6
