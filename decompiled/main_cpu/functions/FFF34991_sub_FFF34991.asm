; ============================================================================
; Function: sub_FFF34991
; Address:  0xFFF34991 - 0xFFF349AD (size=28 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF11039 (sub_FFF11039) [Code_Near_Call]
;   -> 0xFFF1CF2E (sub_FFF1CF2E) [Code_Near_Call]
; ============================================================================

sub_FFF34991:
  ; XREF IN: 0xFFF349AF(Data_Offset)
  FFF34991  7EA6              push.l  r6
  FFF34993  EF16              mov.l   r1, r6
  FFF34995  6611              mov.l   #1, r1
  FFF34997  053912FD          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF3499B  059EC6FD          bsr.a   sub_FFF11039  ; XREF OUT: 0xFFF11039:sub_FFF11039
  FFF3499F  6681              mov.l   #8, r1
  FFF349A1  058D85FE          bsr.a   sub_FFF1CF2E  ; XREF OUT: 0xFFF1CF2E:sub_FFF1CF2E
  FFF349A5  F86400            mov.b   #0, [r6]
  FFF349A8  6631              mov.l   #3, r1
  FFF349AA  3F6601            rtsd    #4, r6-r6
