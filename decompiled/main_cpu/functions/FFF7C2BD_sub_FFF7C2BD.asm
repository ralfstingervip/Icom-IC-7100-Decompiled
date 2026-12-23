; ============================================================================
; Function: sub_FFF7C2BD
; Address:  0xFFF7C2BD - 0xFFF7C385 (size=200 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7C3D4 (sub_FFF7C385) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7C225 (sub_FFF7C225) [Code_Near_Call]
;   -> 0xFFF7C218 (sub_FFF7C218) [Code_Near_Call]
; ============================================================================

sub_FFF7C2BD:
  ; XREF IN: 0xFFF7C3D4(Code_Near_Call)
  FFF7C2BD  6E6B              pushm   r6-r11
  FFF7C2BF  EF19              mov.l   r1, r9
  FFF7C2C1  FB62ACFCF9FF      mov.l   #unk_FFF9FCAC, r6  ; XREF OUT: 0xFFF9FCAC:unk_FFF9FCAC
  FFF7C2C7  FD70D100000080    xor     #80000000h, r1
  FFF7C2CE  EF2B              mov.l   r2, r11
  FFF7C2D0  EF12              mov.l   r1, r2
  FFF7C2D2  EF18              mov.l   r1, r8
  FFF7C2D4  FD2A61            mov.l   [r6+], r1
  FFF7C2D7  FD2A67            mov.l   [r6+], r7
  FFF7C2DA  394BFF            bsr.w   sub_FFF7C225  ; XREF OUT: 0xFFF7C225:sub_FFF7C225
  FFF7C2DD  4B71              add     r7, r1
  FFF7C2DF  FD2A67            mov.l   [r6+], r7
  FFF7C2E2  EF82              mov.l   r8, r2
  FFF7C2E4  3941FF            bsr.w   sub_FFF7C225  ; XREF OUT: 0xFFF7C225:sub_FFF7C225
  FFF7C2E7  4B71              add     r7, r1
  FFF7C2E9  EC67              mov.l   [r6], r7
  FFF7C2EB  EF82              mov.l   r8, r2
  FFF7C2ED  3938FF            bsr.w   sub_FFF7C225  ; XREF OUT: 0xFFF7C225:sub_FFF7C225
  FFF7C2F0  4B71              add     r7, r1
  FFF7C2F2  A86F              mov.l   4[r6], r7
  FFF7C2F4  EF82              mov.l   r8, r2
  FFF7C2F6  392FFF            bsr.w   sub_FFF7C225  ; XREF OUT: 0xFFF7C225:sub_FFF7C225
  FFF7C2F9  4B17              add     r1, r7
  FFF7C2FB  6C37              shll    #3, r7
  FFF7C2FD  EF91              mov.l   r9, r1
  FFF7C2FF  EF72              mov.l   r7, r2
  FFF7C301  3917FF            bsr.w   sub_FFF7C218  ; XREF OUT: 0xFFF7C218:sub_FFF7C218
  FFF7C304  EF72              mov.l   r7, r2
  FFF7C306  3912FF            bsr.w   sub_FFF7C218  ; XREF OUT: 0xFFF7C218:sub_FFF7C218
  FFF7C309  FB62C0FCF9FF      mov.l   #unk_FFF9FCC0, r6  ; XREF OUT: 0xFFF9FCC0:unk_FFF9FCC0
  FFF7C30F  FD2A65            mov.l   [r6+], r5
  FFF7C312  FDC212            shll    #2, r1, r2
  FFF7C315  7E02              not     r2
  FFF7C317  FD2A68            mov.l   [r6+], r8
  FFF7C31A  EF51              mov.l   r5, r1
  FFF7C31C  EF2A              mov.l   r2, r10
  FFF7C31E  3907FF            bsr.w   sub_FFF7C225  ; XREF OUT: 0xFFF7C225:sub_FFF7C225
  FFF7C321  4B81              add     r8, r1
  FFF7C323  EC68              mov.l   [r6], r8
  FFF7C325  EFA2              mov.l   r10, r2
  FFF7C327  39FEFE            bsr.w   sub_FFF7C225  ; XREF OUT: 0xFFF7C225:sub_FFF7C225
  FFF7C32A  4B81              add     r8, r1
  FFF7C32C  ED6801            mov.l   4[r6], r8
  FFF7C32F  EFA2              mov.l   r10, r2
  FFF7C331  39F4FE            bsr.w   sub_FFF7C225  ; XREF OUT: 0xFFF7C225:sub_FFF7C225
  FFF7C334  FF2281            add     r8, r1, r2
  FFF7C337  EF71              mov.l   r7, r1
  FFF7C339  39DFFE            bsr.w   sub_FFF7C218  ; XREF OUT: 0xFFF7C218:sub_FFF7C218
  FFF7C33C  FDC118            shll    #1, r1, r8
  FFF7C33F  EF92              mov.l   r9, r2
  FFF7C341  EF81              mov.l   r8, r1
  FFF7C343  39D5FE            bsr.w   sub_FFF7C218  ; XREF OUT: 0xFFF7C218:sub_FFF7C218
  FFF7C346  FDC116            shll    #1, r1, r6
  FFF7C349  EF62              mov.l   r6, r2
  FFF7C34B  EF61              mov.l   r6, r1
  FFF7C34D  39CBFE            bsr.w   sub_FFF7C218  ; XREF OUT: 0xFFF7C218:sub_FFF7C218
  FFF7C350  FF3566            mul     r6, r6, r5
  FFF7C353  475B              cmp     r5, r11
  FFF7C355  FCDB43            scltu.l r4
  FFF7C358  4B41              add     r4, r1
  FFF7C35A  4319              sub     r1, r9
  FFF7C35C  435B              sub     r5, r11
  FFF7C35E  6DA9              shll    #1Ah, r9
  FFF7C360  686B              shlr    #6, r11
  FFF7C362  57B9              or      r11, r9
  FFF7C364  FD8187            shlr    #1, r8, r7
  FFF7C367  EF92              mov.l   r9, r2
  FFF7C369  EF71              mov.l   r7, r1
  FFF7C36B  39BAFE            bsr.w   sub_FFF7C225  ; XREF OUT: 0xFFF7C225:sub_FFF7C225
  FFF7C36E  FF3579            mul     r7, r9, r5
  FFF7C371  FDB912            shar    #19h, r1, r2
  FFF7C374  6C71              shll    #7, r1
  FFF7C376  6995              shlr    #19h, r5
  FFF7C378  6604              mov.l   #0, r4
  FFF7C37A  5751              or      r5, r1
  FFF7C37C  4B62              add     r6, r2
  FFF7C37E  5741              or      r4, r1
  FFF7C380  6502              or      #0, r2
  FFF7C382  3F6B06            rtsd    #18h, r6-r11
