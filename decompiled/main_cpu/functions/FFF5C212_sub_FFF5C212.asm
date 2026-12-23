; ============================================================================
; Function: sub_FFF5C212
; Address:  0xFFF5C212 - 0xFFF5C24B (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5B64B (sub_FFF5B624) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF56576 (sub_FFF56576) [Code_Near_Call]
;   -> 0xFFF56582 (sub_FFF56582) [Code_Near_Call]
; ============================================================================

sub_FFF5C212:
  ; XREF IN: 0xFFF5B64B(Code_Near_Call)
  FFF5C212  6E67              pushm   r6-r7
  FFF5C214  6080              sub     #8, sp
  FFF5C216  EF17              mov.l   r1, r7
  FFF5C218  EF26              mov.l   r2, r6
  FFF5C21A  EF02              mov.l   sp, r2
  FFF5C21C  710104            add     #8+var_4, sp, r1
  FFF5C21F  0557A3FF          bsr.a   sub_FFF56576  ; XREF OUT: 0xFFF56576:sub_FFF56576
  FFF5C223  B101              movu.b  8+var_4[sp], r1
  FFF5C225  5B75              movu.b  r7, r5
  FFF5C227  4751              cmp     r5, r1
  FFF5C229  2119              bne.b   loc_FFF5C242  ; XREF OUT: 0xFFF5C242:loc_FFF5C242
  FFF5C22B  5804              movu.b  8+var_8[sp], r4
  FFF5C22D  5B66              movu.b  r6, r6
  FFF5C22F  4764              cmp     r6, r4
  FFF5C231  19                bne.s   loc_FFF5C23A  ; XREF OUT: 0xFFF5C23A:loc_FFF5C23A
  FFF5C232  7541FF            mov.l   #-1, r1
  FFF5C235  8101              mov.b   r1, 8+var_4[sp]
  FFF5C237  C301              mov.b   r1, 8+var_8[sp]
  FFF5C239  09                bra.s   loc_FFF5C242  ; XREF OUT: 0xFFF5C242:loc_FFF5C242
loc_FFF5C23A:
  ; XREF IN: 0xFFF5C231(Code_Near_Jump)
  FFF5C23A  4746              cmp     r4, r6
  FFF5C23C  2806              bge.b   loc_FFF5C242  ; XREF OUT: 0xFFF5C242:loc_FFF5C242
  FFF5C23E  6014              sub     #1, r4
  FFF5C240  C304              mov.b   r4, 8+var_8[sp]
loc_FFF5C242:
  ; XREF IN: 0xFFF5C229(Code_Near_Jump), 0xFFF5C239(Code_Near_Jump), 0xFFF5C23C(Code_Near_Jump)
  FFF5C242  5802              movu.b  8+var_8[sp], r2
  FFF5C244  053EA3FF          bsr.a   sub_FFF56582  ; XREF OUT: 0xFFF56582:sub_FFF56582
  FFF5C248  3F6704            rtsd    #10h, r6-r7
