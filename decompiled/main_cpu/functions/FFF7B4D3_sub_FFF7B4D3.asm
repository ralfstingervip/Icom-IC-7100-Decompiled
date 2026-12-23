; ============================================================================
; Function: sub_FFF7B4D3
; Address:  0xFFF7B4D3 - 0xFFF7B5F3 (size=288 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF1B0D0 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B0E8 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B100 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF542D0 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF542E8 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF543B6 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF7B4BF (sub_FFF7B493) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF7B493 (sub_FFF7B493) [Code_Near_Call]
;   -> 0xFFF7BAA9 (sub_FFF7BAA9) [Code_Near_Call]
;   -> 0xFFF7BBF0 (sub_FFF7BBF0) [Code_Near_Call]
;   -> 0xFFF7B729 (sub_FFF7B729) [Code_Near_Call]
;   -> 0xFFF7BCD4 (sub_FFF7BCD1) [Code_Near_Call]
;   -> 0xFFF7BC64 (sub_FFF7BC64) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7B834 (sub_FFF7B834) [Code_Near_Call]
;   -> 0xFFF7C462 (sub_FFF7C462) [Code_Near_Call]
;   -> 0xFFF7C549 (sub_FFF7C549) [Code_Near_Call]
;   -> 0xFFF7C53E (sub_FFF7C53E) [Code_Near_Call]
; ============================================================================

sub_FFF7B4D3:
  ; XREF IN: 0xFFF1B0D0(Code_Near_Call), 0xFFF1B0E8(Code_Near_Call), 0xFFF1B100(Code_Near_Call), 0xFFF542D0(Code_Near_Call), 0xFFF542E8(Code_Near_Call), 0xFFF543B6(Code_Near_Call), 0xFFF7B4BF(Code_Near_Call)
  FFF7B4D3  6E6B              pushm   r6-r11
  FFF7B4D5  7100E8            add     #-18h, sp, sp
  FFF7B4D8  E302              mov.l   r2, 18h+var_18[sp]
  FFF7B4DA  A009              mov.l   r1, 18h+var_14[sp]
  FFF7B4DC  EC05              mov.l   18h+var_18[sp], r5
  FFF7B4DE  74250000F07F      and     #7FF00000h, r5
  FFF7B4E4  74050000D041      cmp     #41D00000h, r5
  FFF7B4EA  230C              bltu.b  loc_FFF7B4F6  ; XREF OUT: 0xFFF7B4F6:loc_FFF7B4F6
  FFF7B4EC  EC02              mov.l   18h+var_18[sp], r2
  FFF7B4EE  A809              mov.l   18h+var_14[sp], r1
  FFF7B4F0  39A3FF            bsr.w   sub_FFF7B493  ; XREF OUT: 0xFFF7B493:sub_FFF7B493
  FFF7B4F3  38F900            bra.w   loc_FFF7B5EC  ; XREF OUT: 0xFFF7B5EC:loc_FFF7B5EC
loc_FFF7B4F6:
  ; XREF IN: 0xFFF7B4EA(Code_Near_Jump)
  FFF7B4F6  EC02              mov.l   18h+var_18[sp], r2
  FFF7B4F8  A809              mov.l   18h+var_14[sp], r1
  FFF7B4FA  6603              mov.l   #0, r3
  FFF7B4FC  EF34              mov.l   r3, r4
  FFF7B4FE  05AB0500          bsr.a   sub_FFF7BAA9  ; XREF OUT: 0xFFF7BAA9:sub_FFF7BAA9
  FFF7B502  6101              cmp     #0, r1
  FFF7B504  10                beq.s   loc_FFF7B50C  ; XREF OUT: 0xFFF7B50C:loc_FFF7B50C
  FFF7B505  EC05              mov.l   18h+var_18[sp], r5
  FFF7B507  A809              mov.l   18h+var_14[sp], r1
  FFF7B509  38E500            bra.w   loc_FFF7B5EE  ; XREF OUT: 0xFFF7B5EE:loc_FFF7B5EE
loc_FFF7B50C:
  ; XREF IN: 0xFFF7B504(Code_Near_Jump)
  FFF7B50C  EC02              mov.l   18h+var_18[sp], r2
  FFF7B50E  A809              mov.l   18h+var_14[sp], r1
  FFF7B510  6603              mov.l   #0, r3
  FFF7B512  FB92B880F8FF      mov.l   #unk_FFF880B8, r9  ; XREF OUT: 0xFFF880B8:unk_FFF880B8
  FFF7B518  EF34              mov.l   r3, r4
  FFF7B51A  E49002            mov.l   [r9], 18h+var_10[sp]
  FFF7B51D  E5900103          mov.l   4[r9], 18h+var_C[sp]
  FFF7B521  05CF0600          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7B525  6289              add     #8, r9
  FFF7B527  6101              cmp     #0, r1
  FFF7B529  2020              beq.b   loc_FFF7B549  ; XREF OUT: 0xFFF7B549:loc_FFF7B549
  FFF7B52B  EC02              mov.l   18h+var_18[sp], r2
  FFF7B52D  A809              mov.l   18h+var_14[sp], r1
  FFF7B52F  A884              mov.l   18h+var_10[sp], r4
  FFF7B531  A88B              mov.l   18h+var_C[sp], r3
  FFF7B533  FD70D200000080    xor     #80000000h, r2
  FFF7B53A  05EF0100          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B53E  05960700          bsr.a   loc_FFF7BCD4  ; XREF OUT: 0xFFF7BCD4:loc_FFF7BCD4
  FFF7B542  FB66FF            mov.l   #-1, r6
  FFF7B545  4316              sub     r1, r6
  FFF7B547  2E14              bra.b   loc_FFF7B55B  ; XREF OUT: 0xFFF7B55B:loc_FFF7B55B
loc_FFF7B549:
  ; XREF IN: 0xFFF7B529(Code_Near_Jump)
  FFF7B549  EC02              mov.l   18h+var_18[sp], r2
  FFF7B54B  A809              mov.l   18h+var_14[sp], r1
  FFF7B54D  A884              mov.l   18h+var_10[sp], r4
  FFF7B54F  A88B              mov.l   18h+var_C[sp], r3
  FFF7B551  05D80100          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B555  057F0700          bsr.a   loc_FFF7BCD4  ; XREF OUT: 0xFFF7BCD4:loc_FFF7BCD4
  FFF7B559  EF16              mov.l   r1, r6
loc_FFF7B55B:
  ; XREF IN: 0xFFF7B547(Code_Near_Jump)
  FFF7B55B  E49004            mov.l   [r9], 18h+var_8[sp]
  FFF7B55E  E5900105          mov.l   4[r9], 18h+var_4[sp]
  FFF7B562  7C06              btst    #0, r6
  FFF7B564  13                beq.s   loc_FFF7B567  ; XREF OUT: 0xFFF7B567:loc_FFF7B567
  FFF7B565  6216              add     #1, r6
loc_FFF7B567:
  ; XREF IN: 0xFFF7B564(Code_Near_Jump)
  FFF7B567  EF61              mov.l   r6, r1
  FFF7B569  05FB0600          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF7B56D  EF2B              mov.l   r2, r11
  FFF7B56F  EF1A              mov.l   r1, r10
  FFF7B571  A902              mov.l   18h+var_8[sp], r2
  FFF7B573  A909              mov.l   18h+var_4[sp], r1
  FFF7B575  EC08              mov.l   18h+var_18[sp], r8
  FFF7B577  A80F              mov.l   18h+var_14[sp], r7
  FFF7B579  EFB4              mov.l   r11, r4
  FFF7B57B  EFA3              mov.l   r10, r3
  FFF7B57D  05DC0700          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7B581  EF13              mov.l   r1, r3
  FFF7B583  EF24              mov.l   r2, r4
  FFF7B585  EF82              mov.l   r8, r2
  FFF7B587  EF71              mov.l   r7, r1
  FFF7B589  05AB0200          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B58D  EF17              mov.l   r1, r7
  FFF7B58F  EF28              mov.l   r2, r8
  FFF7B591  ED9202            mov.l   8[r9], r2
  FFF7B594  ED9103            mov.l   0Ch[r9], r1
  FFF7B597  EFB4              mov.l   r11, r4
  FFF7B599  EFA3              mov.l   r10, r3
  FFF7B59B  05BE0700          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7B59F  EF13              mov.l   r1, r3
  FFF7B5A1  EF24              mov.l   r2, r4
  FFF7B5A3  EF82              mov.l   r8, r2
  FFF7B5A5  EF71              mov.l   r7, r1
  FFF7B5A7  058D0200          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B5AB  6476              and     #7, r6
  FFF7B5AD  E302              mov.l   r2, 18h+var_18[sp]
  FFF7B5AF  A009              mov.l   r1, 18h+var_14[sp]
  FFF7B5B1  FDA165            shar    #1, r6, r5
  FFF7B5B4  2010              beq.b   loc_FFF7B5C4  ; XREF OUT: 0xFFF7B5C4:loc_FFF7B5C4
  FFF7B5B6  6115              cmp     #1, r5
  FFF7B5B8  2012              beq.b   loc_FFF7B5CA  ; XREF OUT: 0xFFF7B5CA:loc_FFF7B5CA
  FFF7B5BA  6125              cmp     #2, r5
  FFF7B5BC  2018              beq.b   loc_FFF7B5D4  ; XREF OUT: 0xFFF7B5D4:loc_FFF7B5D4
  FFF7B5BE  6135              cmp     #3, r5
  FFF7B5C0  2024              beq.b   loc_FFF7B5E4  ; XREF OUT: 0xFFF7B5E4:loc_FFF7B5E4
  FFF7B5C2  2E2C              bra.b   loc_FFF7B5EE  ; XREF OUT: 0xFFF7B5EE:loc_FFF7B5EE
loc_FFF7B5C4:
  ; XREF IN: 0xFFF7B5B4(Code_Near_Jump)
  FFF7B5C4  EC02              mov.l   18h+var_18[sp], r2
  FFF7B5C6  A809              mov.l   18h+var_14[sp], r1
  FFF7B5C8  2E17              bra.b   loc_FFF7B5DF  ; XREF OUT: 0xFFF7B5DF:loc_FFF7B5DF
loc_FFF7B5CA:
  ; XREF IN: 0xFFF7B5B8(Code_Near_Jump)
  FFF7B5CA  EC02              mov.l   18h+var_18[sp], r2
  FFF7B5CC  A809              mov.l   18h+var_14[sp], r1
  FFF7B5CE  05940E00          bsr.a   sub_FFF7C462  ; XREF OUT: 0xFFF7C462:sub_FFF7C462
  FFF7B5D2  2E1A              bra.b   loc_FFF7B5EC  ; XREF OUT: 0xFFF7B5EC:loc_FFF7B5EC
loc_FFF7B5D4:
  ; XREF IN: 0xFFF7B5BC(Code_Near_Jump)
  FFF7B5D4  EC02              mov.l   18h+var_18[sp], r2
  FFF7B5D6  A809              mov.l   18h+var_14[sp], r1
  FFF7B5D8  FD70D200000080    xor     #80000000h, r2
loc_FFF7B5DF:
  ; XREF IN: 0xFFF7B5C8(Code_Near_Jump)
  FFF7B5DF  056A0F00          bsr.a   sub_FFF7C549  ; XREF OUT: 0xFFF7C549:sub_FFF7C549
  FFF7B5E3  09                bra.s   loc_FFF7B5EC  ; XREF OUT: 0xFFF7B5EC:loc_FFF7B5EC
loc_FFF7B5E4:
  ; XREF IN: 0xFFF7B5C0(Code_Near_Jump)
  FFF7B5E4  EC02              mov.l   18h+var_18[sp], r2
  FFF7B5E6  A809              mov.l   18h+var_14[sp], r1
  FFF7B5E8  05560F00          bsr.a   sub_FFF7C53E  ; XREF OUT: 0xFFF7C53E:sub_FFF7C53E
loc_FFF7B5EC:
  ; XREF IN: 0xFFF7B4F3(Code_Near_Jump), 0xFFF7B5D2(Code_Near_Jump), 0xFFF7B5E3(Code_Near_Jump)
  FFF7B5EC  EF25              mov.l   r2, r5
loc_FFF7B5EE:
  ; XREF IN: 0xFFF7B509(Code_Near_Jump), 0xFFF7B5C2(Code_Near_Jump)
  FFF7B5EE  EF52              mov.l   r5, r2
  FFF7B5F0  3F6B0C            rtsd    #30h, r6-r11
