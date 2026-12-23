; ============================================================================
; Function: sub_FFF6A2BA
; Address:  0xFFF6A2BA - 0xFFF6A929 (size=1647 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1CD0C (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF28E72 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF29101 (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF29271 (sub_FFF29139) [Code_Near_Call]
; Callees (51):
;   -> 0xFFF68E05 (sub_FFF68E05) [Code_Near_Call]
;   -> 0xFFF69080 (sub_FFF69080) [Code_Near_Call]
;   -> 0xFFF691DF (sub_FFF691DF) [Code_Near_Call]
;   -> 0xFFF69424 (sub_FFF69424) [Code_Near_Call]
;   -> 0xFFF697B6 (sub_FFF697B6) [Code_Near_Call]
;   -> 0xFFF699BB (sub_FFF699BB) [Code_Near_Call]
;   -> 0xFFF69CA2 (sub_FFF69CA2) [Code_Near_Call]
;   -> 0xFFF69D19 (sub_FFF69D19) [Code_Near_Call]
;   -> 0xFFF69EFF (sub_FFF69EFF) [Code_Near_Call]
;   -> 0xFFF6A016 (sub_FFF6A016) [Code_Near_Call]
;   -> 0xFFF69FD6 (sub_FFF69FD6) [Code_Near_Call]
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5DF3C (sub_FFF5DF3C) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF6B488 (sub_FFF6B488) [Code_Near_Call]
;   -> 0xFFF6B945 (sub_FFF6B945) [Code_Near_Call]
;   -> 0xFFF65780 (sub_FFF65780) [Code_Near_Call]
;   -> 0xFFF6BA98 (sub_FFF6BA98) [Code_Near_Call]
;   -> 0xFFF6B9AB (sub_FFF6B9AB) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
;   -> 0xFFF6581B (sub_FFF6581B) [Code_Near_Call]
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Call]
;   -> 0xFFF5DD10 (sub_FFF5DD10) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF6F253 (sub_FFF6F253) [Code_Near_Call]
;   -> 0xFFF6D9C0 (sub_FFF6D9C0) [Code_Near_Call]
;   -> 0xFFF6F249 (sub_FFF6F249) [Code_Near_Call]
;   -> 0xFFF66283 (sub_FFF66283) [Code_Near_Call]
;   -> 0xFFF6F26B (sub_FFF6F26B) [Code_Near_Call]
;   -> 0xFFF6D9D8 (sub_FFF6D9D8) [Code_Near_Call]
;   -> 0xFFF5E064 (sub_FFF5E064) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF68BD5 (sub_FFF68BD5) [Code_Near_Call]
;   -> 0xFFF5E079 (sub_FFF5E079) [Code_Near_Call]
;   -> 0xFFF0D83B (sub_FFF0D83B) [Code_Near_Call]
;   -> 0xFFF0D799 (sub_FFF0D799) [Code_Near_Call]
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF64E63 (sub_FFF64E63) [Code_Near_Call]
;   -> 0xFFF6A105 (sub_FFF6A105) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF65FC9 (sub_FFF65FC9) [Code_Near_Call]
;   -> 0xFFF65F84 (sub_FFF65F84) [Code_Near_Call]
;   -> 0xFFF6BE08 (sub_FFF6BE08) [Code_Near_Call]
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF6A226 (sub_FFF6A226) [Code_Near_Call]
;   ... (1 more callees)
; Strings referenced (1):
;   0xFFF9F293: 'C:\\IC-7100\\Voice'
; ============================================================================

sub_FFF6A2BA:
  ; XREF IN: 0xFFF1CD0C(Code_Near_Call), 0xFFF28E72(Code_Near_Call), 0xFFF29101(Code_Near_Call), 0xFFF29271(Code_Near_Call)
  FFF6A2BA  6E69              pushm   r6-r9
  FFF6A2BC  7100E0            add     #-20h, sp, sp
  FFF6A2BF  FB92581C0100      mov.l   #byte_11C58, r9  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6A2C5  5891              movu.b  [r9], r1
  FFF6A2C7  393EEB            bsr.w   sub_FFF68E05  ; XREF OUT: 0xFFF68E05:sub_FFF68E05
  FFF6A2CA  C391              mov.b   r1, [r9]
  FFF6A2CC  39B4ED            bsr.w   sub_FFF69080  ; XREF OUT: 0xFFF69080:sub_FFF69080
  FFF6A2CF  C391              mov.b   r1, [r9]
  FFF6A2D1  390EEF            bsr.w   sub_FFF691DF  ; XREF OUT: 0xFFF691DF:sub_FFF691DF
  FFF6A2D4  C391              mov.b   r1, [r9]
  FFF6A2D6  394EF1            bsr.w   sub_FFF69424  ; XREF OUT: 0xFFF69424:sub_FFF69424
  FFF6A2D9  C391              mov.b   r1, [r9]
  FFF6A2DB  39DBF4            bsr.w   sub_FFF697B6  ; XREF OUT: 0xFFF697B6:sub_FFF697B6
  FFF6A2DE  C391              mov.b   r1, [r9]
  FFF6A2E0  39DBF6            bsr.w   sub_FFF699BB  ; XREF OUT: 0xFFF699BB:sub_FFF699BB
  FFF6A2E3  C391              mov.b   r1, [r9]
  FFF6A2E5  755130            cmp     #30h, r1 ; '0'
  FFF6A2E8  3A9200            beq.w   loc_FFF6A37A  ; XREF OUT: 0xFFF6A37A:loc_FFF6A37A
  FFF6A2EB  755118            cmp     #18h, r1
  FFF6A2EE  3AA800            beq.w   loc_FFF6A396  ; XREF OUT: 0xFFF6A396:loc_FFF6A396
loc_FFF6A2F1:
  ; XREF IN: 0xFFF6A380(Code_Near_Jump), 0xFFF6A393(Code_Near_Jump), 0xFFF6A3BD(Code_Near_Jump), 0xFFF6A3C7(Code_Near_Jump)
  FFF6A2F1  5895              movu.b  [r9], r5
  FFF6A2F3  755537            cmp     #37h, r5 ; '7'
  FFF6A2F6  3AD400            beq.w   loc_FFF6A3CA  ; XREF OUT: 0xFFF6A3CA:loc_FFF6A3CA
  FFF6A2F9  755520            cmp     #20h, r5 ; ' '
  FFF6A2FC  3A9601            beq.w   loc_FFF6A492  ; XREF OUT: 0xFFF6A492:loc_FFF6A492
loc_FFF6A2FF:
  ; XREF IN: 0xFFF6A470(Code_Near_Jump), 0xFFF6A484(Code_Near_Jump), 0xFFF6A489(Code_Near_Jump), 0xFFF6A48F(Code_Near_Jump), 0xFFF6A498(Code_Near_Jump), 0xFFF6A4CA(Code_Near_Jump), 0xFFF6A4D1(Code_Near_Jump)
  FFF6A2FF  5895              movu.b  [r9], r5
  FFF6A301  755538            cmp     #38h, r5 ; '8'
  FFF6A304  3AD001            beq.w   loc_FFF6A4D4  ; XREF OUT: 0xFFF6A4D4:loc_FFF6A4D4
loc_FFF6A307:
  ; XREF IN: 0xFFF6A518(Code_Near_Jump)
  FFF6A307  5891              movu.b  [r9], r1
  FFF6A309  3999F9            bsr.w   sub_FFF69CA2  ; XREF OUT: 0xFFF69CA2:sub_FFF69CA2
  FFF6A30C  C391              mov.b   r1, [r9]
  FFF6A30E  390BFA            bsr.w   sub_FFF69D19  ; XREF OUT: 0xFFF69D19:sub_FFF69D19
  FFF6A311  C391              mov.b   r1, [r9]
  FFF6A313  39ECFB            bsr.w   sub_FFF69EFF  ; XREF OUT: 0xFFF69EFF:sub_FFF69EFF
  FFF6A316  C391              mov.b   r1, [r9]
  FFF6A318  755131            cmp     #31h, r1 ; '1'
  FFF6A31B  3A0002            beq.w   loc_FFF6A51B  ; XREF OUT: 0xFFF6A51B:loc_FFF6A51B
  FFF6A31E  6151              cmp     #5, r1
  FFF6A320  3A1702            beq.w   loc_FFF6A537  ; XREF OUT: 0xFFF6A537:loc_FFF6A537
loc_FFF6A323:
  ; XREF IN: 0xFFF6A521(Code_Near_Jump), 0xFFF6A534(Code_Near_Jump), 0xFFF6A543(Code_Near_Jump), 0xFFF6A54D(Code_Near_Jump)
  FFF6A323  5895              movu.b  [r9], r5
  FFF6A325  755539            cmp     #39h, r5 ; '9'
  FFF6A328  3A2802            beq.w   loc_FFF6A550  ; XREF OUT: 0xFFF6A550:loc_FFF6A550
  FFF6A32B  755519            cmp     #19h, r5
  FFF6A32E  3AE502            beq.w   loc_FFF6A613  ; XREF OUT: 0xFFF6A613:loc_FFF6A613
loc_FFF6A331:
  ; XREF IN: 0xFFF6A56C(Code_Near_Jump), 0xFFF6A5F1(Code_Near_Jump), 0xFFF6A605(Code_Near_Jump), 0xFFF6A60A(Code_Near_Jump), 0xFFF6A610(Code_Near_Jump), 0xFFF6A62C(Code_Near_Jump), 0xFFF6A632(Code_Near_Jump), 0xFFF6A64D(Code_Near_Jump)
  FFF6A331  5895              movu.b  [r9], r5
  FFF6A333  755533            cmp     #33h, r5 ; '3'
  FFF6A336  3A1A03            beq.w   loc_FFF6A650  ; XREF OUT: 0xFFF6A650:loc_FFF6A650
  FFF6A339  75551B            cmp     #1Bh, r5
  FFF6A33C  3A6303            beq.w   loc_FFF6A69F  ; XREF OUT: 0xFFF6A69F:loc_FFF6A69F
loc_FFF6A33F:
  ; XREF IN: 0xFFF6A672(Code_Near_Jump), 0xFFF6A67B(Code_Near_Jump), 0xFFF6A684(Code_Near_Jump), 0xFFF6A68D(Code_Near_Jump), 0xFFF6A69C(Code_Near_Jump), 0xFFF6A6CC(Code_Near_Jump), 0xFFF6A6D2(Code_Near_Jump), 0xFFF6A6E5(Code_Near_Jump), ... (+1)
  FFF6A33F  5895              movu.b  [r9], r5
  FFF6A341  755534            cmp     #34h, r5 ; '4'
  FFF6A344  3ABC03            beq.w   loc_FFF6A700  ; XREF OUT: 0xFFF6A700:loc_FFF6A700
  FFF6A347  75551C            cmp     #1Ch, r5
  FFF6A34A  3A0504            beq.w   loc_FFF6A74F  ; XREF OUT: 0xFFF6A74F:loc_FFF6A74F
loc_FFF6A34D:
  ; XREF IN: 0xFFF6A72A(Code_Near_Jump), 0xFFF6A739(Code_Near_Jump), 0xFFF6A74C(Code_Near_Jump), 0xFFF6A755(Code_Near_Jump), 0xFFF6A77C(Code_Near_Jump), 0xFFF6A782(Code_Near_Jump), 0xFFF6A791(Code_Near_Jump), 0xFFF6A7A9(Code_Near_Jump)
  FFF6A34D  5891              movu.b  [r9], r1
  FFF6A34F  39C7FC            bsr.w   sub_FFF6A016  ; XREF OUT: 0xFFF6A016:sub_FFF6A016
  FFF6A352  EF14              mov.l   r1, r4
  FFF6A354  C391              mov.b   r1, [r9]
  FFF6A356  EF15              mov.l   r1, r5
  FFF6A358  755125            cmp     #25h, r1 ; '%'
  FFF6A35B  3A5104            beq.w   loc_FFF6A7AC  ; XREF OUT: 0xFFF6A7AC:loc_FFF6A7AC
loc_FFF6A35E:
  ; XREF IN: 0xFFF6A7B6(Code_Near_Jump)
  FFF6A35E  755532            cmp     #32h, r5 ; '2'
  FFF6A361  3A5804            beq.w   loc_FFF6A7B9  ; XREF OUT: 0xFFF6A7B9:loc_FFF6A7B9
loc_FFF6A364:
  ; XREF IN: 0xFFF6A7C1(Code_Near_Jump)
  FFF6A364  EF41              mov.l   r4, r1
  FFF6A366  3970FC            bsr.w   sub_FFF69FD6  ; XREF OUT: 0xFFF69FD6:sub_FFF69FD6
  FFF6A369  C391              mov.b   r1, [r9]
  FFF6A36B  75513C            cmp     #3Ch, r1 ; '<'
  FFF6A36E  3A5604            beq.w   loc_FFF6A7C4  ; XREF OUT: 0xFFF6A7C4:loc_FFF6A7C4
  FFF6A371  75513D            cmp     #3Dh, r1 ; '='
  FFF6A374  3AFC04            beq.w   loc_FFF6A870  ; XREF OUT: 0xFFF6A870:loc_FFF6A870
  FFF6A377  380D05            bra.w   loc_FFF6A884  ; XREF OUT: 0xFFF6A884:loc_FFF6A884
loc_FFF6A37A:
  ; XREF IN: 0xFFF6A2E8(Code_Near_Jump)
  FFF6A37A  054F2CFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6A37E  6101              cmp     #0, r1
  FFF6A380  3A71FF            beq.w   loc_FFF6A2F1  ; XREF OUT: 0xFFF6A2F1:loc_FFF6A2F1
  FFF6A383  05B93BFF          bsr.a   sub_FFF5DF3C  ; XREF OUT: 0xFFF5DF3C:sub_FFF5DF3C
  FFF6A387  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6A38D  F15F47            bclr    #7, 47h[r5].b
  FFF6A390  F89418            mov.b   #18h, [r9]
  FFF6A393  385EFF            bra.w   loc_FFF6A2F1  ; XREF OUT: 0xFFF6A2F1:loc_FFF6A2F1
loc_FFF6A396:
  ; XREF IN: 0xFFF6A2EE(Code_Near_Jump)
  FFF6A396  EF01              mov.l   sp, r1
  FFF6A398  05E53EFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF6A39C  6101              cmp     #0, r1
  FFF6A39E  211C              bne.b   loc_FFF6A3BA  ; XREF OUT: 0xFFF6A3BA:loc_FFF6A3BA
  FFF6A3A0  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6A3A6  B93D              movu.w  0Ah[r3], r5
  FFF6A3A8  755534            cmp     #34h, r5 ; '4'
  FFF6A3AB  2115              bne.b   loc_FFF6A3C0  ; XREF OUT: 0xFFF6A3C0:loc_FFF6A3C0
  FFF6A3AD  FB42F8220000      mov.l   #byte_22F8, r4  ; XREF OUT: 0x000022F8:byte_22F8
  FFF6A3B3  F84400            mov.b   #0, [r4]
  FFF6A3B6  F8942D            mov.b   #2Dh, [r9] ; '-'
  FFF6A3B9  0A                bra.s   loc_FFF6A3C3  ; XREF OUT: 0xFFF6A3C3:loc_FFF6A3C3
loc_FFF6A3BA:
  ; XREF IN: 0xFFF6A39E(Code_Near_Jump)
  FFF6A3BA  7501FF            cmp     #-1, r1
  FFF6A3BD  3B34FF            bne.w   loc_FFF6A2F1  ; XREF OUT: 0xFFF6A2F1:loc_FFF6A2F1
loc_FFF6A3C0:
  ; XREF IN: 0xFFF6A3AB(Code_Near_Jump)
  FFF6A3C0  F89400            mov.b   #0, [r9]
loc_FFF6A3C3:
  ; XREF IN: 0xFFF6A3B9(Code_Near_Jump)
  FFF6A3C3  05182CFF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6A3C7  382AFF            bra.w   loc_FFF6A2F1  ; XREF OUT: 0xFFF6A2F1:loc_FFF6A2F1
loc_FFF6A3CA:
  ; XREF IN: 0xFFF6A2F6(Code_Near_Jump)
  FFF6A3CA  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF6A3D0  5845              movu.b  [r4], r5
  FFF6A3D2  6105              cmp     #0, r5
  FFF6A3D4  3B9F00            bne.w   loc_FFF6A473  ; XREF OUT: 0xFFF6A473:loc_FFF6A473
  FFF6A3D7  05528DFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF6A3DB  6161              cmp     #6, r1
  FFF6A3DD  3A9600            beq.w   loc_FFF6A473  ; XREF OUT: 0xFFF6A473:loc_FFF6A473
  FFF6A3E0  39A810            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF6A3E3  FB72A1220000      mov.l   #byte_22A1, r7  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6A3E9  EF16              mov.l   r1, r6
  FFF6A3EB  EF71              mov.l   r7, r1
  FFF6A3ED  754315            mov.l   #15h, r3
  FFF6A3F0  6602              mov.l   #0, r2
  FFF6A3F2  7F88              sstr.b
  FFF6A3F4  EF65              mov.l   r6, r5
  FFF6A3F6  FD748504          div     #4, r5
  FFF6A3FA  6345              mul     #4, r5
  FFF6A3FC  4356              sub     r5, r6
  FFF6A3FE  5B65              movu.b  r6, r5
  FFF6A400  FB223A150100      mov.l   #byte_1153A, r2  ; XREF OUT: 0x0001153A:byte_1153A
  FFF6A406  75151E            mul     #1Eh, r5
  FFF6A409  4B52              add     r5, r2
  FFF6A40B  B523              movu.b  14h[r2], r3
  FFF6A40D  EF71              mov.l   r7, r1
  FFF6A40F  7F8F              smovf
  FFF6A411  6605              mov.l   #0, r5
  FFF6A413  7EA5              push.l  r5
  FFF6A415  EF74              mov.l   r7, r4
  FFF6A417  FB328D220000      mov.l   #byte_228D, r3  ; XREF OUT: 0x0000228D:byte_228D
  FFF6A41D  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF6A423  754232            mov.l   #32h, r2 ; '2'
  FFF6A426  391F15            bsr.w   sub_FFF6B945  ; XREF OUT: 0xFFF6B945:sub_FFF6B945
  FFF6A429  6240              add     #4, sp
  FFF6A42B  395D10            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF6A42E  6040              sub     #4, sp
  FFF6A430  FB5200000007      mov.l   #7000000h, r5
  FFF6A436  6C31              shll    #3, r1
  FFF6A438  4B15              add     r1, r5
  FFF6A43A  EC52              mov.l   [r5], r2
  FFF6A43C  6604              mov.l   #0, r4
  FFF6A43E  F80400            mov.b   #0, 24h+var_24[sp]
  FFF6A441  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF6A447  EF43              mov.l   r4, r3
  FFF6A449  0537B3FF          bsr.a   sub_FFF65780  ; XREF OUT: 0xFFF65780:sub_FFF65780
  FFF6A44D  6240              add     #4, sp
  FFF6A44F  F89420            mov.b   #20h, [r9] ; ' '
  FFF6A452  EF71              mov.l   r7, r1
  FFF6A454  394416            bsr.w   sub_FFF6BA98  ; XREF OUT: 0xFFF6BA98:sub_FFF6BA98
  FFF6A457  6101              cmp     #0, r1
  FFF6A459  16                beq.s   loc_FFF6A45F  ; XREF OUT: 0xFFF6A45F:loc_FFF6A45F
  FFF6A45A  6601              mov.l   #0, r1
  FFF6A45C  394F15            bsr.w   sub_FFF6B9AB  ; XREF OUT: 0xFFF6B9AB:sub_FFF6B9AB
loc_FFF6A45F:
  ; XREF IN: 0xFFF6A459(Code_Near_Jump)
  FFF6A45F  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF6A465  F8440A            mov.b   #0Ah, [r4]
  FFF6A468  6602              mov.l   #0, r2
  FFF6A46A  6651              mov.l   #5, r1
  FFF6A46C  0573AAFB          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF6A470  388FFE            bra.w   loc_FFF6A2FF  ; XREF OUT: 0xFFF6A2FF:loc_FFF6A2FF
loc_FFF6A473:
  ; XREF IN: 0xFFF6A3D4(Code_Near_Jump), 0xFFF6A3DD(Code_Near_Jump)
  FFF6A473  39140F            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF6A476  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF6A47C  5845              movu.b  [r4], r5
  FFF6A47E  6105              cmp     #0, r5
  FFF6A480  210C              bne.b   loc_FFF6A48C  ; XREF OUT: 0xFFF6A48C:loc_FFF6A48C
  FFF6A482  6121              cmp     #2, r1
  FFF6A484  3A7BFE            beq.w   loc_FFF6A2FF  ; XREF OUT: 0xFFF6A2FF:loc_FFF6A2FF
  FFF6A487  6111              cmp     #1, r1
  FFF6A489  3A76FE            beq.w   loc_FFF6A2FF  ; XREF OUT: 0xFFF6A2FF:loc_FFF6A2FF
loc_FFF6A48C:
  ; XREF IN: 0xFFF6A480(Code_Near_Jump)
  FFF6A48C  F89400            mov.b   #0, [r9]
  FFF6A48F  3870FE            bra.w   loc_FFF6A2FF  ; XREF OUT: 0xFFF6A2FF:loc_FFF6A2FF
loc_FFF6A492:
  ; XREF IN: 0xFFF6A2FC(Code_Near_Jump)
  FFF6A492  0589B3FF          bsr.a   sub_FFF6581B  ; XREF OUT: 0xFFF6581B:sub_FFF6581B
  FFF6A496  6111              cmp     #1, r1
  FFF6A498  3A67FE            beq.w   loc_FFF6A2FF  ; XREF OUT: 0xFFF6A2FF:loc_FFF6A2FF
  FFF6A49B  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6A4A1  B93D              movu.w  0Ah[r3], r5
  FFF6A4A3  755534            cmp     #34h, r5 ; '4'
  FFF6A4A6  2117              bne.b   loc_FFF6A4BD  ; XREF OUT: 0xFFF6A4BD:loc_FFF6A4BD
  FFF6A4A8  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6A4AE  FB42F8220000      mov.l   #byte_22F8, r4  ; XREF OUT: 0x000022F8:byte_22F8
  FFF6A4B4  F054              bset    #4, [r5].b
  FFF6A4B6  F84400            mov.b   #0, [r4]
  FFF6A4B9  F8942C            mov.b   #2Ch, [r9] ; ','
  FFF6A4BC  0C                bra.s   loc_FFF6A4C0  ; XREF OUT: 0xFFF6A4C0:loc_FFF6A4C0
loc_FFF6A4BD:
  ; XREF IN: 0xFFF6A4A6(Code_Near_Jump)
  FFF6A4BD  F89400            mov.b   #0, [r9]
loc_FFF6A4C0:
  ; XREF IN: 0xFFF6A4BC(Code_Near_Jump)
  FFF6A4C0  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF6A4C6  5845              movu.b  [r4], r5
  FFF6A4C8  6155              cmp     #5, r5
  FFF6A4CA  3B35FE            bne.w   loc_FFF6A2FF  ; XREF OUT: 0xFFF6A2FF:loc_FFF6A2FF
  FFF6A4CD  0560AAFB          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
  FFF6A4D1  382EFE            bra.w   loc_FFF6A2FF  ; XREF OUT: 0xFFF6A2FF:loc_FFF6A2FF
loc_FFF6A4D4:
  ; XREF IN: 0xFFF6A304(Code_Near_Jump)
  FFF6A4D4  6604              mov.l   #0, r4
  FFF6A4D6  7EA4              push.l  r4
  FFF6A4D8  FB328D220000      mov.l   #byte_228D, r3  ; XREF OUT: 0x0000228D:byte_228D
  FFF6A4DE  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF6A4E4  754232            mov.l   #32h, r2 ; '2'
  FFF6A4E7  395E14            bsr.w   sub_FFF6B945  ; XREF OUT: 0xFFF6B945:sub_FFF6B945
  FFF6A4EA  6604              mov.l   #0, r4
  FFF6A4EC  F80400            mov.b   #0, 24h+var_24[sp]
  FFF6A4EF  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF6A4F5  6613              mov.l   #1, r3
  FFF6A4F7  EF42              mov.l   r4, r2
  FFF6A4F9  0587B2FF          bsr.a   sub_FFF65780  ; XREF OUT: 0xFFF65780:sub_FFF65780
  FFF6A4FD  6240              add     #4, sp
  FFF6A4FF  F89420            mov.b   #20h, [r9] ; ' '
  FFF6A502  6601              mov.l   #0, r1
  FFF6A504  39A714            bsr.w   sub_FFF6B9AB  ; XREF OUT: 0xFFF6B9AB:sub_FFF6B9AB
  FFF6A507  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF6A50D  F8440A            mov.b   #0Ah, [r4]
  FFF6A510  6602              mov.l   #0, r2
  FFF6A512  6651              mov.l   #5, r1
  FFF6A514  05CBA9FB          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF6A518  38EFFD            bra.w   loc_FFF6A307  ; XREF OUT: 0xFFF6A307:loc_FFF6A307
loc_FFF6A51B:
  ; XREF IN: 0xFFF6A31B(Code_Near_Jump)
  FFF6A51B  05AE2AFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6A51F  6101              cmp     #0, r1
  FFF6A521  3A02FE            beq.w   loc_FFF6A323  ; XREF OUT: 0xFFF6A323:loc_FFF6A323
  FFF6A524  05183AFF          bsr.a   sub_FFF5DF3C  ; XREF OUT: 0xFFF5DF3C:sub_FFF5DF3C
  FFF6A528  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6A52E  F15F47            bclr    #7, 47h[r5].b
  FFF6A531  F89405            mov.b   #5, [r9]
  FFF6A534  38EFFD            bra.w   loc_FFF6A323  ; XREF OUT: 0xFFF6A323:loc_FFF6A323
loc_FFF6A537:
  ; XREF IN: 0xFFF6A320(Code_Near_Jump)
  FFF6A537  EF01              mov.l   sp, r1
  FFF6A539  05443DFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF6A53D  6101              cmp     #0, r1
  FFF6A53F  17                beq.s   loc_FFF6A546  ; XREF OUT: 0xFFF6A546:loc_FFF6A546
  FFF6A540  7501FF            cmp     #-1, r1
  FFF6A543  3BE0FD            bne.w   loc_FFF6A323  ; XREF OUT: 0xFFF6A323:loc_FFF6A323
loc_FFF6A546:
  ; XREF IN: 0xFFF6A53F(Code_Near_Jump)
  FFF6A546  F89400            mov.b   #0, [r9]
  FFF6A549  05922AFF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6A54D  38D6FD            bra.w   loc_FFF6A323  ; XREF OUT: 0xFFF6A323:loc_FFF6A323
loc_FFF6A550:
  ; XREF IN: 0xFFF6A328(Code_Near_Jump)
  FFF6A550  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF6A556  5845              movu.b  [r4], r5
  FFF6A558  6105              cmp     #0, r5
  FFF6A55A  3B9A00            bne.w   loc_FFF6A5F4  ; XREF OUT: 0xFFF6A5F4:loc_FFF6A5F4
  FFF6A55D  05CC8BFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF6A561  6161              cmp     #6, r1
  FFF6A563  3A9100            beq.w   loc_FFF6A5F4  ; XREF OUT: 0xFFF6A5F4:loc_FFF6A5F4
  FFF6A566  05632AFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6A56A  6101              cmp     #0, r1
  FFF6A56C  3AC5FD            beq.w   loc_FFF6A331  ; XREF OUT: 0xFFF6A331:loc_FFF6A331
  FFF6A56F  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6A575  5C45              movu.w  [r4], r5
  FFF6A577  FB82831C0100      mov.l   #byte_11C83, r8  ; XREF OUT: 0x00011C83:byte_11C83
  FFF6A57D  EF54              mov.l   r5, r4
  FFF6A57F  FD748404          div     #4, r4
  FFF6A583  6344              mul     #4, r4
  FFF6A585  EF81              mov.l   r8, r1
  FFF6A587  FB2293F2F9FF      mov.l   #aCIc7100Voice, r2; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9F293:aCIc7100Voice
  FFF6A58D  754310            mov.l   #10h, r3
  FFF6A590  FF0745            sub     r4, r5, r7
  FFF6A593  7F8F              smovf
  FFF6A595  5B75              movu.b  r7, r5
  FFF6A597  FB623A150100      mov.l   #byte_1153A, r6  ; XREF OUT: 0x0001153A:byte_1153A
  FFF6A59D  75151E            mul     #1Eh, r5
  FFF6A5A0  4B56              add     r5, r6
  FFF6A5A2  718711            add     #11h, r8, r7
  FFF6A5A5  B563              movu.b  14h[r6], r3
  FFF6A5A7  F984105C          mov.b   #5Ch, 10h[r8] ; '\'
  FFF6A5AB  EF71              mov.l   r7, r1
  FFF6A5AD  EF62              mov.l   r6, r2
  FFF6A5AF  7F8F              smovf
  FFF6A5B1  6604              mov.l   #0, r4
  FFF6A5B3  B565              movu.b  14h[r6], r5
  FFF6A5B5  FE0574            mov.b   r4, [r5, r7]
  FFF6A5B8  39D00E            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF6A5BB  FB5200000007      mov.l   #7000000h, r5
  FFF6A5C1  6C31              shll    #3, r1
  FFF6A5C3  4B15              add     r1, r5
  FFF6A5C5  6603              mov.l   #0, r3
  FFF6A5C7  F45A              push.l  [r5]
  FFF6A5C9  7EA3              push.l  r3
  FFF6A5CB  7EA3              push.l  r3
  FFF6A5CD  6040              sub     #4, sp
  FFF6A5CF  F8090001          mov.w   #100h, 30h+var_30[sp]
  FFF6A5D3  FB4214210000      mov.l   #byte_2114, r4  ; XREF OUT: 0x00002114:byte_2114
  FFF6A5D9  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF6A5DF  FB2260250000      mov.l   #byte_2560, r2  ; XREF OUT: 0x00002560:byte_2560
  FFF6A5E5  EF81              mov.l   r8, r1
  FFF6A5E7  052937FF          bsr.a   sub_FFF5DD10  ; XREF OUT: 0xFFF5DD10:sub_FFF5DD10
  FFF6A5EB  710010            add     #10h, sp, sp
  FFF6A5EE  F89419            mov.b   #19h, [r9]
  FFF6A5F1  3840FD            bra.w   loc_FFF6A331  ; XREF OUT: 0xFFF6A331:loc_FFF6A331
loc_FFF6A5F4:
  ; XREF IN: 0xFFF6A55A(Code_Near_Jump), 0xFFF6A563(Code_Near_Jump)
  FFF6A5F4  39930D            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF6A5F7  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF6A5FD  5845              movu.b  [r4], r5
  FFF6A5FF  6105              cmp     #0, r5
  FFF6A601  210C              bne.b   loc_FFF6A60D  ; XREF OUT: 0xFFF6A60D:loc_FFF6A60D
  FFF6A603  6121              cmp     #2, r1
  FFF6A605  3A2CFD            beq.w   loc_FFF6A331  ; XREF OUT: 0xFFF6A331:loc_FFF6A331
  FFF6A608  6111              cmp     #1, r1
  FFF6A60A  3A27FD            beq.w   loc_FFF6A331  ; XREF OUT: 0xFFF6A331:loc_FFF6A331
loc_FFF6A60D:
  ; XREF IN: 0xFFF6A601(Code_Near_Jump)
  FFF6A60D  F89400            mov.b   #0, [r9]
  FFF6A610  3821FD            bra.w   loc_FFF6A331  ; XREF OUT: 0xFFF6A331:loc_FFF6A331
loc_FFF6A613:
  ; XREF IN: 0xFFF6A32E(Code_Near_Jump)
  FFF6A613  EF01              mov.l   sp, r1
  FFF6A615  05683CFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF6A619  6101              cmp     #0, r1
  FFF6A61B  2114              bne.b   loc_FFF6A62F  ; XREF OUT: 0xFFF6A62F:loc_FFF6A62F
  FFF6A61D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6A623  F054              bset    #4, [r5].b
  FFF6A625  F89400            mov.b   #0, [r9]
  FFF6A628  05B329FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6A62C  3805FD            bra.w   loc_FFF6A331  ; XREF OUT: 0xFFF6A331:loc_FFF6A331
loc_FFF6A62F:
  ; XREF IN: 0xFFF6A61B(Code_Near_Jump)
  FFF6A62F  7501FF            cmp     #-1, r1
  FFF6A632  3BFFFC            bne.w   loc_FFF6A331  ; XREF OUT: 0xFFF6A331:loc_FFF6A331
  FFF6A635  F89400            mov.b   #0, [r9]
  FFF6A638  05A329FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6A63C  6603              mov.l   #0, r3
  FFF6A63E  6612              mov.l   #1, r2
  FFF6A640  75412D            mov.l   #2Dh, r1 ; '-'
  FFF6A643  056B69FA          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF6A647  6621              mov.l   #2, r1
  FFF6A649  0587B5F9          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF6A64D  38E4FC            bra.w   loc_FFF6A331  ; XREF OUT: 0xFFF6A331:loc_FFF6A331
loc_FFF6A650:
  ; XREF IN: 0xFFF6A336(Code_Near_Jump)
  FFF6A650  6611              mov.l   #1, r1
  FFF6A652  05014C00          bsr.a   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
  FFF6A656  6611              mov.l   #1, r1
  FFF6A658  05683300          bsr.a   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
  FFF6A65C  05ED4B00          bsr.a   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF6A660  6612              mov.l   #1, r2
  FFF6A662  6601              mov.l   #0, r1
  FFF6A664  051FBCFF          bsr.a   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF6A668  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF6A66E  5845              movu.b  [r4], r5
  FFF6A670  6105              cmp     #0, r5
  FFF6A672  3BCDFC            bne.w   loc_FFF6A33F  ; XREF OUT: 0xFFF6A33F:loc_FFF6A33F
  FFF6A675  05F64B00          bsr.a   sub_FFF6F26B  ; XREF OUT: 0xFFF6F26B:sub_FFF6F26B
  FFF6A679  6101              cmp     #0, r1
  FFF6A67B  3BC4FC            bne.w   loc_FFF6A33F  ; XREF OUT: 0xFFF6A33F:loc_FFF6A33F
  FFF6A67E  055A3300          bsr.a   sub_FFF6D9D8  ; XREF OUT: 0xFFF6D9D8:sub_FFF6D9D8
  FFF6A682  6101              cmp     #0, r1
  FFF6A684  3BBBFC            bne.w   loc_FFF6A33F  ; XREF OUT: 0xFFF6A33F:loc_FFF6A33F
  FFF6A687  054229FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6A68B  6101              cmp     #0, r1
  FFF6A68D  3AB2FC            beq.w   loc_FFF6A33F  ; XREF OUT: 0xFFF6A33F:loc_FFF6A33F
  FFF6A690  05D439FF          bsr.a   sub_FFF5E064  ; XREF OUT: 0xFFF5E064:sub_FFF5E064
  FFF6A694  F8941B            mov.b   #1Bh, [r9]
  FFF6A697  6601              mov.l   #0, r1
  FFF6A699  391213            bsr.w   sub_FFF6B9AB  ; XREF OUT: 0xFFF6B9AB:sub_FFF6B9AB
  FFF6A69C  38A3FC            bra.w   loc_FFF6A33F  ; XREF OUT: 0xFFF6A33F:loc_FFF6A33F
loc_FFF6A69F:
  ; XREF IN: 0xFFF6A33C(Code_Near_Jump)
  FFF6A69F  052168FA          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF6A6A3  755156            cmp     #56h, r1 ; 'V'
  FFF6A6A6  210D              bne.b   loc_FFF6A6B3  ; XREF OUT: 0xFFF6A6B3:loc_FFF6A6B3
  FFF6A6A8  6603              mov.l   #0, r3
  FFF6A6AA  EF32              mov.l   r3, r2
  FFF6A6AC  754156            mov.l   #56h, r1 ; 'V'
  FFF6A6AF  05FF68FA          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF6A6B3:
  ; XREF IN: 0xFFF6A6A6(Code_Near_Jump)
  FFF6A6B3  EF01              mov.l   sp, r1
  FFF6A6B5  05C83BFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF6A6B9  6101              cmp     #0, r1
  FFF6A6BB  2114              bne.b   loc_FFF6A6CF  ; XREF OUT: 0xFFF6A6CF:loc_FFF6A6CF
  FFF6A6BD  059169FA          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF6A6C1  0514E5FF          bsr.a   sub_FFF68BD5  ; XREF OUT: 0xFFF68BD5:sub_FFF68BD5
  FFF6A6C5  F89400            mov.b   #0, [r9]
  FFF6A6C8  051329FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6A6CC  3873FC            bra.w   loc_FFF6A33F  ; XREF OUT: 0xFFF6A33F:loc_FFF6A33F
loc_FFF6A6CF:
  ; XREF IN: 0xFFF6A6BB(Code_Near_Jump)
  FFF6A6CF  7501FF            cmp     #-1, r1
  FFF6A6D2  3B6DFC            bne.w   loc_FFF6A33F  ; XREF OUT: 0xFFF6A33F:loc_FFF6A33F
  FFF6A6D5  057969FA          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF6A6D9  F89400            mov.b   #0, [r9]
  FFF6A6DC  05FF28FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6A6E0  39A70C            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF6A6E3  6101              cmp     #0, r1
  FFF6A6E5  3B5AFC            bne.w   loc_FFF6A33F  ; XREF OUT: 0xFFF6A33F:loc_FFF6A33F
  FFF6A6E8  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6A6EE  FB42F8220000      mov.l   #byte_22F8, r4  ; XREF OUT: 0x000022F8:byte_22F8
  FFF6A6F4  F257D802          bset    #7, 2D8h[r5].b
  FFF6A6F8  FA45330171        mov.w   #71h, 266h[r4] ; 'q'
  FFF6A6FD  3842FC            bra.w   loc_FFF6A33F  ; XREF OUT: 0xFFF6A33F:loc_FFF6A33F
loc_FFF6A700:
  ; XREF IN: 0xFFF6A344(Code_Near_Jump)
  FFF6A700  6602              mov.l   #0, r2
  FFF6A702  6611              mov.l   #1, r1
  FFF6A704  057FBBFF          bsr.a   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF6A708  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF6A70E  5845              movu.b  [r4], r5
  FFF6A710  6105              cmp     #0, r5
  FFF6A712  212A              bne.b   loc_FFF6A73C  ; XREF OUT: 0xFFF6A73C:loc_FFF6A73C
  FFF6A714  05574B00          bsr.a   sub_FFF6F26B  ; XREF OUT: 0xFFF6F26B:sub_FFF6F26B
  FFF6A718  6101              cmp     #0, r1
  FFF6A71A  2122              bne.b   loc_FFF6A73C  ; XREF OUT: 0xFFF6A73C:loc_FFF6A73C
  FFF6A71C  05BC3200          bsr.a   sub_FFF6D9D8  ; XREF OUT: 0xFFF6D9D8:sub_FFF6D9D8
  FFF6A720  6101              cmp     #0, r1
  FFF6A722  211A              bne.b   loc_FFF6A73C  ; XREF OUT: 0xFFF6A73C:loc_FFF6A73C
  FFF6A724  05A528FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6A728  6101              cmp     #0, r1
  FFF6A72A  3A23FC            beq.w   loc_FFF6A34D  ; XREF OUT: 0xFFF6A34D:loc_FFF6A34D
  FFF6A72D  054C39FF          bsr.a   sub_FFF5E079  ; XREF OUT: 0xFFF5E079:sub_FFF5E079
  FFF6A731  F8941C            mov.b   #1Ch, [r9]
  FFF6A734  6601              mov.l   #0, r1
  FFF6A736  397512            bsr.w   sub_FFF6B9AB  ; XREF OUT: 0xFFF6B9AB:sub_FFF6B9AB
  FFF6A739  3814FC            bra.w   loc_FFF6A34D  ; XREF OUT: 0xFFF6A34D:loc_FFF6A34D
loc_FFF6A73C:
  ; XREF IN: 0xFFF6A712(Code_Near_Jump), 0xFFF6A71A(Code_Near_Jump), 0xFFF6A722(Code_Near_Jump)
  FFF6A73C  050D4B00          bsr.a   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF6A740  6601              mov.l   #0, r1
  FFF6A742  05114B00          bsr.a   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
  FFF6A746  6601              mov.l   #0, r1
  FFF6A748  05783200          bsr.a   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
  FFF6A74C  3801FC            bra.w   loc_FFF6A34D  ; XREF OUT: 0xFFF6A34D:loc_FFF6A34D
loc_FFF6A74F:
  ; XREF IN: 0xFFF6A34A(Code_Near_Jump)
  FFF6A74F  057167FA          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF6A753  6101              cmp     #0, r1
  FFF6A755  3BF8FB            bne.w   loc_FFF6A34D  ; XREF OUT: 0xFFF6A34D:loc_FFF6A34D
  FFF6A758  EF01              mov.l   sp, r1
  FFF6A75A  05233BFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF6A75E  6101              cmp     #0, r1
  FFF6A760  211F              bne.b   loc_FFF6A77F  ; XREF OUT: 0xFFF6A77F:loc_FFF6A77F
  FFF6A762  6603              mov.l   #0, r3
  FFF6A764  C393              mov.b   r3, [r9]
  FFF6A766  6612              mov.l   #1, r2
  FFF6A768  754113            mov.l   #13h, r1
  FFF6A76B  054368FA          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF6A76F  FB52201A0100      mov.l   #byte_11A20, r5  ; XREF OUT: 0x00011A20:byte_11A20
  FFF6A775  F15303            bset    #3, 3[r5].b
  FFF6A778  056328FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6A77C  38D1FB            bra.w   loc_FFF6A34D  ; XREF OUT: 0xFFF6A34D:loc_FFF6A34D
loc_FFF6A77F:
  ; XREF IN: 0xFFF6A760(Code_Near_Jump)
  FFF6A77F  7501FF            cmp     #-1, r1
  FFF6A782  3BCBFB            bne.w   loc_FFF6A34D  ; XREF OUT: 0xFFF6A34D:loc_FFF6A34D
  FFF6A785  F89400            mov.b   #0, [r9]
  FFF6A788  055328FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF6A78C  39FB0B            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF6A78F  6101              cmp     #0, r1
  FFF6A791  3BBCFB            bne.w   loc_FFF6A34D  ; XREF OUT: 0xFFF6A34D:loc_FFF6A34D
  FFF6A794  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6A79A  FB42F8220000      mov.l   #byte_22F8, r4  ; XREF OUT: 0x000022F8:byte_22F8
  FFF6A7A0  F257D802          bset    #7, 2D8h[r5].b
  FFF6A7A4  FA45330171        mov.w   #71h, 266h[r4] ; 'q'
  FFF6A7A9  38A4FB            bra.w   loc_FFF6A34D  ; XREF OUT: 0xFFF6A34D:loc_FFF6A34D
loc_FFF6A7AC:
  ; XREF IN: 0xFFF6A35B(Code_Near_Jump)
  FFF6A7AC  058F30FA          bsr.a   sub_FFF0D83B  ; XREF OUT: 0xFFF0D83B:sub_FFF0D83B
  FFF6A7B0  66D4              mov.l   #0Dh, r4
  FFF6A7B2  C394              mov.b   r4, [r9]
  FFF6A7B4  EF45              mov.l   r4, r5
  FFF6A7B6  38A8FB            bra.w   loc_FFF6A35E  ; XREF OUT: 0xFFF6A35E:loc_FFF6A35E
loc_FFF6A7B9:
  ; XREF IN: 0xFFF6A361(Code_Near_Jump)
  FFF6A7B9  05E02FFA          bsr.a   sub_FFF0D799  ; XREF OUT: 0xFFF0D799:sub_FFF0D799
  FFF6A7BD  66E4              mov.l   #0Eh, r4
  FFF6A7BF  C394              mov.b   r4, [r9]
  FFF6A7C1  38A3FB            bra.w   loc_FFF6A364  ; XREF OUT: 0xFFF6A364:loc_FFF6A364
loc_FFF6A7C4:
  ; XREF IN: 0xFFF6A36E(Code_Near_Jump)
  FFF6A7C4  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF6A7CA  5845              movu.b  [r4], r5
  FFF6A7CC  6105              cmp     #0, r5
  FFF6A7CE  3B8700            bne.w   loc_FFF6A855  ; XREF OUT: 0xFFF6A855:loc_FFF6A855
  FFF6A7D1  055889FF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF6A7D5  6161              cmp     #6, r1
  FFF6A7D7  207E              beq.b   loc_FFF6A855  ; XREF OUT: 0xFFF6A855:loc_FFF6A855
  FFF6A7D9  05F027FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6A7DD  6101              cmp     #0, r1
  FFF6A7DF  3AA500            beq.w   loc_FFF6A884  ; XREF OUT: 0xFFF6A884:loc_FFF6A884
  FFF6A7E2  FB62831C0100      mov.l   #byte_11C83, r6  ; XREF OUT: 0x00011C83:byte_11C83
  FFF6A7E8  EF61              mov.l   r6, r1
  FFF6A7EA  FB2293F2F9FF      mov.l   #aCIc7100Voice, r2; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9F293:aCIc7100Voice
  FFF6A7F0  754311            mov.l   #11h, r3
  FFF6A7F3  7F87              smovu
  FFF6A7F5  710104            add     #20h+var_1C, sp, r1
  FFF6A7F8  05B2BDFF          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF6A7FC  FB52A7160100      mov.l   #byte_116A7, r5  ; XREF OUT: 0x000116A7:byte_116A7
  FFF6A802  5853              movu.b  [r5], r3
  FFF6A804  710204            add     #20h+var_1C, sp, r2
  FFF6A807  71010C            add     #20h+var_14, sp, r1
  FFF6A80A  0559A6FF          bsr.a   sub_FFF64E63  ; XREF OUT: 0xFFF64E63:sub_FFF64E63
  FFF6A80E  EF61              mov.l   r6, r1
  FFF6A810  6602              mov.l   #0, r2
  FFF6A812  FB36FF            mov.l   #-1, r3
  FFF6A815  7F80              suntil.b
  FFF6A817  71020C            add     #20h+var_14, sp, r2
  FFF6A81A  6011              sub     #1, r1
  FFF6A81C  7F87              smovu
  FFF6A81E  6605              mov.l   #0, r5
  FFF6A820  7EA5              push.l  r5
  FFF6A822  7EA5              push.l  r5
  FFF6A824  7EA5              push.l  r5
  FFF6A826  6040              sub     #4, sp
  FFF6A828  F8090201          mov.w   #102h, 30h+var_30[sp]
  FFF6A82C  FB4214210000      mov.l   #byte_2114, r4  ; XREF OUT: 0x00002114:byte_2114
  FFF6A832  FB3264250000      mov.l   #byte_2564, r3  ; XREF OUT: 0x00002564:byte_2564
  FFF6A838  FB2260250000      mov.l   #byte_2560, r2  ; XREF OUT: 0x00002560:byte_2560
  FFF6A83E  EF61              mov.l   r6, r1
  FFF6A840  05D034FF          bsr.a   sub_FFF5DD10  ; XREF OUT: 0xFFF5DD10:sub_FFF5DD10
  FFF6A844  710010            add     #10h, sp, sp
  FFF6A847  FB52B81C0100      mov.l   #byte_11CB8, r5  ; XREF OUT: 0x00011CB8:byte_11CB8
  FFF6A84D  F85400            mov.b   #0, [r5]
  FFF6A850  F8943D            mov.b   #3Dh, [r9] ; '='
  FFF6A853  2E31              bra.b   loc_FFF6A884  ; XREF OUT: 0xFFF6A884:loc_FFF6A884
loc_FFF6A855:
  ; XREF IN: 0xFFF6A7CE(Code_Near_Jump), 0xFFF6A7D7(Code_Near_Jump)
  FFF6A855  39320B            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF6A858  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF6A85E  5845              movu.b  [r4], r5
  FFF6A860  6105              cmp     #0, r5
  FFF6A862  19                bne.s   loc_FFF6A86B  ; XREF OUT: 0xFFF6A86B:loc_FFF6A86B
  FFF6A863  6121              cmp     #2, r1
  FFF6A865  201F              beq.b   loc_FFF6A884  ; XREF OUT: 0xFFF6A884:loc_FFF6A884
  FFF6A867  6111              cmp     #1, r1
  FFF6A869  201B              beq.b   loc_FFF6A884  ; XREF OUT: 0xFFF6A884:loc_FFF6A884
loc_FFF6A86B:
  ; XREF IN: 0xFFF6A862(Code_Near_Jump)
  FFF6A86B  F89400            mov.b   #0, [r9]
  FFF6A86E  2E16              bra.b   loc_FFF6A884  ; XREF OUT: 0xFFF6A884:loc_FFF6A884
loc_FFF6A870:
  ; XREF IN: 0xFFF6A374(Code_Near_Jump)
  FFF6A870  EF01              mov.l   sp, r1
  FFF6A872  050B3AFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF6A876  6101              cmp     #0, r1
  FFF6A878  15                beq.s   loc_FFF6A87D  ; XREF OUT: 0xFFF6A87D:loc_FFF6A87D
  FFF6A879  7501FF            cmp     #-1, r1
  FFF6A87C  18                bne.s   loc_FFF6A884  ; XREF OUT: 0xFFF6A884:loc_FFF6A884
loc_FFF6A87D:
  ; XREF IN: 0xFFF6A878(Code_Near_Jump)
  FFF6A87D  F89400            mov.b   #0, [r9]
  FFF6A880  055B27FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
loc_FFF6A884:
  ; XREF IN: 0xFFF6A377(Code_Near_Jump), 0xFFF6A7DF(Code_Near_Jump), 0xFFF6A853(Code_Near_Jump), 0xFFF6A865(Code_Near_Jump), 0xFFF6A869(Code_Near_Jump), 0xFFF6A86E(Code_Near_Jump), 0xFFF6A87C(Code_Near_Jump)
  FFF6A884  3981F8            bsr.w   sub_FFF6A105  ; XREF OUT: 0xFFF6A105:sub_FFF6A105
  FFF6A887  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6A88D  B93C              movu.w  0Ah[r3], r4
  FFF6A88F  755436            cmp     #36h, r4 ; '6'
  FFF6A892  2119              bne.b   loc_FFF6A8AB  ; XREF OUT: 0xFFF6A8AB:loc_FFF6A8AB
  FFF6A894  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF6A89A  F55718            btst    #7, 18h[r5].b
  FFF6A89D  200E              beq.b   loc_FFF6A8AB  ; XREF OUT: 0xFFF6A8AB:loc_FFF6A8AB
  FFF6A89F  05D016FD          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF6A8A3  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6A8A9  B93C              movu.w  0Ah[r3], r4
loc_FFF6A8AB:
  ; XREF IN: 0xFFF6A892(Code_Near_Jump), 0xFFF6A89D(Code_Near_Jump)
  FFF6A8AB  755438            cmp     #38h, r4 ; '8'
  FFF6A8AE  16                beq.s   loc_FFF6A8B4  ; XREF OUT: 0xFFF6A8B4:loc_FFF6A8B4
  FFF6A8AF  75543C            cmp     #3Ch, r4 ; '<'
  FFF6A8B2  215B              bne.b   loc_FFF6A90D  ; XREF OUT: 0xFFF6A90D:loc_FFF6A90D
loc_FFF6A8B4:
  ; XREF IN: 0xFFF6A8AE(Code_Near_Jump)
  FFF6A8B4  FB42B61C0100      mov.l   #byte_11CB6, r4  ; XREF OUT: 0x00011CB6:byte_11CB6
  FFF6A8BA  5845              movu.b  [r4], r5
  FFF6A8BC  6105              cmp     #0, r5
  FFF6A8BE  203C              beq.b   loc_FFF6A8FA  ; XREF OUT: 0xFFF6A8FA:loc_FFF6A8FA
  FFF6A8C0  0509B7FF          bsr.a   sub_FFF65FC9  ; XREF OUT: 0xFFF65FC9:sub_FFF65FC9
  FFF6A8C4  6101              cmp     #0, r1
  FFF6A8C6  212B              bne.b   loc_FFF6A8F1  ; XREF OUT: 0xFFF6A8F1:loc_FFF6A8F1
  FFF6A8C8  FB1218210000      mov.l   #byte_2118, r1  ; XREF OUT: 0x00002118:byte_2118
  FFF6A8CE  754390            mov.l   #-70h, r3
  FFF6A8D1  6602              mov.l   #0, r2
  FFF6A8D3  7F88              sstr.b
  FFF6A8D5  05AFB6FF          bsr.a   sub_FFF65F84  ; XREF OUT: 0xFFF65F84:sub_FFF65F84
  FFF6A8D9  6101              cmp     #0, r1
  FFF6A8DB  210E              bne.b   loc_FFF6A8E9  ; XREF OUT: 0xFFF6A8E9:loc_FFF6A8E9
  FFF6A8DD  FB42B61C0100      mov.l   #byte_11CB6, r4  ; XREF OUT: 0x00011CB6:byte_11CB6
  FFF6A8E3  F84400            mov.b   #0, [r4]
  FFF6A8E6  392215            bsr.w   sub_FFF6BE08  ; XREF OUT: 0xFFF6BE08:sub_FFF6BE08
loc_FFF6A8E9:
  ; XREF IN: 0xFFF6A8DB(Code_Near_Jump)
  FFF6A8E9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6A8EF  F054              bset    #4, [r5].b
loc_FFF6A8F1:
  ; XREF IN: 0xFFF6A8C6(Code_Near_Jump)
  FFF6A8F1  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF6A8F7  3C5C00            mov.b   #0, 0Ch[r5]
loc_FFF6A8FA:
  ; XREF IN: 0xFFF6A8BE(Code_Near_Jump)
  FFF6A8FA  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF6A900  B04D              movu.b  1[r4], r5
  FFF6A902  6115              cmp     #1, r5
  FFF6A904  19                bne.s   loc_FFF6A90D  ; XREF OUT: 0xFFF6A90D:loc_FFF6A90D
  FFF6A905  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6A90B  F054              bset    #4, [r5].b
loc_FFF6A90D:
  ; XREF IN: 0xFFF6A8B2(Code_Near_Jump), 0xFFF6A904(Code_Near_Jump)
  FFF6A90D  057018FA          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF6A911  6101              cmp     #0, r1
  FFF6A913  2010              beq.b   loc_FFF6A923  ; XREF OUT: 0xFFF6A923:loc_FFF6A923
  FFF6A915  FB42C68A0000      mov.l   #byte_8AC6, r4  ; XREF OUT: 0x00008AC6:byte_8AC6
  FFF6A91B  5845              movu.b  [r4], r5
  FFF6A91D  6115              cmp     #1, r5
  FFF6A91F  1C                bne.s   loc_FFF6A923  ; XREF OUT: 0xFFF6A923:loc_FFF6A923
  FFF6A920  3906F9            bsr.w   sub_FFF6A226  ; XREF OUT: 0xFFF6A226:sub_FFF6A226
loc_FFF6A923:
  ; XREF IN: 0xFFF6A913(Code_Near_Jump), 0xFFF6A91F(Code_Near_Jump)
  FFF6A923  39BDE3            bsr.w   sub_FFF68CE0  ; XREF OUT: 0xFFF68CE0:sub_FFF68CE0
  FFF6A926  3F690C            rtsd    #30h, r6-r9
