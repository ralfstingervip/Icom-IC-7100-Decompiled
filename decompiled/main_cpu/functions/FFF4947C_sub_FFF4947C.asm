; ============================================================================
; Function: sub_FFF4947C
; Address:  0xFFF4947C - 0xFFF494F2 (size=118 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF496DD (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF496F1 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49706 (sub_FFF4957B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF493EC (sub_FFF493EC) [Code_Near_Call]
;   -> 0xFFF493D6 (sub_FFF493D6) [Code_Near_Call]
; ============================================================================

sub_FFF4947C:
  ; XREF IN: 0xFFF496DD(Code_Near_Call), 0xFFF496F1(Code_Near_Call), 0xFFF49706(Code_Near_Call)
  FFF4947C  6E6C              pushm   r6-r12
  FFF4947E  7100F0            add     #-10h, sp, sp
  FFF49481  EF4C              mov.l   r4, r12
  FFF49483  EF3B              mov.l   r3, r11
  FFF49485  EF29              mov.l   r2, r9
  FFF49487  EF18              mov.l   r1, r8
  FFF49489  3963FF            bsr.w   sub_FFF493EC  ; XREF OUT: 0xFFF493EC:sub_FFF493EC
  FFF4948C  EF17              mov.l   r1, r7
  FFF4948E  E301              mov.l   r1, 10h+var_10[sp]
  FFF49490  EF91              mov.l   r9, r1
  FFF49492  395AFF            bsr.w   sub_FFF493EC  ; XREF OUT: 0xFFF493EC:sub_FFF493EC
  FFF49495  EF16              mov.l   r1, r6
  FFF49497  A009              mov.l   r1, 10h+var_C[sp]
  FFF49499  EF81              mov.l   r8, r1
  FFF4949B  393BFF            bsr.w   sub_FFF493D6  ; XREF OUT: 0xFFF493D6:sub_FFF493D6
  FFF4949E  A081              mov.l   r1, 10h+var_8[sp]
  FFF494A0  EF91              mov.l   r9, r1
  FFF494A2  3934FF            bsr.w   sub_FFF493D6  ; XREF OUT: 0xFFF493D6:sub_FFF493D6
  FFF494A5  661A              mov.l   #1, r10
  FFF494A7  A089              mov.l   r1, 10h+var_4[sp]
  FFF494A9  4767              cmp     r6, r7
  FFF494AB  2512              bleu.b  loc_FFF494BD  ; XREF OUT: 0xFFF494BD:loc_FFF494BD
  FFF494AD  4367              sub     r6, r7
  FFF494AF  6117              cmp     #1, r7
  FFF494B1  243C              bgtu.b  loc_FFF494ED  ; XREF OUT: 0xFFF494ED:loc_FFF494ED
  FFF494B3  7015005C2605      add     #5265C00h, r1, r5
  FFF494B9  A08D              mov.l   r5, 10h+var_4[sp]
  FFF494BB  2E16              bra.b   loc_FFF494D1  ; XREF OUT: 0xFFF494D1:loc_FFF494D1
loc_FFF494BD:
  ; XREF IN: 0xFFF494AB(Code_Near_Jump)
  FFF494BD  4767              cmp     r6, r7
  FFF494BF  2212              bgeu.b  loc_FFF494D1  ; XREF OUT: 0xFFF494D1:loc_FFF494D1
  FFF494C1  4376              sub     r7, r6
  FFF494C3  6116              cmp     #1, r6
  FFF494C5  2428              bgtu.b  loc_FFF494ED  ; XREF OUT: 0xFFF494ED:loc_FFF494ED
  FFF494C7  A885              mov.l   10h+var_8[sp], r5
  FFF494C9  7055005C2605      add     #5265C00h, r5, r5
  FFF494CF  A085              mov.l   r5, 10h+var_8[sp]
loc_FFF494D1:
  ; XREF IN: 0xFFF494BB(Code_Near_Jump), 0xFFF494BF(Code_Near_Jump)
  FFF494D1  A88D              mov.l   10h+var_4[sp], r5
  FFF494D3  A884              mov.l   10h+var_8[sp], r4
  FFF494D5  4754              cmp     r5, r4
  FFF494D7  250A              bleu.b  loc_FFF494E1  ; XREF OUT: 0xFFF494E1:loc_FFF494E1
  FFF494D9  4354              sub     r5, r4
  FFF494DB  47B4              cmp     r11, r4
  FFF494DD  2210              bgeu.b  loc_FFF494ED  ; XREF OUT: 0xFFF494ED:loc_FFF494ED
  FFF494DF  2E0C              bra.b   loc_FFF494EB  ; XREF OUT: 0xFFF494EB:loc_FFF494EB
loc_FFF494E1:
  ; XREF IN: 0xFFF494D7(Code_Near_Jump)
  FFF494E1  4754              cmp     r5, r4
  FFF494E3  2208              bgeu.b  loc_FFF494EB  ; XREF OUT: 0xFFF494EB:loc_FFF494EB
  FFF494E5  4345              sub     r4, r5
  FFF494E7  47C5              cmp     r12, r5
  FFF494E9  2204              bgeu.b  loc_FFF494ED  ; XREF OUT: 0xFFF494ED:loc_FFF494ED
loc_FFF494EB:
  ; XREF IN: 0xFFF494DF(Code_Near_Jump), 0xFFF494E3(Code_Near_Jump)
  FFF494EB  660A              mov.l   #0, r10
loc_FFF494ED:
  ; XREF IN: 0xFFF494B1(Code_Near_Jump), 0xFFF494C5(Code_Near_Jump), 0xFFF494DD(Code_Near_Jump), 0xFFF494E9(Code_Near_Jump)
  FFF494ED  EFA1              mov.l   r10, r1
  FFF494EF  3F6C0B            rtsd    #2Ch, r6-r12
