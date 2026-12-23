; ============================================================================
; Function: sub_FFF5A21E
; Address:  0xFFF5A21E - 0xFFF5A396 (size=376 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57D87 (sub_FFF57D52) [Code_Near_Call]
; Callees (19):
;   -> 0xFFF35CF3 (sub_FFF35CF3) [Code_Near_Call]
;   -> 0xFFF5A5C4 (sub_FFF5A5C4) [Code_Near_Call]
;   -> 0xFFF59D8B (sub_FFF59D8B) [Code_Near_Call]
;   -> 0xFFF5A149 (sub_FFF5A149) [Code_Near_Call]
;   -> 0xFFF59E12 (sub_FFF59E12) [Code_Near_Call]
;   -> 0xFFF59E9F (sub_FFF59E9F) [Code_Near_Call]
;   -> 0xFFF59EE6 (sub_FFF59EE6) [Code_Near_Call]
;   -> 0xFFF59DEB (sub_FFF59DEB) [Code_Near_Call]
;   -> 0xFFF59DC8 (sub_FFF59DC8) [Code_Near_Call]
;   -> 0xFFF5A09C (sub_FFF5A09C) [Code_Near_Call]
;   -> 0xFFF5A0B5 (sub_FFF5A0B5) [Code_Near_Call]
;   -> 0xFFF5A0CF (sub_FFF5A0CF) [Code_Near_Call]
;   -> 0xFFF59B9F (sub_FFF59B9F) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5A161 (sub_FFF5A161) [Code_Near_Call]
;   -> 0xFFF59EF6 (sub_FFF59EF6) [Code_Near_Call]
;   -> 0xFFF5A103 (sub_FFF5A103) [Code_Near_Call]
;   -> 0xFFF5A131 (sub_FFF5A131) [Code_Near_Call]
;   -> 0xFFF5A1A2 (sub_FFF5A1A2) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD7E: '                    '
; ============================================================================

sub_FFF5A21E:
  ; XREF IN: 0xFFF57D87(Code_Near_Call)
  FFF5A21E  6E6C              pushm   r6-r12
  FFF5A220  7100BC            add     #-44h, sp, sp
  FFF5A223  EF1A              mov.l   r1, r10
  FFF5A225  5B2B              movu.b  r2, r11
  FFF5A227  FBC20CD00000      mov.l   #byte_D00C, r12  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF5A22D  0D                bra.s   loc_FFF5A232  ; XREF OUT: 0xFFF5A232:loc_FFF5A232
loc_FFF5A22E:
  ; XREF IN: 0xFFF5A237(Code_Near_Jump)
  FFF5A22E  05C5BAFD          bsr.a   sub_FFF35CF3  ; XREF OUT: 0xFFF35CF3:sub_FFF35CF3
loc_FFF5A232:
  ; XREF IN: 0xFFF5A22D(Code_Near_Jump)
  FFF5A232  399203            bsr.w   sub_FFF5A5C4  ; XREF OUT: 0xFFF5A5C4:sub_FFF5A5C4
  FFF5A235  6101              cmp     #0, r1
  FFF5A237  21F7              bne.b   loc_FFF5A22E  ; XREF OUT: 0xFFF5A22E:loc_FFF5A22E
  FFF5A239  FB421BF70000      mov.l   #byte_F71B, r4  ; XREF OUT: 0x0000F71B:byte_F71B
  FFF5A23F  6608              mov.l   #0, r8
  FFF5A241  F84401            mov.b   #1, [r4]
  FFF5A244  EF81              mov.l   r8, r1
  FFF5A246  3945FB            bsr.w   sub_FFF59D8B  ; XREF OUT: 0xFFF59D8B:sub_FFF59D8B
  FFF5A249  EF16              mov.l   r1, r6
  FFF5A24B  EF19              mov.l   r1, r9
  FFF5A24D  EF01              mov.l   sp, r1
  FFF5A24F  754314            mov.l   #14h, r3
  FFF5A252  754220            mov.l   #20h, r2 ; ' '
  FFF5A255  7F88              sstr.b
  FFF5A257  7556FF            cmp     #-1, r6
  FFF5A25A  203E              beq.b   loc_FFF5A298  ; XREF OUT: 0xFFF5A298:loc_FFF5A298
  FFF5A25C  719201            add     #1, r9, r2
  FFF5A25F  710114            add     #44h+var_30, sp, r1
  FFF5A262  6674              mov.l   #7, r4
  FFF5A264  7543FF            mov.l   #-1, r3
  FFF5A267  5B22              movu.b  r2, r2
  FFF5A269  39E0FE            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
  FFF5A26C  FB4263FB0000      mov.l   #byte_FB63, r4  ; XREF OUT: 0x0000FB63:byte_FB63
  FFF5A272  5845              movu.b  [r4], r5
  FFF5A274  6115              cmp     #1, r5
  FFF5A276  1A                bne.s   loc_FFF5A280  ; XREF OUT: 0xFFF5A280:loc_FFF5A280
  FFF5A277  6601              mov.l   #0, r1
  FFF5A279  3999FB            bsr.w   sub_FFF59E12  ; XREF OUT: 0xFFF59E12:sub_FFF59E12
  FFF5A27C  6111              cmp     #1, r1
  FFF5A27E  2018              beq.b   loc_FFF5A296  ; XREF OUT: 0xFFF5A296:loc_FFF5A296
loc_FFF5A280:
  ; XREF IN: 0xFFF5A276(Code_Near_Jump)
  FFF5A280  7EA0              push.l  sp
  FFF5A282  710404            add     #48h+var_44, sp, r4
  FFF5A285  710304            add     #48h+var_44, sp, r3
  FFF5A288  710204            add     #48h+var_44, sp, r2
  FFF5A28B  710118            add     #48h+var_30, sp, r1
  FFF5A28E  3911FC            bsr.w   sub_FFF59E9F  ; XREF OUT: 0xFFF59E9F:sub_FFF59E9F
  FFF5A291  6240              add     #4, sp
  FFF5A293  6101              cmp     #0, r1
  FFF5A295  13                beq.s   loc_FFF5A298  ; XREF OUT: 0xFFF5A298:loc_FFF5A298
loc_FFF5A296:
  ; XREF IN: 0xFFF5A27E(Code_Near_Jump)
  FFF5A296  6618              mov.l   #1, r8
loc_FFF5A298:
  ; XREF IN: 0xFFF5A25A(Code_Near_Jump), 0xFFF5A295(Code_Near_Jump)
  FFF5A298  6607              mov.l   #0, r7
loc_FFF5A29A:
  ; XREF IN: 0xFFF5A360(Code_Near_Jump)
  FFF5A29A  FF26C7            add     r12, r7, r6
  FFF5A29D  5865              movu.b  [r6], r5
  FFF5A29F  7555FF            cmp     #-1, r5
  FFF5A2A2  3AB500            beq.w   loc_FFF5A357  ; XREF OUT: 0xFFF5A357:loc_FFF5A357
  FFF5A2A5  717201            add     #1, r7, r2
  FFF5A2A8  710114            add     #44h+var_30, sp, r1
  FFF5A2AB  6674              mov.l   #7, r4
  FFF5A2AD  7543FF            mov.l   #-1, r3
  FFF5A2B0  5B22              movu.b  r2, r2
  FFF5A2B2  3997FE            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
  FFF5A2B5  EFA2              mov.l   r10, r2
  FFF5A2B7  710114            add     #44h+var_30, sp, r1
  FFF5A2BA  392CFC            bsr.w   sub_FFF59EE6  ; XREF OUT: 0xFFF59EE6:sub_FFF59EE6
  FFF5A2BD  6101              cmp     #0, r1
  FFF5A2BF  3A9800            beq.w   loc_FFF5A357  ; XREF OUT: 0xFFF5A357:loc_FFF5A357
  FFF5A2C2  5865              movu.b  [r6], r5
  FFF5A2C4  6105              cmp     #0, r5
  FFF5A2C6  2B1B              ble.b   loc_FFF5A2E1  ; XREF OUT: 0xFFF5A2E1:loc_FFF5A2E1
  FFF5A2C8  6118              cmp     #1, r8
  FFF5A2CA  1E                bne.s   loc_FFF5A2D0  ; XREF OUT: 0xFFF5A2D0:loc_FFF5A2D0
  FFF5A2CB  EF91              mov.l   r9, r1
  FFF5A2CD  391EFB            bsr.w   sub_FFF59DEB  ; XREF OUT: 0xFFF59DEB:sub_FFF59DEB
loc_FFF5A2D0:
  ; XREF IN: 0xFFF5A2CA(Code_Near_Jump)
  FFF5A2D0  EF71              mov.l   r7, r1
  FFF5A2D2  3919FB            bsr.w   sub_FFF59DEB  ; XREF OUT: 0xFFF59DEB:sub_FFF59DEB
  FFF5A2D5  EF71              mov.l   r7, r1
  FFF5A2D7  39F1FA            bsr.w   sub_FFF59DC8  ; XREF OUT: 0xFFF59DC8:sub_FFF59DC8
  FFF5A2DA  EFC1              mov.l   r12, r1
  FFF5A2DC  6672              mov.l   #7, r2
  FFF5A2DE  39BEFD            bsr.w   sub_FFF5A09C  ; XREF OUT: 0xFFF5A09C:sub_FFF5A09C
loc_FFF5A2E1:
  ; XREF IN: 0xFFF5A2C6(Code_Near_Jump)
  FFF5A2E1  6601              mov.l   #0, r1
  FFF5A2E3  39A8FA            bsr.w   sub_FFF59D8B  ; XREF OUT: 0xFFF59D8B:sub_FFF59D8B
  FFF5A2E6  6211              add     #1, r1
  FFF5A2E8  5B17              movu.b  r1, r7
  FFF5A2EA  6672              mov.l   #7, r2
  FFF5A2EC  EF71              mov.l   r7, r1
  FFF5A2EE  39C7FD            bsr.w   sub_FFF5A0B5  ; XREF OUT: 0xFFF5A0B5:sub_FFF5A0B5
  FFF5A2F1  47B1              cmp     r11, r1
  FFF5A2F3  12                beq.s   loc_FFF5A2FD  ; XREF OUT: 0xFFF5A2FD:loc_FFF5A2FD
  FFF5A2F4  6673              mov.l   #7, r3
  FFF5A2F6  EFB1              mov.l   r11, r1
  FFF5A2F8  EF72              mov.l   r7, r2
  FFF5A2FA  39D5FD            bsr.w   sub_FFF5A0CF  ; XREF OUT: 0xFFF5A0CF:sub_FFF5A0CF
loc_FFF5A2FD:
  ; XREF IN: 0xFFF5A2F3(Code_Near_Jump)
  FFF5A2FD  7171FF            add     #-1, r7, r1
  FFF5A300  EFA2              mov.l   r10, r2
  FFF5A302  5B11              movu.b  r1, r1
  FFF5A304  71A628            add     #28h, r10, r6 ; '('
  FFF5A307  3998F8            bsr.w   sub_FFF59B9F  ; XREF OUT: 0xFFF59B9F:sub_FFF59B9F
  FFF5A30A  EF62              mov.l   r6, r2
  FFF5A30C  71013C            add     #44h+var_8, sp, r1
  FFF5A30F  6633              mov.l   #3, r3
  FFF5A311  05EA1202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5A315  6101              cmp     #0, r1
  FFF5A317  200D              beq.b   loc_FFF5A324  ; XREF OUT: 0xFFF5A324:loc_FFF5A324
  FFF5A319  EF61              mov.l   r6, r1
  FFF5A31B  6674              mov.l   #7, r4
  FFF5A31D  6653              mov.l   #5, r3
  FFF5A31F  EF72              mov.l   r7, r2
  FFF5A321  3940FE            bsr.w   sub_FFF5A161  ; XREF OUT: 0xFFF5A161:sub_FFF5A161
loc_FFF5A324:
  ; XREF IN: 0xFFF5A317(Code_Near_Jump)
  FFF5A324  71A62B            add     #2Bh, r10, r6 ; '+'
  FFF5A327  EF62              mov.l   r6, r2
  FFF5A329  71013F            add     #44h+var_5, sp, r1
  FFF5A32C  6633              mov.l   #3, r3
  FFF5A32E  05CD1202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5A332  6101              cmp     #0, r1
  FFF5A334  200D              beq.b   loc_FFF5A341  ; XREF OUT: 0xFFF5A341:loc_FFF5A341
  FFF5A336  6674              mov.l   #7, r4
  FFF5A338  EF61              mov.l   r6, r1
  FFF5A33A  EF43              mov.l   r4, r3
  FFF5A33C  EF72              mov.l   r7, r2
  FFF5A33E  3923FE            bsr.w   sub_FFF5A161  ; XREF OUT: 0xFFF5A161:sub_FFF5A161
loc_FFF5A341:
  ; XREF IN: 0xFFF5A334(Code_Near_Jump)
  FFF5A341  AB84              mov.l   44h+var_C[sp], r4
  FFF5A343  0685A409          cmp     24h[r10].l, r4
  FFF5A347  202D              beq.b   loc_FFF5A374  ; XREF OUT: 0xFFF5A374:loc_FFF5A374
  FFF5A349  71A124            add     #24h, r10, r1 ; '$'
  FFF5A34C  6674              mov.l   #7, r4
  FFF5A34E  6663              mov.l   #6, r3
  FFF5A350  EF72              mov.l   r7, r2
  FFF5A352  390FFE            bsr.w   sub_FFF5A161  ; XREF OUT: 0xFFF5A161:sub_FFF5A161
  FFF5A355  2E1F              bra.b   loc_FFF5A374  ; XREF OUT: 0xFFF5A374:loc_FFF5A374
loc_FFF5A357:
  ; XREF IN: 0xFFF5A2A2(Code_Near_Jump), 0xFFF5A2BF(Code_Near_Jump)
  FFF5A357  6217              add     #1, r7
  FFF5A359  5B77              movu.b  r7, r7
  FFF5A35B  755732            cmp     #32h, r7 ; '2'
  FFF5A35E  2205              bgeu.b  loc_FFF5A363  ; XREF OUT: 0xFFF5A363:loc_FFF5A363
  FFF5A360  383AFF            bra.w   loc_FFF5A29A  ; XREF OUT: 0xFFF5A29A:loc_FFF5A29A
loc_FFF5A363:
  ; XREF IN: 0xFFF5A35E(Code_Near_Jump)
  FFF5A363  6118              cmp     #1, r8
  FFF5A365  1E                bne.s   loc_FFF5A36B  ; XREF OUT: 0xFFF5A36B:loc_FFF5A36B
  FFF5A366  EF91              mov.l   r9, r1
  FFF5A368  3983FA            bsr.w   sub_FFF59DEB  ; XREF OUT: 0xFFF59DEB:sub_FFF59DEB
loc_FFF5A36B:
  ; XREF IN: 0xFFF5A365(Code_Near_Jump)
  FFF5A36B  EFA1              mov.l   r10, r1
  FFF5A36D  EFB2              mov.l   r11, r2
  FFF5A36F  3987FB            bsr.w   sub_FFF59EF6  ; XREF OUT: 0xFFF59EF6:sub_FFF59EF6
  FFF5A372  EF17              mov.l   r1, r7
loc_FFF5A374:
  ; XREF IN: 0xFFF5A347(Code_Near_Jump), 0xFFF5A355(Code_Near_Jump)
  FFF5A374  FB127ECDF9FF      mov.l   #unk_FFF9CD7E, r1  ; XREF OUT: 0xFFF9CD7E:unk_FFF9CD7E
  FFF5A37A  6673              mov.l   #7, r3
  FFF5A37C  EF72              mov.l   r7, r2
  FFF5A37E  3985FD            bsr.w   sub_FFF5A103  ; XREF OUT: 0xFFF5A103:sub_FFF5A103
  FFF5A381  FB1292CDF9FF      mov.l   #off_FFF9CD92, r1  ; XREF OUT: 0xFFF9CD92:off_FFF9CD92
  FFF5A387  6673              mov.l   #7, r3
  FFF5A389  EF72              mov.l   r7, r2
  FFF5A38B  39A6FD            bsr.w   sub_FFF5A131  ; XREF OUT: 0xFFF5A131:sub_FFF5A131
  FFF5A38E  EF71              mov.l   r7, r1
  FFF5A390  3912FE            bsr.w   sub_FFF5A1A2  ; XREF OUT: 0xFFF5A1A2:sub_FFF5A1A2
  FFF5A393  3F6C18            rtsd    #60h, r6-r12
