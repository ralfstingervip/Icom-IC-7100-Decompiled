; ============================================================================
; Function: sub_FFF5772B
; Address:  0xFFF5772B - 0xFFF57772 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D2A7 (sub_FFF4D2A5) [Code_Near_Jump]
; Callees (6):
;   -> 0xFFF57451 (sub_FFF57451) [Code_Near_Call]
;   -> 0xFFF5AE91 (sub_FFF5AE91) [Code_Near_Call]
;   -> 0xFFF5745D (sub_FFF5745D) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF57411 (sub_FFF57411) [Code_Near_Call]
;   -> 0xFFF57469 (sub_FFF57469) [Code_Near_Call]
; ============================================================================

sub_FFF5772B:
  ; XREF IN: 0xFFF4D2A7(Code_Near_Jump)
  FFF5772B  6E67              pushm   r6-r7
  FFF5772D  EF17              mov.l   r1, r7
  FFF5772F  3922FD            bsr.w   sub_FFF57451  ; XREF OUT: 0xFFF57451:sub_FFF57451
  FFF57732  EF16              mov.l   r1, r6
  FFF57734  6601              mov.l   #0, r1
  FFF57736  5B77              movu.b  r7, r7
  FFF57738  05593700          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
  FFF5773C  4767              cmp     r6, r7
  FFF5773E  2019              beq.b   loc_FFF57757  ; XREF OUT: 0xFFF57757:loc_FFF57757
  FFF57740  6101              cmp     #0, r1
  FFF57742  2015              beq.b   loc_FFF57757  ; XREF OUT: 0xFFF57757:loc_FFF57757
  FFF57744  6211              add     #1, r1
  FFF57746  4716              cmp     r1, r6
  FFF57748  280F              bge.b   loc_FFF57757  ; XREF OUT: 0xFFF57757:loc_FFF57757
  FFF5774A  4767              cmp     r6, r7
  FFF5774C  2823              bge.b   loc_FFF5776F  ; XREF OUT: 0xFFF5776F:loc_FFF5776F
  FFF5774E  6016              sub     #1, r6
  FFF57750  5B61              movu.b  r6, r1
  FFF57752  390BFD            bsr.w   sub_FFF5745D  ; XREF OUT: 0xFFF5745D:sub_FFF5745D
  FFF57755  2E1A              bra.b   loc_FFF5776F  ; XREF OUT: 0xFFF5776F:loc_FFF5776F
loc_FFF57757:
  ; XREF IN: 0xFFF5773E(Code_Near_Jump), 0xFFF57742(Code_Near_Jump), 0xFFF57748(Code_Near_Jump)
  FFF57757  7541FF            mov.l   #-1, r1
  FFF5775A  3903FD            bsr.w   sub_FFF5745D  ; XREF OUT: 0xFFF5745D:sub_FFF5745D
  FFF5775D  39A8FC            bsr.w   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF57760  6121              cmp     #2, r1
  FFF57762  210D              bne.b   loc_FFF5776F  ; XREF OUT: 0xFFF5776F:loc_FFF5776F
  FFF57764  6601              mov.l   #0, r1
  FFF57766  39ABFC            bsr.w   sub_FFF57411  ; XREF OUT: 0xFFF57411:sub_FFF57411
  FFF57769  3900FD            bsr.w   sub_FFF57469  ; XREF OUT: 0xFFF57469:sub_FFF57469
  FFF5776C  3F6702            rtsd    #8, r6-r7
loc_FFF5776F:
  ; XREF IN: 0xFFF5774C(Code_Near_Jump), 0xFFF57755(Code_Near_Jump), 0xFFF57762(Code_Near_Jump)
  FFF5776F  3F6702            rtsd    #8, r6-r7
