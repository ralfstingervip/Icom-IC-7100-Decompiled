; ============================================================================
; Function: sub_FFF299C5
; Address:  0xFFF299C5 - 0xFFF299ED (size=40 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF07AD2 (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF0ACDC (sub_FFF0ACC8) [Code_Near_Call]
;   <- 0xFFF2AEFD (sub_FFF2AEF1) [Code_Near_Call]
;   <- 0xFFF2AF22 (sub_FFF2AF18) [Code_Near_Call]
;   <- 0xFFF2B0D2 (sub_FFF2B094) [Code_Near_Call]
;   <- 0xFFF2B1F5 (sub_FFF2B1CD) [Code_Near_Call]
;   <- 0xFFF2B26A (sub_FFF2B25E) [Code_Near_Call]
;   <- 0xFFF3FA96 (sub_FFF3F9EA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29996 (sub_FFF29996) [Code_Near_Call]
; ============================================================================

sub_FFF299C5:
  ; XREF IN: 0xFFF07AD2(Code_Near_Call), 0xFFF0ACDC(Code_Near_Call), 0xFFF2AEFD(Code_Near_Call), 0xFFF2AF22(Code_Near_Call), 0xFFF2B0D2(Code_Near_Call), 0xFFF2B1F5(Code_Near_Call), 0xFFF2B26A(Code_Near_Call), 0xFFF3FA96(Code_Near_Call)
  FFF299C5  6E67              pushm   r6-r7
  FFF299C7  FB2208C1F9FF      mov.l   #unk_FFF9C108, r2  ; XREF OUT: 0xFFF9C108:unk_FFF9C108
  FFF299CD  754359            mov.l   #59h, r3 ; 'Y'
  FFF299D0  EF16              mov.l   r1, r6
  FFF299D2  7F8F              smovf
  FFF299D4  716701            add     #1, r6, r7
  FFF299D7  EC71              mov.l   [r7], r1
  FFF299D9  39BDFF            bsr.w   sub_FFF29996  ; XREF OUT: 0xFFF29996:sub_FFF29996
  FFF299DC  EC14              mov.l   [r1], r4
  FFF299DE  068474            cmp     [r7].l, r4
  FFF299E1  2509              bleu.b  loc_FFF299EA  ; XREF OUT: 0xFFF299EA:loc_FFF299EA
  FFF299E3  716525            add     #25h, r6, r5 ; '%'
  FFF299E6  E354              mov.l   r4, [r5]
  FFF299E8  E374              mov.l   r4, [r7]
loc_FFF299EA:
  ; XREF IN: 0xFFF299E1(Code_Near_Jump)
  FFF299EA  3F6702            rtsd    #8, r6-r7
