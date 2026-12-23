; ============================================================================
; Function: sub_FFF6C319
; Address:  0xFFF6C319 - 0xFFF6C3CA (size=177 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6C734 (sub_FFF6C663) [Code_Near_Call]
;   <- 0xFFF6C860 (sub_FFF6C83B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF6C24B (sub_FFF6C24B) [Code_Near_Call]
;   -> 0xFFF6C2C9 (sub_FFF6C2C9) [Code_Near_Call]
; ============================================================================

sub_FFF6C319:
  ; XREF IN: 0xFFF6C734(Code_Near_Call), 0xFFF6C860(Code_Near_Call)
  FFF6C319  6E6B              pushm   r6-r11
  FFF6C31B  7100E0            add     #-20h, sp, sp
  FFF6C31E  5825              movu.b  [r2], r5
  FFF6C320  EF3A              mov.l   r3, r10
  FFF6C322  EF26              mov.l   r2, r6
  FFF6C324  EF19              mov.l   r1, r9
  FFF6C326  EF47              mov.l   r4, r7
  FFF6C328  590B3C            movu.b  20h+arg_0[sp], r11
  FFF6C32B  6608              mov.l   #0, r8
  FFF6C32D  755531            cmp     #31h, r5 ; '1'
  FFF6C330  2A19              bgt.b   loc_FFF6C349  ; XREF OUT: 0xFFF6C349:loc_FFF6C349
  FFF6C332  B06D              movu.b  1[r6], r5
  FFF6C334  755512            cmp     #12h, r5
  FFF6C337  2A12              bgt.b   loc_FFF6C349  ; XREF OUT: 0xFFF6C349:loc_FFF6C349
  FFF6C339  B0E5              movu.b  2[r6], r5
  FFF6C33B  755599            cmp     #-67h, r5
  FFF6C33E  2A0B              bgt.b   loc_FFF6C349  ; XREF OUT: 0xFFF6C349:loc_FFF6C349
  FFF6C340  EF01              mov.l   sp, r1
  FFF6C342  6633              mov.l   #3, r3
  FFF6C344  EF62              mov.l   r6, r2
  FFF6C346  7F8F              smovf
  FFF6C348  08                bra.s   loc_FFF6C350  ; XREF OUT: 0xFFF6C350:loc_FFF6C350
loc_FFF6C349:
  ; XREF IN: 0xFFF6C330(Code_Near_Jump), 0xFFF6C337(Code_Near_Jump), 0xFFF6C33E(Code_Near_Jump)
  FFF6C349  F8090201          mov.w   #102h, 20h+var_20[sp]
  FFF6C34D  3C0200            mov.b   #0, 20h+var_1E[sp]
loc_FFF6C350:
  ; XREF IN: 0xFFF6C348(Code_Near_Jump)
  FFF6C350  6040              sub     #4, sp
  FFF6C352  D307              mov.w   r7, 24h+var_24[sp]
  FFF6C354  710304            add     #24h+var_20, sp, r3
  FFF6C357  710208            add     #24h+var_1C, sp, r2
  FFF6C35A  71010C            add     #24h+var_18, sp, r1
  FFF6C35D  EFA4              mov.l   r10, r4
  FFF6C35F  059D08FF          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF6C363  6240              add     #4, sp
  FFF6C365  5865              movu.b  [r6], r5
  FFF6C367  755531            cmp     #31h, r5 ; '1'
  FFF6C36A  2A10              bgt.b   loc_FFF6C37A  ; XREF OUT: 0xFFF6C37A:loc_FFF6C37A
  FFF6C36C  B06D              movu.b  1[r6], r5
  FFF6C36E  755512            cmp     #12h, r5
  FFF6C371  2A09              bgt.b   loc_FFF6C37A  ; XREF OUT: 0xFFF6C37A:loc_FFF6C37A
  FFF6C373  B0E5              movu.b  2[r6], r5
  FFF6C375  755599            cmp     #-67h, r5
  FFF6C378  2B0B              ble.b   loc_FFF6C383  ; XREF OUT: 0xFFF6C383:loc_FFF6C383
loc_FFF6C37A:
  ; XREF IN: 0xFFF6C36A(Code_Near_Jump), 0xFFF6C371(Code_Near_Jump)
  FFF6C37A  710108            add     #20h+var_18, sp, r1
  FFF6C37D  6633              mov.l   #3, r3
  FFF6C37F  EF62              mov.l   r6, r2
  FFF6C381  7F8F              smovf
loc_FFF6C383:
  ; XREF IN: 0xFFF6C378(Code_Near_Jump)
  FFF6C383  710208            add     #20h+var_18, sp, r2
  FFF6C386  71010C            add     #20h+var_14, sp, r1
  FFF6C389  EFB3              mov.l   r11, r3
  FFF6C38B  39C0FE            bsr.w   sub_FFF6C24B  ; XREF OUT: 0xFFF6C24B:sub_FFF6C24B
  FFF6C38E  EF16              mov.l   r1, r6
  FFF6C390  710204            add     #20h+var_1C, sp, r2
  FFF6C393  710118            add     #20h+var_8, sp, r1
  FFF6C396  3933FF            bsr.w   sub_FFF6C2C9  ; XREF OUT: 0xFFF6C2C9:sub_FFF6C2C9
  FFF6C399  711700            add     #0, r1, r7
  FFF6C39C  2029              beq.b   loc_FFF6C3C5  ; XREF OUT: 0xFFF6C3C5:loc_FFF6C3C5
  FFF6C39E  71020C            add     #20h+var_14, sp, r2
  FFF6C3A1  EF63              mov.l   r6, r3
  FFF6C3A3  EF91              mov.l   r9, r1
  FFF6C3A5  7F8F              smovf
  FFF6C3A7  6106              cmp     #0, r6
  FFF6C3A9  200F              beq.b   loc_FFF6C3B8  ; XREF OUT: 0xFFF6C3B8:loc_FFF6C3B8
  FFF6C3AB  754520            mov.l   #20h, r5 ; ' '
  FFF6C3AE  FE0695            mov.b   r5, [r6, r9]
  FFF6C3B1  716501            add     #1, r6, r5
  FFF6C3B4  4B59              add     r5, r9
  FFF6C3B6  6618              mov.l   #1, r8
loc_FFF6C3B8:
  ; XREF IN: 0xFFF6C3A9(Code_Near_Jump)
  FFF6C3B8  710218            add     #20h+var_8, sp, r2
  FFF6C3BB  EF73              mov.l   r7, r3
  FFF6C3BD  EF91              mov.l   r9, r1
  FFF6C3BF  7F8F              smovf
  FFF6C3C1  4B76              add     r7, r6
  FFF6C3C3  4B68              add     r6, r8
loc_FFF6C3C5:
  ; XREF IN: 0xFFF6C39C(Code_Near_Jump)
  FFF6C3C5  5B81              movu.b  r8, r1
  FFF6C3C7  3F6B0E            rtsd    #38h, r6-r11
