; ============================================================================
; Function: sub_FFF57629
; Address:  0xFFF57629 - 0xFFF5763B (size=18 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4D6FD (sub_FFF4D6DB) [Code_Near_Call]
;   <- 0xFFF4D73A (sub_FFF4D72C) [Code_Near_Call]
;   <- 0xFFF4D773 (sub_FFF4D765) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF575B1 (sub_FFF575B1) [Code_Near_Call]
; ============================================================================

sub_FFF57629:
  ; XREF IN: 0xFFF4D6FD(Code_Near_Call), 0xFFF4D73A(Code_Near_Call), 0xFFF4D773(Code_Near_Call)
  FFF57629  7EA6              push.l  r6
  FFF5762B  39DAFD            bsr.w   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF5762E  EF16              mov.l   r1, r6
  FFF57630  3981FF            bsr.w   sub_FFF575B1  ; XREF OUT: 0xFFF575B1:sub_FFF575B1
  FFF57633  4761              cmp     r6, r1
  FFF57635  FCDB11            scne.l  r1
  FFF57638  3F6601            rtsd    #4, r6-r6
