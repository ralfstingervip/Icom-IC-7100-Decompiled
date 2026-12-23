; ============================================================================
; Function: sub_FFF5C4C1
; Address:  0xFFF5C4C1 - 0xFFF5C62F (size=366 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57DE0 (sub_FFF57D52) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF56576 (sub_FFF56576) [Code_Near_Call]
;   -> 0xFFF5C13E (sub_FFF5C13E) [Code_Near_Call]
;   -> 0xFFF5C048 (sub_FFF5C048) [Code_Near_Call]
;   -> 0xFFF5B56C (sub_FFF5B56C) [Code_Near_Call]
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF5B4AB (sub_FFF5B4AB) [Code_Near_Call]
;   -> 0xFFF5C271 (sub_FFF5C271) [Code_Near_Call]
;   -> 0xFFF5BFA4 (sub_FFF5BFA4) [Code_Near_Call]
;   -> 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Call]
;   -> 0xFFF5C3BF (sub_FFF5C3BF) [Code_Near_Call]
;   -> 0xFFF5C47A (sub_FFF5C47A) [Code_Near_Call]
;   -> 0xFFF56582 (sub_FFF56582) [Code_Near_Call]
;   -> 0xFFF54D2B (sub_FFF54D2B) [Code_Near_Call]
; ============================================================================

sub_FFF5C4C1:
  ; XREF IN: 0xFFF57DE0(Code_Near_Call)
  FFF5C4C1  6E6A              pushm   r6-r10
  FFF5C4C3  7100EC            add     #-14h, sp, sp
  FFF5C4C6  EF18              mov.l   r1, r8
  FFF5C4C8  5B2A              movu.b  r2, r10
  FFF5C4CA  5B39              movu.b  r3, r9
  FFF5C4CC  EF03              mov.l   sp, r3
  FFF5C4CE  710204            add     #14h+var_10, sp, r2
  FFF5C4D1  710108            add     #14h+var_C, sp, r1
  FFF5C4D4  EF46              mov.l   r4, r6
  FFF5C4D6  054DA0FF          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF5C4DA  71020C            add     #14h+var_8, sp, r2
  FFF5C4DD  710110            add     #14h+var_4, sp, r1
  FFF5C4E0  7547FF            mov.l   #-1, r7
  FFF5C4E3  0593A0FF          bsr.a   sub_FFF56576  ; XREF OUT: 0xFFF56576:sub_FFF56576
  FFF5C4E7  755964            cmp     #64h, r9 ; 'd'
  FFF5C4EA  2305              bltu.b  loc_FFF5C4EF  ; XREF OUT: 0xFFF5C4EF:loc_FFF5C4EF
  FFF5C4EC  389B00            bra.w   loc_FFF5C587  ; XREF OUT: 0xFFF5C587:loc_FFF5C587
loc_FFF5C4EF:
  ; XREF IN: 0xFFF5C4EA(Code_Near_Jump)
  FFF5C4EF  5B66              movu.b  r6, r6
  FFF5C4F1  6106              cmp     #0, r6
  FFF5C4F3  3B9400            bne.w   loc_FFF5C587  ; XREF OUT: 0xFFF5C587:loc_FFF5C587
  FFF5C4F6  FB4260D10000      mov.l   #byte_D160, r4  ; XREF OUT: 0x0000D160:byte_D160
  FFF5C4FC  FECA45            movu.b  [r10, r4], r5
  FFF5C4FF  FB32FCD00000      mov.l   #byte_D0FC, r3  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5C505  4B95              add     r9, r5
  FFF5C507  FEC536            movu.b  [r5, r3], r6
  FFF5C50A  7100E0            add     #-20h, sp, sp
  FFF5C50D  EF82              mov.l   r8, r2
  FFF5C50F  EF01              mov.l   sp, r1
  FFF5C511  75431E            mov.l   #1Eh, r3
  FFF5C514  7F8F              smovf
  FFF5C516  EF61              mov.l   r6, r1
  FFF5C518  3926FC            bsr.w   sub_FFF5C13E  ; XREF OUT: 0xFFF5C13E:sub_FFF5C13E
  FFF5C51B  710020            add     #20h, sp, sp ; ' '
  FFF5C51E  EF81              mov.l   r8, r1
  FFF5C520  66B3              mov.l   #0Bh, r3
  FFF5C522  EF62              mov.l   r6, r2
  FFF5C524  3924FB            bsr.w   sub_FFF5C048  ; XREF OUT: 0xFFF5C048:sub_FFF5C048
  FFF5C527  458A1E            cmp     1Eh[r8], r10
  FFF5C52A  204C              beq.b   loc_FFF5C576  ; XREF OUT: 0xFFF5C576:loc_FFF5C576
  FFF5C52C  EFA1              mov.l   r10, r1
  FFF5C52E  EF92              mov.l   r9, r2
  FFF5C530  393CF0            bsr.w   sub_FFF5B56C  ; XREF OUT: 0xFFF5B56C:sub_FFF5B56C
  FFF5C533  59811E            movu.b  1Eh[r8], r1
  FFF5C536  393AF6            bsr.w   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF5C539  59831E            movu.b  1Eh[r8], r3
  FFF5C53C  EF62              mov.l   r6, r2
  FFF5C53E  396DEF            bsr.w   sub_FFF5B4AB  ; XREF OUT: 0xFFF5B4AB:sub_FFF5B4AB
  FFF5C541  B203              movu.b  14h+var_C[sp], r3
  FFF5C543  59841E            movu.b  1Eh[r8], r4
  FFF5C546  6133              cmp     #3, r3
  FFF5C548  2126              bne.b   loc_FFF5C56E  ; XREF OUT: 0xFFF5C56E:loc_FFF5C56E
  FFF5C54A  6040              sub     #4, sp
  FFF5C54C  3C0100            mov.b   #0, 18h+var_17[sp]
  FFF5C54F  C309              mov.b   r9, 18h+var_18[sp]
  FFF5C551  710204            add     #18h+var_14, sp, r2
  FFF5C554  710108            add     #18h+var_10, sp, r1
  FFF5C557  EFA3              mov.l   r10, r3
  FFF5C559  3918FD            bsr.w   sub_FFF5C271  ; XREF OUT: 0xFFF5C271:sub_FFF5C271
  FFF5C55C  6240              add     #4, sp
  FFF5C55E  5803              movu.b  14h+var_14[sp], r3
  FFF5C560  B102              movu.b  14h+var_10[sp], r2
  FFF5C562  B201              movu.b  14h+var_C[sp], r1
  FFF5C564  3940FA            bsr.w   sub_FFF5BFA4  ; XREF OUT: 0xFFF5BFA4:sub_FFF5BFA4
  FFF5C567  05B487FF          bsr.a   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B
  FFF5C56B  59841E            movu.b  1Eh[r8], r4
loc_FFF5C56E:
  ; XREF IN: 0xFFF5C548(Code_Near_Jump)
  FFF5C56E  6040              sub     #4, sp
  FFF5C570  3C0100            mov.b   #0, 18h+var_17[sp]
  FFF5C573  389B00            bra.w   loc_FFF5C60E  ; XREF OUT: 0xFFF5C60E:loc_FFF5C60E
loc_FFF5C576:
  ; XREF IN: 0xFFF5C52A(Code_Near_Jump)
  FFF5C576  B205              movu.b  14h+var_C[sp], r5
  FFF5C578  6135              cmp     #3, r5
  FFF5C57A  3BAB00            bne.w   loc_FFF5C625  ; XREF OUT: 0xFFF5C625:loc_FFF5C625
  FFF5C57D  5802              movu.b  14h+var_14[sp], r2
  FFF5C57F  B101              movu.b  14h+var_10[sp], r1
  FFF5C581  393EFE            bsr.w   sub_FFF5C3BF  ; XREF OUT: 0xFFF5C3BF:sub_FFF5C3BF
  FFF5C584  38A100            bra.w   loc_FFF5C625  ; XREF OUT: 0xFFF5C625:loc_FFF5C625
loc_FFF5C587:
  ; XREF IN: 0xFFF5C4EC(Code_Near_Jump), 0xFFF5C4F3(Code_Near_Jump)
  FFF5C587  FB421EFF0000      mov.l   #byte_FF1E, r4  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5C58D  B34D              movu.b  0Dh[r4], r5
  FFF5C58F  755564            cmp     #64h, r5 ; 'd'
  FFF5C592  220D              bgeu.b  loc_FFF5C59F  ; XREF OUT: 0xFFF5C59F:loc_FFF5C59F
  FFF5C594  FB121EFF0000      mov.l   #byte_FF1E, r1  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5C59A  39E0FE            bsr.w   sub_FFF5C47A  ; XREF OUT: 0xFFF5C47A:sub_FFF5C47A
  FFF5C59D  EF17              mov.l   r1, r7
loc_FFF5C59F:
  ; XREF IN: 0xFFF5C592(Code_Near_Jump)
  FFF5C59F  755764            cmp     #64h, r7 ; 'd'
  FFF5C5A2  2305              bltu.b  loc_FFF5C5A7  ; XREF OUT: 0xFFF5C5A7:loc_FFF5C5A7
  FFF5C5A4  388100            bra.w   loc_FFF5C625  ; XREF OUT: 0xFFF5C625:loc_FFF5C625
loc_FFF5C5A7:
  ; XREF IN: 0xFFF5C5A2(Code_Near_Jump)
  FFF5C5A7  7100E0            add     #-20h, sp, sp
  FFF5C5AA  EF82              mov.l   r8, r2
  FFF5C5AC  EF01              mov.l   sp, r1
  FFF5C5AE  75431E            mov.l   #1Eh, r3
  FFF5C5B1  7F8F              smovf
  FFF5C5B3  EF71              mov.l   r7, r1
  FFF5C5B5  3989FB            bsr.w   sub_FFF5C13E  ; XREF OUT: 0xFFF5C13E:sub_FFF5C13E
  FFF5C5B8  710020            add     #20h, sp, sp ; ' '
  FFF5C5BB  EF81              mov.l   r8, r1
  FFF5C5BD  66B3              mov.l   #0Bh, r3
  FFF5C5BF  EF72              mov.l   r7, r2
  FFF5C5C1  3987FA            bsr.w   sub_FFF5C048  ; XREF OUT: 0xFFF5C048:sub_FFF5C048
  FFF5C5C4  59831E            movu.b  1Eh[r8], r3
  FFF5C5C7  47A3              cmp     r10, r3
  FFF5C5C9  200C              beq.b   loc_FFF5C5D5  ; XREF OUT: 0xFFF5C5D5:loc_FFF5C5D5
  FFF5C5CB  EF31              mov.l   r3, r1
  FFF5C5CD  39A3F5            bsr.w   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF5C5D0  59831E            movu.b  1Eh[r8], r3
  FFF5C5D3  EF19              mov.l   r1, r9
loc_FFF5C5D5:
  ; XREF IN: 0xFFF5C5C9(Code_Near_Jump)
  FFF5C5D5  EF91              mov.l   r9, r1
  FFF5C5D7  EF72              mov.l   r7, r2
  FFF5C5D9  39D2EE            bsr.w   sub_FFF5B4AB  ; XREF OUT: 0xFFF5B4AB:sub_FFF5B4AB
  FFF5C5DC  B203              movu.b  14h+var_C[sp], r3
  FFF5C5DE  59841E            movu.b  1Eh[r8], r4
  FFF5C5E1  6133              cmp     #3, r3
  FFF5C5E3  2126              bne.b   loc_FFF5C609  ; XREF OUT: 0xFFF5C609:loc_FFF5C609
  FFF5C5E5  6040              sub     #4, sp
  FFF5C5E7  3C0101            mov.b   #1, 18h+var_17[sp]
  FFF5C5EA  C309              mov.b   r9, 18h+var_18[sp]
  FFF5C5EC  710204            add     #18h+var_14, sp, r2
  FFF5C5EF  710108            add     #18h+var_10, sp, r1
  FFF5C5F2  EFA3              mov.l   r10, r3
  FFF5C5F4  397DFC            bsr.w   sub_FFF5C271  ; XREF OUT: 0xFFF5C271:sub_FFF5C271
  FFF5C5F7  6240              add     #4, sp
  FFF5C5F9  B201              movu.b  14h+var_C[sp], r1
  FFF5C5FB  5803              movu.b  14h+var_14[sp], r3
  FFF5C5FD  B102              movu.b  14h+var_10[sp], r2
  FFF5C5FF  39A5F9            bsr.w   sub_FFF5BFA4  ; XREF OUT: 0xFFF5BFA4:sub_FFF5BFA4
  FFF5C602  051987FF          bsr.a   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B
  FFF5C606  59841E            movu.b  1Eh[r8], r4
loc_FFF5C609:
  ; XREF IN: 0xFFF5C5E3(Code_Near_Jump)
  FFF5C609  6040              sub     #4, sp
  FFF5C60B  3C0101            mov.b   #1, 18h+var_17[sp]
loc_FFF5C60E:
  ; XREF IN: 0xFFF5C573(Code_Near_Jump)
  FFF5C60E  C309              mov.b   r9, 18h+var_18[sp]
  FFF5C610  710210            add     #18h+var_8, sp, r2
  FFF5C613  710114            add     #18h+var_4, sp, r1
  FFF5C616  EFA3              mov.l   r10, r3
  FFF5C618  3959FC            bsr.w   sub_FFF5C271  ; XREF OUT: 0xFFF5C271:sub_FFF5C271
  FFF5C61B  6240              add     #4, sp
  FFF5C61D  B302              movu.b  14h+var_8[sp], r2
  FFF5C61F  B401              movu.b  14h+var_4[sp], r1
  FFF5C621  05619FFF          bsr.a   sub_FFF56582  ; XREF OUT: 0xFFF56582:sub_FFF56582
loc_FFF5C625:
  ; XREF IN: 0xFFF5C57A(Code_Near_Jump), 0xFFF5C584(Code_Near_Jump), 0xFFF5C5A4(Code_Near_Jump)
  FFF5C625  7541FF            mov.l   #-1, r1
  FFF5C628  050387FF          bsr.a   sub_FFF54D2B  ; XREF OUT: 0xFFF54D2B:sub_FFF54D2B
  FFF5C62C  3F6A0A            rtsd    #28h, r6-r10
