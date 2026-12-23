; ============================================================================
; Function: sub_FFF3461A
; Address:  0xFFF3461A - 0xFFF3462A (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF55246 (sub_FFF55246) [Code_Near_Call]
; ============================================================================

sub_FFF3461A:
  ; XREF IN: 0xFFF3462C(Data_Offset), 0xFFF387C9(Data_Offset)
  FFF3461A  7EA6              push.l  r6
  FFF3461C  EF16              mov.l   r1, r6
  FFF3461E  05280C02          bsr.a   sub_FFF55246  ; XREF OUT: 0xFFF55246:sub_FFF55246
  FFF34622  F86403            mov.b   #3, [r6]
  FFF34625  6621              mov.l   #2, r1
  FFF34627  3F6601            rtsd    #4, r6-r6
