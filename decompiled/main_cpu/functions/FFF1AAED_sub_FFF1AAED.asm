; ============================================================================
; Function: sub_FFF1AAED
; Address:  0xFFF1AAED - 0xFFF1AB07 (size=26 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF07595 (sub_FFF07582) [Code_Near_Call]
;   <- 0xFFF08B28 (sub_FFF08AFC) [Code_Near_Call]
;   <- 0xFFF08F16 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF0990F (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09922 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0A21E (sub_FFF0A1FA) [Code_Near_Call]
;   <- 0xFFF0A2CA (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF0A405 (sub_FFF0A3BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AAE9 (sub_FFF1AAE9) [Code_Near_Call]
; ============================================================================

sub_FFF1AAED:
  ; XREF IN: 0xFFF07595(Code_Near_Call), 0xFFF08B28(Code_Near_Call), 0xFFF08F16(Code_Near_Call), 0xFFF0990F(Code_Near_Call), 0xFFF09922(Code_Near_Call), 0xFFF0A21E(Code_Near_Call), 0xFFF0A2CA(Code_Near_Call), 0xFFF0A405(Code_Near_Call)
  FFF1AAED  6E68              pushm   r6-r8
  FFF1AAEF  EF37              mov.l   r3, r7
  FFF1AAF1  EF26              mov.l   r2, r6
  FFF1AAF3  EF18              mov.l   r1, r8
loc_FFF1AAF5:
  ; XREF IN: 0xFFF1AB02(Code_Near_Jump)
  FFF1AAF5  FD3862            movu.b  [r6+], r2
  FFF1AAF8  EF81              mov.l   r8, r1
  FFF1AAFA  39EFFF            bsr.w   sub_FFF1AAE9  ; XREF OUT: 0xFFF1AAE9:sub_FFF1AAE9
  FFF1AAFD  6101              cmp     #0, r1
  FFF1AAFF  15                beq.s   loc_FFF1AB04  ; XREF OUT: 0xFFF1AB04:loc_FFF1AB04
  FFF1AB00  6017              sub     #1, r7
  FFF1AB02  21F3              bne.b   loc_FFF1AAF5  ; XREF OUT: 0xFFF1AAF5:loc_FFF1AAF5
loc_FFF1AB04:
  ; XREF IN: 0xFFF1AAFF(Code_Near_Jump)
  FFF1AB04  3F6803            rtsd    #0Ch, r6-r8
