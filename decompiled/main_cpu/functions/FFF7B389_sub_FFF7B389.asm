; ============================================================================
; Function: sub_FFF7B389
; Address:  0xFFF7B389 - 0xFFF7B493 (size=266 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF1B0C4 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B0DC (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B0F4 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF542C4 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF542DC (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF542F4 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF7B375 (sub_FFF7B349) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF7B349 (sub_FFF7B349) [Code_Near_Call]
;   -> 0xFFF7BBF0 (sub_FFF7BBF0) [Code_Near_Call]
;   -> 0xFFF7B729 (sub_FFF7B729) [Code_Near_Call]
;   -> 0xFFF7BCD4 (sub_FFF7BCD1) [Code_Near_Call]
;   -> 0xFFF7BC64 (sub_FFF7BC64) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7B834 (sub_FFF7B834) [Code_Near_Call]
;   -> 0xFFF7C462 (sub_FFF7C462) [Code_Near_Call]
;   -> 0xFFF7C53E (sub_FFF7C53E) [Code_Near_Call]
;   -> 0xFFF7C549 (sub_FFF7C549) [Code_Near_Call]
; ============================================================================

sub_FFF7B389:
  ; XREF IN: 0xFFF1B0C4(Code_Near_Call), 0xFFF1B0DC(Code_Near_Call), 0xFFF1B0F4(Code_Near_Call), 0xFFF542C4(Code_Near_Call), 0xFFF542DC(Code_Near_Call), 0xFFF542F4(Code_Near_Call), 0xFFF7B375(Code_Near_Call)
  FFF7B389  6E6B              pushm   r6-r11
  FFF7B38B  7100E8            add     #-18h, sp, sp
  FFF7B38E  E302              mov.l   r2, 18h+var_18[sp]
  FFF7B390  A009              mov.l   r1, 18h+var_14[sp]
  FFF7B392  EC05              mov.l   18h+var_18[sp], r5
  FFF7B394  74250000F07F      and     #7FF00000h, r5
  FFF7B39A  74050000D041      cmp     #41D00000h, r5
  FFF7B3A0  230C              bltu.b  loc_FFF7B3AC  ; XREF OUT: 0xFFF7B3AC:loc_FFF7B3AC
  FFF7B3A2  EC02              mov.l   18h+var_18[sp], r2
  FFF7B3A4  A809              mov.l   18h+var_14[sp], r1
  FFF7B3A6  39A3FF            bsr.w   sub_FFF7B349  ; XREF OUT: 0xFFF7B349:sub_FFF7B349
  FFF7B3A9  38E300            bra.w   loc_FFF7B48C  ; XREF OUT: 0xFFF7B48C:loc_FFF7B48C
loc_FFF7B3AC:
  ; XREF IN: 0xFFF7B3A0(Code_Near_Jump)
  FFF7B3AC  EC02              mov.l   18h+var_18[sp], r2
  FFF7B3AE  A809              mov.l   18h+var_14[sp], r1
  FFF7B3B0  6603              mov.l   #0, r3
  FFF7B3B2  FB92B880F8FF      mov.l   #unk_FFF880B8, r9  ; XREF OUT: 0xFFF880B8:unk_FFF880B8
  FFF7B3B8  EF34              mov.l   r3, r4
  FFF7B3BA  E49002            mov.l   [r9], 18h+var_10[sp]
  FFF7B3BD  E5900103          mov.l   4[r9], 18h+var_C[sp]
  FFF7B3C1  052F0800          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7B3C5  6289              add     #8, r9
  FFF7B3C7  6101              cmp     #0, r1
  FFF7B3C9  2020              beq.b   loc_FFF7B3E9  ; XREF OUT: 0xFFF7B3E9:loc_FFF7B3E9
  FFF7B3CB  EC02              mov.l   18h+var_18[sp], r2
  FFF7B3CD  A809              mov.l   18h+var_14[sp], r1
  FFF7B3CF  A884              mov.l   18h+var_10[sp], r4
  FFF7B3D1  A88B              mov.l   18h+var_C[sp], r3
  FFF7B3D3  FD70D200000080    xor     #80000000h, r2
  FFF7B3DA  054F0300          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B3DE  05F60800          bsr.a   loc_FFF7BCD4  ; XREF OUT: 0xFFF7BCD4:loc_FFF7BCD4
  FFF7B3E2  FB66FF            mov.l   #-1, r6
  FFF7B3E5  4316              sub     r1, r6
  FFF7B3E7  2E14              bra.b   loc_FFF7B3FB  ; XREF OUT: 0xFFF7B3FB:loc_FFF7B3FB
loc_FFF7B3E9:
  ; XREF IN: 0xFFF7B3C9(Code_Near_Jump)
  FFF7B3E9  EC02              mov.l   18h+var_18[sp], r2
  FFF7B3EB  A809              mov.l   18h+var_14[sp], r1
  FFF7B3ED  A884              mov.l   18h+var_10[sp], r4
  FFF7B3EF  A88B              mov.l   18h+var_C[sp], r3
  FFF7B3F1  05380300          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B3F5  05DF0800          bsr.a   loc_FFF7BCD4  ; XREF OUT: 0xFFF7BCD4:loc_FFF7BCD4
  FFF7B3F9  EF16              mov.l   r1, r6
loc_FFF7B3FB:
  ; XREF IN: 0xFFF7B3E7(Code_Near_Jump)
  FFF7B3FB  E49004            mov.l   [r9], 18h+var_8[sp]
  FFF7B3FE  E5900105          mov.l   4[r9], 18h+var_4[sp]
  FFF7B402  7C06              btst    #0, r6
  FFF7B404  13                beq.s   loc_FFF7B407  ; XREF OUT: 0xFFF7B407:loc_FFF7B407
  FFF7B405  6216              add     #1, r6
loc_FFF7B407:
  ; XREF IN: 0xFFF7B404(Code_Near_Jump)
  FFF7B407  EF61              mov.l   r6, r1
  FFF7B409  055B0800          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF7B40D  EF2B              mov.l   r2, r11
  FFF7B40F  EF1A              mov.l   r1, r10
  FFF7B411  A902              mov.l   18h+var_8[sp], r2
  FFF7B413  A909              mov.l   18h+var_4[sp], r1
  FFF7B415  EC08              mov.l   18h+var_18[sp], r8
  FFF7B417  A80F              mov.l   18h+var_14[sp], r7
  FFF7B419  EFB4              mov.l   r11, r4
  FFF7B41B  EFA3              mov.l   r10, r3
  FFF7B41D  053C0900          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7B421  EF13              mov.l   r1, r3
  FFF7B423  EF24              mov.l   r2, r4
  FFF7B425  EF82              mov.l   r8, r2
  FFF7B427  EF71              mov.l   r7, r1
  FFF7B429  050B0400          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B42D  EF17              mov.l   r1, r7
  FFF7B42F  EF28              mov.l   r2, r8
  FFF7B431  ED9202            mov.l   8[r9], r2
  FFF7B434  ED9103            mov.l   0Ch[r9], r1
  FFF7B437  EFB4              mov.l   r11, r4
  FFF7B439  EFA3              mov.l   r10, r3
  FFF7B43B  051E0900          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7B43F  EF13              mov.l   r1, r3
  FFF7B441  EF24              mov.l   r2, r4
  FFF7B443  EF82              mov.l   r8, r2
  FFF7B445  EF71              mov.l   r7, r1
  FFF7B447  05ED0300          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B44B  6476              and     #7, r6
  FFF7B44D  E302              mov.l   r2, 18h+var_18[sp]
  FFF7B44F  A009              mov.l   r1, 18h+var_14[sp]
  FFF7B451  FDA165            shar    #1, r6, r5
  FFF7B454  2010              beq.b   loc_FFF7B464  ; XREF OUT: 0xFFF7B464:loc_FFF7B464
  FFF7B456  6115              cmp     #1, r5
  FFF7B458  2016              beq.b   loc_FFF7B46E  ; XREF OUT: 0xFFF7B46E:loc_FFF7B46E
  FFF7B45A  6125              cmp     #2, r5
  FFF7B45C  201F              beq.b   loc_FFF7B47B  ; XREF OUT: 0xFFF7B47B:loc_FFF7B47B
  FFF7B45E  6135              cmp     #3, r5
  FFF7B460  2024              beq.b   loc_FFF7B484  ; XREF OUT: 0xFFF7B484:loc_FFF7B484
  FFF7B462  2E2C              bra.b   loc_FFF7B48E  ; XREF OUT: 0xFFF7B48E:loc_FFF7B48E
loc_FFF7B464:
  ; XREF IN: 0xFFF7B454(Code_Near_Jump)
  FFF7B464  EC02              mov.l   18h+var_18[sp], r2
  FFF7B466  A809              mov.l   18h+var_14[sp], r1
  FFF7B468  05FA0F00          bsr.a   sub_FFF7C462  ; XREF OUT: 0xFFF7C462:sub_FFF7C462
  FFF7B46C  2E20              bra.b   loc_FFF7B48C  ; XREF OUT: 0xFFF7B48C:loc_FFF7B48C
loc_FFF7B46E:
  ; XREF IN: 0xFFF7B458(Code_Near_Jump)
  FFF7B46E  EC02              mov.l   18h+var_18[sp], r2
  FFF7B470  A809              mov.l   18h+var_14[sp], r1
  FFF7B472  FD70D200000080    xor     #80000000h, r2
  FFF7B479  2E0F              bra.b   loc_FFF7B488  ; XREF OUT: 0xFFF7B488:loc_FFF7B488
loc_FFF7B47B:
  ; XREF IN: 0xFFF7B45C(Code_Near_Jump)
  FFF7B47B  EC02              mov.l   18h+var_18[sp], r2
  FFF7B47D  A809              mov.l   18h+var_14[sp], r1
  FFF7B47F  05BF1000          bsr.a   sub_FFF7C53E  ; XREF OUT: 0xFFF7C53E:sub_FFF7C53E
  FFF7B483  09                bra.s   loc_FFF7B48C  ; XREF OUT: 0xFFF7B48C:loc_FFF7B48C
loc_FFF7B484:
  ; XREF IN: 0xFFF7B460(Code_Near_Jump)
  FFF7B484  EC02              mov.l   18h+var_18[sp], r2
  FFF7B486  A809              mov.l   18h+var_14[sp], r1
loc_FFF7B488:
  ; XREF IN: 0xFFF7B479(Code_Near_Jump)
  FFF7B488  05C11000          bsr.a   sub_FFF7C549  ; XREF OUT: 0xFFF7C549:sub_FFF7C549
loc_FFF7B48C:
  ; XREF IN: 0xFFF7B3A9(Code_Near_Jump), 0xFFF7B46C(Code_Near_Jump), 0xFFF7B483(Code_Near_Jump)
  FFF7B48C  EF25              mov.l   r2, r5
loc_FFF7B48E:
  ; XREF IN: 0xFFF7B462(Code_Near_Jump)
  FFF7B48E  EF52              mov.l   r5, r2
  FFF7B490  3F6B0C            rtsd    #30h, r6-r11
