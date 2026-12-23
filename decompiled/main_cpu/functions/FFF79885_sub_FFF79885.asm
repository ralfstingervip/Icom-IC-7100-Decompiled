; ============================================================================
; Function: sub_FFF79885
; Address:  0xFFF79885 - 0xFFF798F3 (size=110 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF77EA6 (sub_FFF77EA6) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF7973E (sub_FFF7973E) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF79885:
  FFF79885  6E6A              pushm   r6-r10
  FFF79887  7100E8            add     #-18h, sp, sp
  FFF7988A  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF79890  EF49              mov.l   r4, r9
  FFF79892  EF3A              mov.l   r3, r10
  FFF79894  EF26              mov.l   r2, r6
  FFF79896  EC58              mov.l   [r5], r8
  FFF79898  3969E5            bsr.w   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF7989B  711700            add     #0, r1, r7
  FFF7989E  2807              bge.b   loc_FFF798A5  ; XREF OUT: 0xFFF798A5:loc_FFF798A5
  FFF798A0  EF71              mov.l   r7, r1
  FFF798A2  3F6A0B            rtsd    #2Ch, r6-r10 ; ','
loc_FFF798A5:
  ; XREF IN: 0xFFF7989E(Code_Near_Jump)
  FFF798A5  EF02              mov.l   sp, r2
  FFF798A7  EF61              mov.l   r6, r1
  FFF798A9  39FDE5            bsr.w   sub_FFF77EA6  ; XREF OUT: 0xFFF77EA6:sub_FFF77EA6
  FFF798AC  6101              cmp     #0, r1
  FFF798AE  2142              bne.b   loc_FFF798F0  ; XREF OUT: 0xFFF798F0:loc_FFF798F0
  FFF798B0  EC81              mov.l   [r8], r1
  FFF798B2  05830C00          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF798B6  6601              mov.l   #0, r1
  FFF798B8  39B0E7            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF798BB  EC04              mov.l   18h+var_18[sp], r4
  FFF798BD  710308            add     #18h+var_10, sp, r3
  FFF798C0  A84D              mov.l   4[r4], r5
  FFF798C2  710404            add     #18h+var_14, sp, r4
  FFF798C5  ED5F0F            mov.l   3Ch[r5], r15
  FFF798C8  6602              mov.l   #0, r2
  FFF798CA  EF71              mov.l   r7, r1
  FFF798CC  7F1F              jsr     r15
  FFF798CE  AB05              mov.l   18h+arg_0[sp], r5
  FFF798D0  EF12              mov.l   r1, r2
  FFF798D2  7EA5              push.l  r5
  FFF798D4  7EA9              push.l  r9
  FFF798D6  A88B              mov.l   20h+var_14[sp], r3
  FFF798D8  710110            add     #20h+var_10, sp, r1
  FFF798DB  EFA4              mov.l   r10, r4
  FFF798DD  3961FE            bsr.w   sub_FFF7973E  ; XREF OUT: 0xFFF7973E:sub_FFF7973E
  FFF798E0  EF16              mov.l   r1, r6
  FFF798E2  6280              add     #8, sp
  FFF798E4  EC81              mov.l   [r8], r1
  FFF798E6  FD745600          min     #0, r6
  FFF798EA  05610C00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF798EE  EF61              mov.l   r6, r1
loc_FFF798F0:
  ; XREF IN: 0xFFF798AE(Code_Near_Jump)
  FFF798F0  3F6A0B            rtsd    #2Ch, r6-r10
