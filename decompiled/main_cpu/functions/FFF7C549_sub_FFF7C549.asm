; ============================================================================
; Function: sub_FFF7C549
; Address:  0xFFF7C549 - 0xFFF7C617 (size=206 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7B488 (sub_FFF7B389) [Code_Near_Call]
;   <- 0xFFF7B5DF (sub_FFF7B4D3) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Jump]
; ============================================================================

sub_FFF7C549:
  ; XREF IN: 0xFFF7B488(Code_Near_Call), 0xFFF7B5DF(Code_Near_Call)
  FFF7C549  6E6D              pushm   r6-r13
  FFF7C54B  7100F0            add     #-10h, sp, sp
  FFF7C54E  EF24              mov.l   r2, r4
  FFF7C550  EF13              mov.l   r1, r3
  FFF7C552  EF1C              mov.l   r1, r12
  FFF7C554  EF2D              mov.l   r2, r13
  FFF7C556  FB620881F8FF      mov.l   #unk_FFF88108, r6  ; XREF OUT: 0xFFF88108:unk_FFF88108
  FFF7C55C  05FDF7FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C560  E46002            mov.l   [r6], 10h+var_8[sp]
  FFF7C563  E5600103          mov.l   4[r6], 10h+var_4[sp]
  FFF7C567  E302              mov.l   r2, 10h+var_10[sp]
  FFF7C569  A009              mov.l   r1, 10h+var_C[sp]
  FFF7C56B  6286              add     #8, r6
  FFF7C56D  A882              mov.l   10h+var_8[sp], r2
  FFF7C56F  A889              mov.l   10h+var_4[sp], r1
  FFF7C571  EC04              mov.l   10h+var_10[sp], r4
  FFF7C573  A80B              mov.l   10h+var_C[sp], r3
  FFF7C575  EC68              mov.l   [r6], r8
  FFF7C577  A86F              mov.l   4[r6], r7
  FFF7C579  05E0F7FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C57D  EF13              mov.l   r1, r3
  FFF7C57F  EF24              mov.l   r2, r4
  FFF7C581  EF82              mov.l   r8, r2
  FFF7C583  EF71              mov.l   r7, r1
  FFF7C585  05B6F2FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C589  6286              add     #8, r6
  FFF7C58B  EC04              mov.l   10h+var_10[sp], r4
  FFF7C58D  A80B              mov.l   10h+var_C[sp], r3
  FFF7C58F  EC68              mov.l   [r6], r8
  FFF7C591  A86F              mov.l   4[r6], r7
  FFF7C593  05C6F7FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C597  EF13              mov.l   r1, r3
  FFF7C599  EF24              mov.l   r2, r4
  FFF7C59B  EF82              mov.l   r8, r2
  FFF7C59D  EF71              mov.l   r7, r1
  FFF7C59F  059CF2FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C5A3  716508            add     #8, r6, r5
  FFF7C5A6  EC04              mov.l   10h+var_10[sp], r4
  FFF7C5A8  A80B              mov.l   10h+var_C[sp], r3
  FFF7C5AA  EC57              mov.l   [r5], r7
  FFF7C5AC  A85E              mov.l   4[r5], r6
  FFF7C5AE  A082              mov.l   r2, 10h+var_8[sp]
  FFF7C5B0  A089              mov.l   r1, 10h+var_4[sp]
  FFF7C5B2  ED5B04            mov.l   10h[r5], r11
  FFF7C5B5  ED5A05            mov.l   14h[r5], r10
  FFF7C5B8  ED5902            mov.l   8[r5], r9
  FFF7C5BB  ED5803            mov.l   0Ch[r5], r8
  FFF7C5BE  059BF7FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C5C2  EF13              mov.l   r1, r3
  FFF7C5C4  EF24              mov.l   r2, r4
  FFF7C5C6  EF72              mov.l   r7, r2
  FFF7C5C8  EF61              mov.l   r6, r1
  FFF7C5CA  0571F2FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C5CE  EC04              mov.l   10h+var_10[sp], r4
  FFF7C5D0  A80B              mov.l   10h+var_C[sp], r3
  FFF7C5D2  0587F7FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C5D6  EF13              mov.l   r1, r3
  FFF7C5D8  EF24              mov.l   r2, r4
  FFF7C5DA  EF92              mov.l   r9, r2
  FFF7C5DC  EF81              mov.l   r8, r1
  FFF7C5DE  055DF2FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C5E2  EC04              mov.l   10h+var_10[sp], r4
  FFF7C5E4  A80B              mov.l   10h+var_C[sp], r3
  FFF7C5E6  0573F7FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C5EA  EF13              mov.l   r1, r3
  FFF7C5EC  EF24              mov.l   r2, r4
  FFF7C5EE  EFB2              mov.l   r11, r2
  FFF7C5F0  EFA1              mov.l   r10, r1
  FFF7C5F2  0549F2FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C5F6  EC04              mov.l   10h+var_10[sp], r4
  FFF7C5F8  A80B              mov.l   10h+var_C[sp], r3
  FFF7C5FA  055FF7FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C5FE  EFD4              mov.l   r13, r4
  FFF7C600  EFC3              mov.l   r12, r3
  FFF7C602  0557F7FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C606  EF13              mov.l   r1, r3
  FFF7C608  EF24              mov.l   r2, r4
  FFF7C60A  EFD2              mov.l   r13, r2
  FFF7C60C  EFC1              mov.l   r12, r1
  FFF7C60E  710010            add     #10h, sp, sp
  FFF7C611  6F6D              popm    r6-r13
  FFF7C613  0428F2FF          bra.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
