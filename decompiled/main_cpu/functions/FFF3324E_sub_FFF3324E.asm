; ============================================================================
; Function: sub_FFF3324E
; Address:  0xFFF3324E - 0xFFF33411 (size=451 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2693B (sub_FFF268D9) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF6B488 (sub_FFF6B488) [Code_Near_Call]
;   -> 0xFFF33178 (sub_FFF33178) [Code_Near_Call]
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF33195 (sub_FFF33195) [Code_Near_Call]
;   -> 0xFFF331AB (sub_FFF331AB) [Code_Near_Call]
;   -> 0xFFF3314A (sub_FFF3314A) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; ============================================================================

sub_FFF3324E:
  ; XREF IN: 0xFFF2693B(Code_Near_Call)
  FFF3324E  6E6D              pushm   r6-r13
  FFF33250  7100E4            add     #-1Ch, sp, sp
  FFF33253  FB527AAF0000      mov.l   #byte_AF7A, r5  ; XREF OUT: 0x0000AF7A:byte_AF7A
  FFF33259  5854              movu.b  [r5], r4
  FFF3325B  FBB23FB40000      mov.l   #byte_B43F, r11  ; XREF OUT: 0x0000B43F:byte_B43F
  FFF33261  6214              add     #1, r4
  FFF33263  FB527BAF0000      mov.l   #byte_AF7B, r5  ; XREF OUT: 0x0000AF7B:byte_AF7B
  FFF33269  C3B4              mov.b   r4, [r11]
  FFF3326B  5854              movu.b  [r5], r4
  FFF3326D  71B603            add     #3, r11, r6
  FFF33270  6214              add     #1, r4
  FFF33272  C7B401            mov.b   r4, 1[r11]
  FFF33275  F9B40204          mov.b   #4, 2[r11]
  FFF33279  EF61              mov.l   r6, r1
  FFF3327B  754313            mov.l   #13h, r3
  FFF3327E  754220            mov.l   #20h, r2 ; ' '
  FFF33281  660A              mov.l   #0, r10
  FFF33283  7F88              sstr.b
  FFF33285  71B116            add     #16h, r11, r1
  FFF33288  66C3              mov.l   #0Ch, r3
  FFF3328A  754220            mov.l   #20h, r2 ; ' '
  FFF3328D  A109              mov.l   r1, 1Ch+var_8[sp]
  FFF3328F  7F88              sstr.b
  FFF33291  71BD22            add     #22h, r11, r13 ; '"'
  FFF33294  EFD1              mov.l   r13, r1
  FFF33296  66A3              mov.l   #0Ah, r3
  FFF33298  754220            mov.l   #20h, r2 ; ' '
  FFF3329B  7F88              sstr.b
  FFF3329D  71B12C            add     #2Ch, r11, r1 ; ','
  FFF332A0  6683              mov.l   #8, r3
  FFF332A2  754220            mov.l   #20h, r2 ; ' '
  FFF332A5  A181              mov.l   r1, 1Ch+var_4[sp]
  FFF332A7  7F88              sstr.b
  FFF332A9  EF01              mov.l   sp, r1
  FFF332AB  66C3              mov.l   #0Ch, r3
  FFF332AD  754220            mov.l   #20h, r2 ; ' '
  FFF332B0  7F88              sstr.b
  FFF332B2  05D68103          bsr.a   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF332B6  6644              mov.l   #4, r4
  FFF332B8  EF15              mov.l   r1, r5
  FFF332BA  FC2345            div     r4, r5
  FFF332BD  4F45              mul     r4, r5
  FFF332BF  FF0C51            sub     r5, r1, r12
  FFF332C2  FB12591C0100      mov.l   #byte_11C59, r1  ; XREF OUT: 0x00011C59:byte_11C59
  FFF332C8  EFA2              mov.l   r10, r2
  FFF332CA  FB36FF            mov.l   #-1, r3
  FFF332CD  7F80              suntil.b
  FFF332CF  FB26FE            mov.l   #-2, r2
  FFF332D2  4332              sub     r3, r2
  FFF332D4  5B25              movu.b  r2, r5
  FFF332D6  FD745513          min     #13h, r5
  FFF332DA  FB22591C0100      mov.l   #byte_11C59, r2  ; XREF OUT: 0x00011C59:byte_11C59
  FFF332E0  EF61              mov.l   r6, r1
  FFF332E2  5B53              movu.b  r5, r3
  FFF332E4  3994FE            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF332E7  FB4214210000      mov.l   #byte_2114, r4  ; XREF OUT: 0x00002114:byte_2114
  FFF332ED  EC48              mov.l   [r4], r8
  FFF332EF  EFA9              mov.l   r10, r9
  FFF332F1  68A8              shlr    #0Ah, r8
  FFF332F3  76080004          cmp     #400h, r8
  FFF332F7  2310              bltu.b  loc_FFF33307  ; XREF OUT: 0xFFF33307:loc_FFF33307
  FFF332F9  68A8              shlr    #0Ah, r8
  FFF332FB  6619              mov.l   #1, r9
  FFF332FD  76080004          cmp     #400h, r8
  FFF33301  2306              bltu.b  loc_FFF33307  ; XREF OUT: 0xFFF33307:loc_FFF33307
  FFF33303  68A8              shlr    #0Ah, r8
  FFF33305  6629              mov.l   #2, r9
loc_FFF33307:
  ; XREF IN: 0xFFF332F7(Code_Near_Jump), 0xFFF33301(Code_Near_Jump)
  FFF33307  6108              cmp     #0, r8
  FFF33309  2110              bne.b   loc_FFF33319  ; XREF OUT: 0xFFF33319:loc_FFF33319
  FFF3330B  FB5210210000      mov.l   #byte_2110, r5  ; XREF OUT: 0x00002110:byte_2110
  FFF33311  EC52              mov.l   [r5], r2
  FFF33313  6102              cmp     #0, r2
  FFF33315  2013              beq.b   loc_FFF33328  ; XREF OUT: 0xFFF33328:loc_FFF33328
  FFF33317  6618              mov.l   #1, r8
loc_FFF33319:
  ; XREF IN: 0xFFF33309(Code_Near_Jump)
  FFF33319  FB5210210000      mov.l   #byte_2110, r5  ; XREF OUT: 0x00002110:byte_2110
  FFF3331F  EC52              mov.l   [r5], r2
  FFF33321  7702FFFF00        cmp     #0FFFFh, r2
  FFF33326  206D              beq.b   loc_FFF33393  ; XREF OUT: 0xFFF33393:loc_FFF33393
loc_FFF33328:
  ; XREF IN: 0xFFF33315(Code_Near_Jump)
  FFF33328  71010C            add     #1Ch+var_10, sp, r1
  FFF3332B  5F22              movu.w  r2, r2
  FFF3332D  05B576FE          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF33331  71020C            add     #1Ch+var_10, sp, r2
  FFF33334  710110            add     #1Ch+var_C, sp, r1
  FFF33337  6623              mov.l   #2, r3
  FFF33339  059979FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF3333D  6602              mov.l   #0, r2
  FFF3333F  710410            add     #1Ch+var_C, sp, r4
loc_FFF33342:
  ; XREF IN: 0xFFF3334F(Code_Near_Jump)
  FFF33342  FECA45            movu.b  [r10, r4], r5
  FFF33345  755530            cmp     #30h, r5 ; '0'
  FFF33348  19                bne.s   loc_FFF33351  ; XREF OUT: 0xFFF33351:loc_FFF33351
  FFF33349  621A              add     #1, r10
  FFF3334B  5BAA              movu.b  r10, r10
  FFF3334D  613A              cmp     #3, r10
  FFF3334F  23F3              bltu.b  loc_FFF33342  ; XREF OUT: 0xFFF33342:loc_FFF33342
loc_FFF33351:
  ; XREF IN: 0xFFF33348(Code_Near_Jump), 0xFFF33368(Code_Near_Jump)
  FFF33351  5B22              movu.b  r2, r2
  FFF33353  FF2602            add     sp, r2, r6
  FFF33356  712701            add     #1, r2, r7
  FFF33359  614A              cmp     #4, r10
  FFF3335B  220F              bgeu.b  loc_FFF3336A  ; XREF OUT: 0xFFF3336A:loc_FFF3336A
  FFF3335D  FECA45            movu.b  [r10, r4], r5
  FFF33360  621A              add     #1, r10
  FFF33362  C365              mov.b   r5, [r6]
  FFF33364  5BAA              movu.b  r10, r10
  FFF33366  EF72              mov.l   r7, r2
  FFF33368  2EE9              bra.b   loc_FFF33351  ; XREF OUT: 0xFFF33351:loc_FFF33351
loc_FFF3336A:
  ; XREF IN: 0xFFF3335B(Code_Near_Jump)
  FFF3336A  EF01              mov.l   sp, r1
  FFF3336C  3929FE            bsr.w   sub_FFF33195  ; XREF OUT: 0xFFF33195:sub_FFF33195
  FFF3336F  F86428            mov.b   #28h, [r6] ; '('
  FFF33372  6040              sub     #4, sp
  FFF33374  710104            add     #20h+var_1C, sp, r1
  FFF33377  5B77              movu.b  r7, r7
  FFF33379  F80400            mov.b   #0, 20h+var_20[sp]
  FFF3337C  4B71              add     r7, r1
  FFF3337E  6604              mov.l   #0, r4
  FFF33380  EF82              mov.l   r8, r2
  FFF33382  EF93              mov.l   r9, r3
  FFF33384  3927FE            bsr.w   sub_FFF331AB  ; XREF OUT: 0xFFF331AB:sub_FFF331AB
  FFF33387  6240              add     #4, sp
  FFF33389  4B17              add     r1, r7
  FFF3338B  754529            mov.l   #29h, r5 ; ')'
  FFF3338E  5B77              movu.b  r7, r7
  FFF33390  FE0705            mov.b   r5, [r7, sp]
loc_FFF33393:
  ; XREF IN: 0xFFF33326(Code_Near_Jump)
  FFF33393  A909              mov.l   1Ch+var_8[sp], r1
  FFF33395  EF02              mov.l   sp, r2
  FFF33397  66C3              mov.l   #0Ch, r3
  FFF33399  7F8F              smovf
  FFF3339B  FB429AEBF9FF      mov.l   #unk_FFF9EB9A, r4  ; XREF OUT: 0xFFF9EB9A:unk_FFF9EB9A
  FFF333A1  D04D              mov.w   [r4], [r13]
  FFF333A3  5BC5              movu.b  r12, r5
  FFF333A5  FB623A150100      mov.l   #byte_1153A, r6  ; XREF OUT: 0x0001153A:byte_1153A
  FFF333AB  75151E            mul     #1Eh, r5
  FFF333AE  4B56              add     r5, r6
  FFF333B0  B762              movu.b  1Ch[r6], r2
  FFF333B2  71B124            add     #24h, r11, r1 ; '$'
  FFF333B5  6623              mov.l   #2, r3
  FFF333B7  3993FD            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
  FFF333BA  B6EA              movu.b  1Bh[r6], r2
  FFF333BC  F9B4262F          mov.b   #2Fh, 26h[r11] ; '/'
  FFF333C0  71B127            add     #27h, r11, r1 ; '''
  FFF333C3  6623              mov.l   #2, r3
  FFF333C5  3985FD            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
  FFF333C8  B6E2              movu.b  1Ah[r6], r2
  FFF333CA  F9B4292F          mov.b   #2Fh, 29h[r11] ; '/'
  FFF333CE  71B12A            add     #2Ah, r11, r1 ; '*'
  FFF333D1  6623              mov.l   #2, r3
  FFF333D3  3977FD            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
  FFF333D6  B662              movu.b  18h[r6], r2
  FFF333D8  A981              mov.l   1Ch+var_4[sp], r1
  FFF333DA  6623              mov.l   #2, r3
  FFF333DC  396EFD            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
  FFF333DF  59B52C            movu.b  2Ch[r11], r5
  FFF333E2  61F5              cmp     #0Fh, r5
  FFF333E4  1D                bne.s   loc_FFF333E9  ; XREF OUT: 0xFFF333E9:loc_FFF333E9
  FFF333E5  F9B42C04          mov.b   #4, 2Ch[r11]
loc_FFF333E9:
  ; XREF IN: 0xFFF333E4(Code_Near_Jump)
  FFF333E9  B5EA              movu.b  17h[r6], r2
  FFF333EB  F9B42E3A          mov.b   #3Ah, 2Eh[r11] ; ':'
  FFF333EF  71B12F            add     #2Fh, r11, r1 ; '/'
  FFF333F2  6623              mov.l   #2, r3
  FFF333F4  3956FD            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
  FFF333F7  B5E2              movu.b  16h[r6], r2
  FFF333F9  F9B4313A          mov.b   #3Ah, 31h[r11] ; ':'
  FFF333FD  71B132            add     #32h, r11, r1 ; '2'
  FFF33400  6623              mov.l   #2, r3
  FFF33402  3948FD            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
  FFF33405  71B244            add     #44h, r11, r2 ; 'D'
  FFF33408  6621              mov.l   #2, r1
  FFF3340A  05151CFF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF3340E  3F6D0F            rtsd    #3Ch, r6-r13
