; ============================================================================
; Function: sub_FFF7C0B4
; Address:  0xFFF7C0B4 - 0xFFF7C1D4 (size=288 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7AE0D (sub_FFF7ADB7) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF7BAA9 (sub_FFF7BAA9) [Code_Near_Call]
;   -> 0xFFF7BBF0 (sub_FFF7BBF0) [Code_Near_Call]
;   -> 0xFFF7BF4A (sub_FFF7BF4A) [Code_Near_Call]
;   -> 0xFFF7BB04 (sub_FFF7BB04) [Code_Near_Call]
;   -> 0xFFF7B834 (sub_FFF7B834) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7C385 (sub_FFF7C385) [Code_Near_Call]
;   -> 0xFFF7B729 (sub_FFF7B729) [Code_Near_Call]
;   -> 0xFFF7AFB4 (sub_FFF7AFB4) [Code_Near_Call]
;   -> 0xFFF7C451 (sub_FFF7C451) [Code_Near_Call]
; ============================================================================

sub_FFF7C0B4:
  ; XREF IN: 0xFFF7AE0D(Code_Near_Call)
  FFF7C0B4  6E67              pushm   r6-r7
  FFF7C0B6  7100F0            add     #-10h, sp, sp
  FFF7C0B9  E302              mov.l   r2, 10h+var_10[sp]
  FFF7C0BB  A009              mov.l   r1, 10h+var_C[sp]
  FFF7C0BD  EC05              mov.l   10h+var_10[sp], r5
  FFF7C0BF  FB420000F07F      mov.l   #7FF00000h, r4
  FFF7C0C5  5345              and     r4, r5
  FFF7C0C7  4745              cmp     r4, r5
  FFF7C0C9  3AF400            beq.w   loc_FFF7C1BD  ; XREF OUT: 0xFFF7C1BD:loc_FFF7C1BD
  FFF7C0CC  EC02              mov.l   10h+var_10[sp], r2
  FFF7C0CE  A809              mov.l   10h+var_C[sp], r1
  FFF7C0D0  6603              mov.l   #0, r3
  FFF7C0D2  EF34              mov.l   r3, r4
  FFF7C0D4  05D5F9FF          bsr.a   sub_FFF7BAA9  ; XREF OUT: 0xFFF7BAA9:sub_FFF7BAA9
  FFF7C0D8  6101              cmp     #0, r1
  FFF7C0DA  3BF300            bne.w   loc_FFF7C1CD  ; XREF OUT: 0xFFF7C1CD:loc_FFF7C1CD
  FFF7C0DD  EC02              mov.l   10h+var_10[sp], r2
  FFF7C0DF  A809              mov.l   10h+var_C[sp], r1
  FFF7C0E1  6603              mov.l   #0, r3
  FFF7C0E3  EF34              mov.l   r3, r4
  FFF7C0E5  A082              mov.l   r2, 10h+var_8[sp]
  FFF7C0E7  A089              mov.l   r1, 10h+var_4[sp]
  FFF7C0E9  0507FBFF          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7C0ED  6101              cmp     #0, r1
  FFF7C0EF  2011              beq.b   loc_FFF7C100  ; XREF OUT: 0xFFF7C100:loc_FFF7C100
  FFF7C0F1  A885              mov.l   10h+var_8[sp], r5
  FFF7C0F3  FD70D500000080    xor     #80000000h, r5
  FFF7C0FA  A085              mov.l   r5, 10h+var_8[sp]
  FFF7C0FC  E5000303          mov.l   10h+var_4[sp], 10h+var_4[sp]
loc_FFF7C100:
  ; XREF IN: 0xFFF7C0EF(Code_Near_Jump)
  FFF7C100  A882              mov.l   10h+var_8[sp], r2
  FFF7C102  A889              mov.l   10h+var_4[sp], r1
  FFF7C104  6603              mov.l   #0, r3
  FFF7C106  FB420000E03F      mov.l   #3FE00000h, r4
  FFF7C10C  05E4FAFF          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7C110  6101              cmp     #0, r1
  FFF7C112  200C              beq.b   loc_FFF7C11E  ; XREF OUT: 0xFFF7C11E:loc_FFF7C11E
  FFF7C114  EC02              mov.l   10h+var_10[sp], r2
  FFF7C116  A809              mov.l   10h+var_C[sp], r1
  FFF7C118  3932FE            bsr.w   sub_FFF7BF4A  ; XREF OUT: 0xFFF7BF4A:sub_FFF7BF4A
  FFF7C11B  3F6706            rtsd    #18h, r6-r7
loc_FFF7C11E:
  ; XREF IN: 0xFFF7C112(Code_Near_Jump)
  FFF7C11E  A882              mov.l   10h+var_8[sp], r2
  FFF7C120  A889              mov.l   10h+var_4[sp], r1
  FFF7C122  6603              mov.l   #0, r3
  FFF7C124  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7C12A  05DAF9FF          bsr.a   sub_FFF7BB04  ; XREF OUT: 0xFFF7BB04:sub_FFF7BB04
  FFF7C12E  6101              cmp     #0, r1
  FFF7C130  3B8D00            bne.w   loc_FFF7C1BD  ; XREF OUT: 0xFFF7C1BD:loc_FFF7C1BD
  FFF7C133  EC04              mov.l   10h+var_10[sp], r4
  FFF7C135  A80B              mov.l   10h+var_C[sp], r3
  FFF7C137  6601              mov.l   #0, r1
  FFF7C139  FB220000F03F      mov.l   #3FF00000h, r2
  FFF7C13F  05F5F6FF          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7C143  EF16              mov.l   r1, r6
  FFF7C145  EF27              mov.l   r2, r7
  FFF7C147  EC02              mov.l   10h+var_10[sp], r2
  FFF7C149  A809              mov.l   10h+var_C[sp], r1
  FFF7C14B  6603              mov.l   #0, r3
  FFF7C14D  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7C153  05E8F6FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C157  EF13              mov.l   r1, r3
  FFF7C159  EF24              mov.l   r2, r4
  FFF7C15B  EF72              mov.l   r7, r2
  FFF7C15D  EF61              mov.l   r6, r1
  FFF7C15F  05FAFBFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C163  05220200          bsr.a   sub_FFF7C385  ; XREF OUT: 0xFFF7C385:sub_FFF7C385
  FFF7C167  6603              mov.l   #0, r3
  FFF7C169  EF34              mov.l   r3, r4
  FFF7C16B  A082              mov.l   r2, 10h+var_8[sp]
  FFF7C16D  A089              mov.l   r1, 10h+var_4[sp]
  FFF7C16F  053AF9FF          bsr.a   sub_FFF7BAA9  ; XREF OUT: 0xFFF7BAA9:sub_FFF7BAA9
  FFF7C173  6101              cmp     #0, r1
  FFF7C175  2035              beq.b   loc_FFF7C1AA  ; XREF OUT: 0xFFF7C1AA:loc_FFF7C1AA
  FFF7C177  EC02              mov.l   10h+var_10[sp], r2
  FFF7C179  A809              mov.l   10h+var_C[sp], r1
  FFF7C17B  6603              mov.l   #0, r3
  FFF7C17D  EF34              mov.l   r3, r4
  FFF7C17F  0571FAFF          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7C183  F90202FB21F93F    mov.l   #3FF921FBh, 10h+var_8[sp]
  FFF7C18A  F90203182D4454    mov.l   #54442D18h, 10h+var_4[sp]
  FFF7C191  6101              cmp     #0, r1
  FFF7C193  2010              beq.b   loc_FFF7C1A3  ; XREF OUT: 0xFFF7C1A3:loc_FFF7C1A3
  FFF7C195  F90202FB21F9BF    mov.l   #-4006DE05h, 10h+var_8[sp]
  FFF7C19C  F90203182D4454    mov.l   #54442D18h, 10h+var_4[sp]
loc_FFF7C1A3:
  ; XREF IN: 0xFFF7C193(Code_Near_Jump)
  FFF7C1A3  A882              mov.l   10h+var_8[sp], r2
  FFF7C1A5  A889              mov.l   10h+var_4[sp], r1
  FFF7C1A7  3F6706            rtsd    #18h, r6-r7
loc_FFF7C1AA:
  ; XREF IN: 0xFFF7C175(Code_Near_Jump)
  FFF7C1AA  EC02              mov.l   10h+var_10[sp], r2
  FFF7C1AC  A809              mov.l   10h+var_C[sp], r1
  FFF7C1AE  A884              mov.l   10h+var_8[sp], r4
  FFF7C1B0  A88B              mov.l   10h+var_4[sp], r3
  FFF7C1B2  0577F5FF          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7C1B6  05FEEDFF          bsr.a   sub_FFF7AFB4  ; XREF OUT: 0xFFF7AFB4:sub_FFF7AFB4
  FFF7C1BA  3F6706            rtsd    #18h, r6-r7
loc_FFF7C1BD:
  ; XREF IN: 0xFFF7C0C9(Code_Near_Jump), 0xFFF7C130(Code_Near_Jump)
  FFF7C1BD  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7C1C3  F84621            mov.l   #21h, [r4] ; '!'
  FFF7C1C6  058B0200          bsr.a   sub_FFF7C451  ; XREF OUT: 0xFFF7C451:sub_FFF7C451
  FFF7C1CA  3F6706            rtsd    #18h, r6-r7
loc_FFF7C1CD:
  ; XREF IN: 0xFFF7C0DA(Code_Near_Jump)
  FFF7C1CD  EC02              mov.l   10h+var_10[sp], r2
  FFF7C1CF  A809              mov.l   10h+var_C[sp], r1
  FFF7C1D1  3F6706            rtsd    #18h, r6-r7
