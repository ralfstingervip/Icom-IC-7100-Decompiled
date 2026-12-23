; ============================================================================
; Function: sub_FFF349DA
; Address:  0xFFF349DA - 0xFFF349F3 (size=25 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF11025 (sub_FFF11025) [Code_Near_Call]
; ============================================================================

sub_FFF349DA:
  ; XREF IN: 0xFFF349F3(Data_Offset)
  FFF349DA  7EA6              push.l  r6
  FFF349DC  EF16              mov.l   r1, r6
  FFF349DE  FB22BE49F3FF      mov.l   #sub_FFF349BE, r2  ; XREF OUT: 0xFFF349BE:sub_FFF349BE
  FFF349E4  75414F            mov.l   #4Fh, r1 ; 'O'
  FFF349E7  053EC6FD          bsr.a   sub_FFF11025  ; XREF OUT: 0xFFF11025:sub_FFF11025
  FFF349EB  F86401            mov.b   #1, [r6]
  FFF349EE  6641              mov.l   #4, r1
  FFF349F0  3F6601            rtsd    #4, r6-r6
