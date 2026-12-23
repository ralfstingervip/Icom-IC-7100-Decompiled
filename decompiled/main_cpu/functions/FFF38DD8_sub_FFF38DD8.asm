; ============================================================================
; Function: sub_FFF38DD8
; Address:  0xFFF38DD8 - 0xFFF38DF2 (size=26 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2C74E (sub_FFF2C74E) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38DD8:
  ; XREF IN: 0xFFF8133C(Data_Offset)
  FFF38DD8  7EA6              push.l  r6
  FFF38DDA  EF16              mov.l   r1, r6
  FFF38DDC  6601              mov.l   #0, r1
  FFF38DDE  057039FF          bsr.a   sub_FFF2C74E  ; XREF OUT: 0xFFF2C74E:sub_FFF2C74E
  FFF38DE2  C361              mov.b   r1, [r6]
  FFF38DE4  FB12CF8DF3FF      mov.l   #sub_FFF38DCF, r1  ; XREF OUT: 0xFFF38DCF:sub_FFF38DCF
  FFF38DEA  3972E7            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38DED  6611              mov.l   #1, r1
  FFF38DEF  3F6601            rtsd    #4, r6-r6
