; ============================================================================
; Function: sub_FFF7C462
; Address:  0xFFF7C462 - 0xFFF7C53E (size=220 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF7B468 (sub_FFF7B389) [Code_Near_Call]
;   <- 0xFFF7B5CE (sub_FFF7B4D3) [Code_Near_Call]
;   <- 0xFFF7C53E (sub_FFF7C53E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Jump]
; ============================================================================

sub_FFF7C462:
  ; XREF IN: 0xFFF7B468(Code_Near_Call), 0xFFF7B5CE(Code_Near_Call), 0xFFF7C53E(Code_Near_Call)
  FFF7C462  6E6B              pushm   r6-r11
  FFF7C464  7100F0            add     #-10h, sp, sp
  FFF7C467  EF24              mov.l   r2, r4
  FFF7C469  EF13              mov.l   r1, r3
  FFF7C46B  05EEF8FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C46F  FB62D080F8FF      mov.l   #unk_FFF880D0, r6  ; XREF OUT: 0xFFF880D0:unk_FFF880D0
  FFF7C475  E46002            mov.l   [r6], 10h+var_8[sp]
  FFF7C478  E5600103          mov.l   4[r6], 10h+var_4[sp]
  FFF7C47C  E302              mov.l   r2, 10h+var_10[sp]
  FFF7C47E  A009              mov.l   r1, 10h+var_C[sp]
  FFF7C480  6286              add     #8, r6
  FFF7C482  A882              mov.l   10h+var_8[sp], r2
  FFF7C484  A889              mov.l   10h+var_4[sp], r1
  FFF7C486  EC04              mov.l   10h+var_10[sp], r4
  FFF7C488  A80B              mov.l   10h+var_C[sp], r3
  FFF7C48A  EC68              mov.l   [r6], r8
  FFF7C48C  A86F              mov.l   4[r6], r7
  FFF7C48E  05CBF8FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C492  EF13              mov.l   r1, r3
  FFF7C494  EF24              mov.l   r2, r4
  FFF7C496  EF82              mov.l   r8, r2
  FFF7C498  EF71              mov.l   r7, r1
  FFF7C49A  05A1F3FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C49E  6286              add     #8, r6
  FFF7C4A0  EC04              mov.l   10h+var_10[sp], r4
  FFF7C4A2  A80B              mov.l   10h+var_C[sp], r3
  FFF7C4A4  EC68              mov.l   [r6], r8
  FFF7C4A6  A86F              mov.l   4[r6], r7
  FFF7C4A8  05B1F8FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C4AC  EF13              mov.l   r1, r3
  FFF7C4AE  EF24              mov.l   r2, r4
  FFF7C4B0  EF82              mov.l   r8, r2
  FFF7C4B2  EF71              mov.l   r7, r1
  FFF7C4B4  0587F3FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C4B8  6286              add     #8, r6
  FFF7C4BA  EC04              mov.l   10h+var_10[sp], r4
  FFF7C4BC  A80B              mov.l   10h+var_C[sp], r3
  FFF7C4BE  EC68              mov.l   [r6], r8
  FFF7C4C0  A86F              mov.l   4[r6], r7
  FFF7C4C2  0597F8FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C4C6  EF13              mov.l   r1, r3
  FFF7C4C8  EF24              mov.l   r2, r4
  FFF7C4CA  EF82              mov.l   r8, r2
  FFF7C4CC  EF71              mov.l   r7, r1
  FFF7C4CE  056DF3FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C4D2  716508            add     #8, r6, r5
  FFF7C4D5  EC04              mov.l   10h+var_10[sp], r4
  FFF7C4D7  A80B              mov.l   10h+var_C[sp], r3
  FFF7C4D9  EC57              mov.l   [r5], r7
  FFF7C4DB  A85E              mov.l   4[r5], r6
  FFF7C4DD  A082              mov.l   r2, 10h+var_8[sp]
  FFF7C4DF  A089              mov.l   r1, 10h+var_4[sp]
  FFF7C4E1  ED5B04            mov.l   10h[r5], r11
  FFF7C4E4  ED5A05            mov.l   14h[r5], r10
  FFF7C4E7  ED5902            mov.l   8[r5], r9
  FFF7C4EA  ED5803            mov.l   0Ch[r5], r8
  FFF7C4ED  056CF8FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C4F1  EF13              mov.l   r1, r3
  FFF7C4F3  EF24              mov.l   r2, r4
  FFF7C4F5  EF72              mov.l   r7, r2
  FFF7C4F7  EF61              mov.l   r6, r1
  FFF7C4F9  0542F3FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C4FD  EC04              mov.l   10h+var_10[sp], r4
  FFF7C4FF  A80B              mov.l   10h+var_C[sp], r3
  FFF7C501  0558F8FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C505  EF13              mov.l   r1, r3
  FFF7C507  EF24              mov.l   r2, r4
  FFF7C509  EF92              mov.l   r9, r2
  FFF7C50B  EF81              mov.l   r8, r1
  FFF7C50D  052EF3FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C511  EC04              mov.l   10h+var_10[sp], r4
  FFF7C513  A80B              mov.l   10h+var_C[sp], r3
  FFF7C515  0544F8FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C519  EF13              mov.l   r1, r3
  FFF7C51B  EF24              mov.l   r2, r4
  FFF7C51D  EFB2              mov.l   r11, r2
  FFF7C51F  EFA1              mov.l   r10, r1
  FFF7C521  051AF3FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C525  EC04              mov.l   10h+var_10[sp], r4
  FFF7C527  A80B              mov.l   10h+var_C[sp], r3
  FFF7C529  0530F8FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C52D  6603              mov.l   #0, r3
  FFF7C52F  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7C535  710010            add     #10h, sp, sp
  FFF7C538  6F6B              popm    r6-r11
  FFF7C53A  0401F3FF          bra.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
