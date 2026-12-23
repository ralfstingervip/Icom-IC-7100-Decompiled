; ============================================================================
; Function: sub_FFF28039
; Address:  0xFFF28039 - 0xFFF28053 (size=26 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF11D0B (sub_FFF11C5D) [Code_Near_Call]
;   <- 0xFFF1211C (sub_FFF1208F) [Code_Near_Call]
;   <- 0xFFF121C6 (sub_FFF12159) [Code_Near_Call]
;   <- 0xFFF1225B (sub_FFF121E0) [Code_Near_Call]
; ============================================================================

sub_FFF28039:
  ; XREF IN: 0xFFF11D0B(Code_Near_Call), 0xFFF1211C(Code_Near_Call), 0xFFF121C6(Code_Near_Call), 0xFFF1225B(Code_Near_Call)
  FFF28039  6E67              pushm   r6-r7
  FFF2803B  EF16              mov.l   r1, r6
  FFF2803D  754528            mov.l   #28h, r5 ; '('
  FFF28040  FD2065            mov.b   r5, [r6+]
  FFF28043  5B37              movu.b  r3, r7
  FFF28045  EF61              mov.l   r6, r1
  FFF28047  EF73              mov.l   r7, r3
  FFF28049  7F8F              smovf
  FFF2804B  4B76              add     r7, r6
  FFF2804D  F86429            mov.b   #29h, [r6] ; ')'
  FFF28050  3F6702            rtsd    #8, r6-r7
