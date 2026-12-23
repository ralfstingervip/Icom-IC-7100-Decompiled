; ============================================================================
; Function: sub_FFF349BE
; Address:  0xFFF349BE - 0xFFF349DA (size=28 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF11039 (sub_FFF11039) [Code_Near_Call]
;   -> 0xFFF1CF2E (sub_FFF1CF2E) [Code_Near_Call]
; ============================================================================

sub_FFF349BE:
  ; XREF IN: 0xFFF349DE(Data_Offset)
  FFF349BE  7EA6              push.l  r6
  FFF349C0  EF16              mov.l   r1, r6
  FFF349C2  6611              mov.l   #1, r1
  FFF349C4  050C12FD          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF349C8  0571C6FD          bsr.a   sub_FFF11039  ; XREF OUT: 0xFFF11039:sub_FFF11039
  FFF349CC  6631              mov.l   #3, r1
  FFF349CE  056085FE          bsr.a   sub_FFF1CF2E  ; XREF OUT: 0xFFF1CF2E:sub_FFF1CF2E
  FFF349D2  F86400            mov.b   #0, [r6]
  FFF349D5  6631              mov.l   #3, r1
  FFF349D7  3F6601            rtsd    #4, r6-r6
