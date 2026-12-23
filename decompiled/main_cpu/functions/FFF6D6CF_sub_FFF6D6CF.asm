; ============================================================================
; Function: sub_FFF6D6CF
; Address:  0xFFF6D6CF - 0xFFF6D753 (size=132 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF6D1FC (sub_FFF6D174) [Code_Near_Call]
;   <- 0xFFF6D225 (sub_FFF6D174) [Code_Near_Call]
;   <- 0xFFF6D3A2 (sub_FFF6D38E) [Code_Near_Call]
;   <- 0xFFF6D6B1 (sub_FFF6D59D) [Code_Near_Call]
;   <- 0xFFF6D7AB (sub_FFF6D77F) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF6E387 (sub_FFF6E387) [Code_Near_Call]
;   -> 0xFFF6E3A3 (sub_FFF6E3A3) [Code_Near_Call]
;   -> 0xFFF6DE57 (sub_FFF6DE57) [Code_Near_Call]
;   -> 0xFFF6D753 (sub_FFF6D753) [Code_Near_Call]
;   -> 0xFFF6DDD7 (sub_FFF6DDD7) [Code_Near_Call]
; ============================================================================

sub_FFF6D6CF:
  ; XREF IN: 0xFFF6D1FC(Code_Near_Call), 0xFFF6D225(Code_Near_Call), 0xFFF6D3A2(Code_Near_Call), 0xFFF6D6B1(Code_Near_Call), 0xFFF6D7AB(Code_Near_Call)
  FFF6D6CF  6E67              pushm   r6-r7
  FFF6D6D1  FB425C260000      mov.l   #byte_265C, r4  ; XREF OUT: 0x0000265C:byte_265C
  FFF6D6D7  EC45              mov.l   [r4], r5
  FFF6D6D9  EF17              mov.l   r1, r7
  FFF6D6DB  6606              mov.l   #0, r6
  FFF6D6DD  7505FF            cmp     #-1, r5
  FFF6D6E0  200E              beq.b   loc_FFF6D6EE  ; XREF OUT: 0xFFF6D6EE:loc_FFF6D6EE
  FFF6D6E2  FB125C260000      mov.l   #byte_265C, r1  ; XREF OUT: 0x0000265C:byte_265C
  FFF6D6E8  6602              mov.l   #0, r2
  FFF6D6EA  059D0C00          bsr.a   sub_FFF6E387  ; XREF OUT: 0xFFF6E387:sub_FFF6E387
loc_FFF6D6EE:
  ; XREF IN: 0xFFF6D6E0(Code_Near_Jump)
  FFF6D6EE  FB42E0250000      mov.l   #byte_25E0, r4  ; XREF OUT: 0x000025E0:byte_25E0
  FFF6D6F4  AB45              mov.l   30h[r4], r5
  FFF6D6F6  6105              cmp     #0, r5
  FFF6D6F8  2910              blt.b   loc_FFF6D708  ; XREF OUT: 0xFFF6D708:loc_FFF6D708
  FFF6D6FA  F9442C02          mov.b   #2, 2Ch[r4]
  FFF6D6FE  FB12E0250000      mov.l   #byte_25E0, r1  ; XREF OUT: 0x000025E0:byte_25E0
  FFF6D704  059F0C00          bsr.a   sub_FFF6E3A3  ; XREF OUT: 0xFFF6E3A3:sub_FFF6E3A3
loc_FFF6D708:
  ; XREF IN: 0xFFF6D6F8(Code_Near_Jump)
  FFF6D708  FB5268250000      mov.l   #byte_2568, r5  ; XREF OUT: 0x00002568:byte_2568
  FFF6D70E  F457              btst    #7, [r5].b
  FFF6D710  2036              beq.b   loc_FFF6D746  ; XREF OUT: 0xFFF6D746:loc_FFF6D746
  FFF6D712  F05F              bclr    #7, [r5].b
  FFF6D714  FB4268250000      mov.l   #byte_2568, r4  ; XREF OUT: 0x00002568:byte_2568
  FFF6D71A  AAC1              mov.l   28h[r4], r1
  FFF6D71C  053B0700          bsr.a   sub_FFF6DE57  ; XREF OUT: 0xFFF6DE57:sub_FFF6DE57
  FFF6D720  FB4268250000      mov.l   #byte_2568, r4  ; XREF OUT: 0x00002568:byte_2568
  FFF6D726  F9460AFF          mov.l   #-1, 28h[r4]
  FFF6D72A  6101              cmp     #0, r1
  FFF6D72C  2011              beq.b   loc_FFF6D73D  ; XREF OUT: 0xFFF6D73D:loc_FFF6D73D
  FFF6D72E  FB42B6200100      mov.l   #byte_120B6, r4  ; XREF OUT: 0x000120B6:byte_120B6
  FFF6D734  C347              mov.b   r7, [r4]
  FFF6D736  391D00            bsr.w   sub_FFF6D753  ; XREF OUT: 0xFFF6D753:sub_FFF6D753
  FFF6D739  EF16              mov.l   r1, r6
  FFF6D73B  2E13              bra.b   loc_FFF6D74E  ; XREF OUT: 0xFFF6D74E:loc_FFF6D74E
loc_FFF6D73D:
  ; XREF IN: 0xFFF6D72C(Code_Near_Jump)
  FFF6D73D  059A0600          bsr.a   sub_FFF6DDD7  ; XREF OUT: 0xFFF6DDD7:sub_FFF6DDD7
  FFF6D741  6101              cmp     #0, r1
  FFF6D743  1B                bne.s   loc_FFF6D746  ; XREF OUT: 0xFFF6D746:loc_FFF6D746
  FFF6D744  6616              mov.l   #1, r6
loc_FFF6D746:
  ; XREF IN: 0xFFF6D710(Code_Near_Jump), 0xFFF6D743(Code_Near_Jump)
  FFF6D746  FB42B6200100      mov.l   #byte_120B6, r4  ; XREF OUT: 0x000120B6:byte_120B6
  FFF6D74C  C347              mov.b   r7, [r4]
loc_FFF6D74E:
  ; XREF IN: 0xFFF6D73B(Code_Near_Jump)
  FFF6D74E  EF61              mov.l   r6, r1
  FFF6D750  3F6702            rtsd    #8, r6-r7
