; ============================================================================
; Function: sub_FFF31101
; Address:  0xFFF31101 - 0xFFF312EB (size=490 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF30923 (sub_FFF308DF) [Code_Near_Call]
;   <- 0xFFF3095E (sub_FFF30939) [Code_Near_Call]
; Callees (15):
;   -> 0xFFF54DC9 (sub_FFF54DC9) [Code_Near_Call]
;   -> 0xFFF5595C (sub_FFF5595C) [Code_Near_Call]
;   -> 0xFFF559A9 (sub_FFF559A9) [Code_Near_Call]
;   -> 0xFFF5BC41 (sub_FFF5BC41) [Code_Near_Call]
;   -> 0xFFF30F6A (sub_FFF30F6A) [Code_Near_Call]
;   -> 0xFFF30F76 (sub_FFF30F76) [Code_Near_Call]
;   -> 0xFFF30F81 (sub_FFF30F81) [Code_Near_Call]
;   -> 0xFFF54932 (sub_FFF54932) [Code_Near_Call]
;   -> 0xFFF2F9C5 (sub_FFF2F9C5) [Code_Near_Call]
;   -> 0xFFF2FA3C (sub_FFF2FA3C) [Code_Near_Call]
;   -> 0xFFF2FAB3 (sub_FFF2FAB3) [Code_Near_Call]
;   -> 0xFFF2FB0D (sub_FFF2FB0D) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF310B5 (sub_FFF310B5) [Code_Near_Call]
; ============================================================================

sub_FFF31101:
  ; XREF IN: 0xFFF30923(Code_Near_Call), 0xFFF3095E(Code_Near_Call)
  FFF31101  6E6B              pushm   r6-r11
  FFF31103  7100D8            add     #-28h, sp, sp
  FFF31106  5B1B              movu.b  r1, r11
  FFF31108  FB7217B20000      mov.l   #byte_B217, r7  ; XREF OUT: 0x0000B217:byte_B217
  FFF3110E  660A              mov.l   #0, r10
  FFF31110  610B              cmp     #0, r11
  FFF31112  210F              bne.b   loc_FFF31121  ; XREF OUT: 0xFFF31121:loc_FFF31121
  FFF31114  FB4287D10000      mov.l   #byte_D187, r4  ; XREF OUT: 0x0000D187:byte_D187
  FFF3111A  B04D              movu.b  1[r4], r5
  FFF3111C  755564            cmp     #64h, r5 ; 'd'
  FFF3111F  2204              bgeu.b  loc_FFF31123  ; XREF OUT: 0xFFF31123:loc_FFF31123
loc_FFF31121:
  ; XREF IN: 0xFFF31112(Code_Near_Jump)
  FFF31121  661A              mov.l   #1, r10
loc_FFF31123:
  ; XREF IN: 0xFFF3111F(Code_Near_Jump)
  FFF31123  05A63C02          bsr.a   sub_FFF54DC9  ; XREF OUT: 0xFFF54DC9:sub_FFF54DC9
  FFF31127  EF18              mov.l   r1, r8
  FFF31129  610A              cmp     #0, r10
  FFF3112B  2059              beq.b   loc_FFF31184  ; XREF OUT: 0xFFF31184:loc_FFF31184
  FFF3112D  610B              cmp     #0, r11
  FFF3112F  210E              bne.b   loc_FFF3113D  ; XREF OUT: 0xFFF3113D:loc_FFF3113D
  FFF31131  FB4287D10000      mov.l   #byte_D187, r4  ; XREF OUT: 0x0000D187:byte_D187
  FFF31137  5846              movu.b  [r4], r6
  FFF31139  B04C              movu.b  1[r4], r4
  FFF3113B  2E0E              bra.b   loc_FFF31149  ; XREF OUT: 0xFFF31149:loc_FFF31149
loc_FFF3113D:
  ; XREF IN: 0xFFF3112F(Code_Near_Jump)
  FFF3113D  051F4802          bsr.a   sub_FFF5595C  ; XREF OUT: 0xFFF5595C:sub_FFF5595C
  FFF31141  EF16              mov.l   r1, r6
  FFF31143  05664802          bsr.a   sub_FFF559A9  ; XREF OUT: 0xFFF559A9:sub_FFF559A9
  FFF31147  EF14              mov.l   r1, r4
loc_FFF31149:
  ; XREF IN: 0xFFF3113B(Code_Near_Jump)
  FFF31149  EF02              mov.l   sp, r2
  FFF3114B  710104            add     #28h+var_24, sp, r1
  FFF3114E  EF63              mov.l   r6, r3
  FFF31150  05F1AA02          bsr.a   sub_FFF5BC41  ; XREF OUT: 0xFFF5BC41:sub_FFF5BC41
  FFF31154  710108            add     #28h+var_20, sp, r1
  FFF31157  3913FE            bsr.w   sub_FFF30F6A  ; XREF OUT: 0xFFF30F6A:sub_FFF30F6A
  FFF3115A  710118            add     #28h+var_10, sp, r1
  FFF3115D  3919FE            bsr.w   sub_FFF30F76  ; XREF OUT: 0xFFF30F76:sub_FFF30F76
  FFF31160  71011C            add     #28h+var_C, sp, r1
  FFF31163  391EFE            bsr.w   sub_FFF30F81  ; XREF OUT: 0xFFF30F81:sub_FFF30F81
  FFF31166  710220            add     #28h+var_8, sp, r2
  FFF31169  710124            add     #28h+var_4, sp, r1
  FFF3116C  05C63702          bsr.a   sub_FFF54932  ; XREF OUT: 0xFFF54932:sub_FFF54932
  FFF31170  AA0D              mov.l   28h+var_4[sp], r5
  FFF31172  6105              cmp     #0, r5
  FFF31174  FCDB60            sceq.l  r6
  FFF31177  1D                bne.s   loc_FFF3117C  ; XREF OUT: 0xFFF3117C:loc_FFF3117C
  FFF31178  F9042000          mov.b   #0, 28h+var_8[sp]
loc_FFF3117C:
  ; XREF IN: 0xFFF31177(Code_Near_Jump)
  FFF3117C  EF89              mov.l   r8, r9
  FFF3117E  6108              cmp     #0, r8
  FFF31180  2030              beq.b   loc_FFF311B0  ; XREF OUT: 0xFFF311B0:loc_FFF311B0
  FFF31182  2E38              bra.b   loc_FFF311BA  ; XREF OUT: 0xFFF311BA:loc_FFF311BA
loc_FFF31184:
  ; XREF IN: 0xFFF3112B(Code_Near_Jump)
  FFF31184  710118            add     #28h+var_10, sp, r1
  FFF31187  6633              mov.l   #3, r3
  FFF31189  754299            mov.l   #-67h, r2
  FFF3118C  7F88              sstr.b
  FFF3118E  71011C            add     #28h+var_C, sp, r1
  FFF31191  6633              mov.l   #3, r3
  FFF31193  754299            mov.l   #-67h, r2
  FFF31196  7F88              sstr.b
  FFF31198  710108            add     #28h+var_20, sp, r1
  FFF3119B  754310            mov.l   #10h, r3
  FFF3119E  754220            mov.l   #20h, r2 ; ' '
  FFF311A1  7F88              sstr.b
  FFF311A3  FB3297C8F9FF      mov.l   #off_FFF9C897, r3  ; XREF OUT: 0xFFF9C897:off_FFF9C897
  FFF311A9  E43001            mov.l   [r3], 28h+var_24[sp]
  FFF311AC  E030              mov.l   [r3], 28h+var_28[sp]
  FFF311AE  6609              mov.l   #0, r9
loc_FFF311B0:
  ; XREF IN: 0xFFF31180(Code_Near_Jump)
  FFF311B0  F90609FF          mov.l   #-1, 28h+var_4[sp]
  FFF311B4  F90420FF          mov.b   #-1, 28h+var_8[sp]
  FFF311B8  6606              mov.l   #0, r6
loc_FFF311BA:
  ; XREF IN: 0xFFF31182(Code_Near_Jump)
  FFF311BA  F9742502          mov.b   #2, 25h[r7]
  FFF311BE  610B              cmp     #0, r11
  FFF311C0  210F              bne.b   loc_FFF311CF  ; XREF OUT: 0xFFF311CF:loc_FFF311CF
  FFF311C2  717121            add     #21h, r7, r1 ; '!'
  FFF311C5  FB22A2EAF9FF      mov.l   #aMem, r2; "MEM"  ; XREF OUT: 0xFFF9EAA2:aMem
  FFF311CB  6633              mov.l   #3, r3
  FFF311CD  7F8F              smovf
loc_FFF311CF:
  ; XREF IN: 0xFFF311C0(Code_Near_Jump)
  FFF311CF  F17704            bset    #7, 4[r7].b
  FFF311D2  610A              cmp     #0, r10
  FFF311D4  3A8F00            beq.w   loc_FFF31263  ; XREF OUT: 0xFFF31263:loc_FFF31263
  FFF311D7  590320            movu.b  28h+var_8[sp], r3
  FFF311DA  7553FF            cmp     #-1, r3
  FFF311DD  3A8600            beq.w   loc_FFF31263  ; XREF OUT: 0xFFF31263:loc_FFF31263
  FFF311E0  F17604            bset    #6, 4[r7].b
  FFF311E3  6116              cmp     #1, r6
  FFF311E5  210E              bne.b   loc_FFF311F3  ; XREF OUT: 0xFFF311F3:loc_FFF311F3
  FFF311E7  B175              movu.b  4[r7], r5
  FFF311E9  7625CF00          and     #0CFh, r5
  FFF311ED  7855              bset    #5, r5
  FFF311EF  8175              mov.b   r5, 4[r7]
  FFF311F1  2E0C              bra.b   loc_FFF311FD  ; XREF OUT: 0xFFF311FD:loc_FFF311FD
loc_FFF311F3:
  ; XREF IN: 0xFFF311E5(Code_Near_Jump)
  FFF311F3  B174              movu.b  4[r7], r4
  FFF311F5  7624CF00          and     #0CFh, r4
  FFF311F9  7844              bset    #4, r4
  FFF311FB  8174              mov.b   r4, 4[r7]
loc_FFF311FD:
  ; XREF IN: 0xFFF311F1(Code_Near_Jump)
  FFF311FD  FB624DC30000      mov.l   #byte_C34D, r6  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF31203  5965C5            movu.b  0C5h[r6], r5
  FFF31206  6125              cmp     #2, r5
  FFF31208  17                beq.s   loc_FFF3120F  ; XREF OUT: 0xFFF3120F:loc_FFF3120F
  FFF31209  6105              cmp     #0, r5
  FFF3120B  2024              beq.b   loc_FFF3122F  ; XREF OUT: 0xFFF3122F:loc_FFF3122F
  FFF3120D  2E46              bra.b   loc_FFF31253  ; XREF OUT: 0xFFF31253:loc_FFF31253
loc_FFF3120F:
  ; XREF IN: 0xFFF31208(Code_Near_Jump)
  FFF3120F  713508            add     #8, r3, r5
  FFF31212  EF54              mov.l   r5, r4
  FFF31214  FD748410          div     #10h, r4
  FFF31218  751410            mul     #10h, r4
  FFF3121B  4345              sub     r4, r5
  FFF3121D  B17C              movu.b  5[r7], r4
  FFF3121F  64F5              and     #0Fh, r5
  FFF31221  64F4              and     #0Fh, r4
  FFF31223  6C45              shll    #4, r5
  FFF31225  5754              or      r5, r4
  FFF31227  7624F000          and     #0F0h, r4
  FFF3122B  7834              bset    #3, r4
  FFF3122D  2E34              bra.b   loc_FFF31261  ; XREF OUT: 0xFFF31261:loc_FFF31261
loc_FFF3122F:
  ; XREF IN: 0xFFF3120B(Code_Near_Jump)
  FFF3122F  B17D              movu.b  5[r7], r5
  FFF31231  754410            mov.l   #10h, r4
  FFF31234  64F5              and     #0Fh, r5
  FFF31236  4334              sub     r3, r4
  FFF31238  817D              mov.b   r5, 5[r7]
  FFF3123A  EF45              mov.l   r4, r5
  FFF3123C  FD748510          div     #10h, r5
  FFF31240  751510            mul     #10h, r5
  FFF31243  4354              sub     r5, r4
  FFF31245  B17D              movu.b  5[r7], r5
  FFF31247  64F4              and     #0Fh, r4
  FFF31249  7625F000          and     #0F0h, r5
  FFF3124D  5745              or      r4, r5
  FFF3124F  817D              mov.b   r5, 5[r7]
  FFF31251  2E12              bra.b   loc_FFF31263  ; XREF OUT: 0xFFF31263:loc_FFF31263
loc_FFF31253:
  ; XREF IN: 0xFFF3120D(Code_Near_Jump)
  FFF31253  B17C              movu.b  5[r7], r4
  FFF31255  64F3              and     #0Fh, r3
  FFF31257  64F4              and     #0Fh, r4
  FFF31259  6C43              shll    #4, r3
  FFF3125B  5734              or      r3, r4
  FFF3125D  7624F000          and     #0F0h, r4
loc_FFF31261:
  ; XREF IN: 0xFFF3122D(Code_Near_Jump)
  FFF31261  817C              mov.b   r4, 5[r7]
loc_FFF31263:
  ; XREF IN: 0xFFF311D4(Code_Near_Jump), 0xFFF311DD(Code_Near_Jump), 0xFFF31251(Code_Near_Jump)
  FFF31263  FB624DC30000      mov.l   #byte_C34D, r6  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF31269  5863              movu.b  [r6], r3
  FFF3126B  710204            add     #28h+var_24, sp, r2
  FFF3126E  717106            add     #6, r7, r1
  FFF31271  3954E7            bsr.w   sub_FFF2F9C5  ; XREF OUT: 0xFFF2F9C5:sub_FFF2F9C5
  FFF31274  5863              movu.b  [r6], r3
  FFF31276  EF02              mov.l   sp, r2
  FFF31278  717110            add     #10h, r7, r1
  FFF3127B  39C1E7            bsr.w   sub_FFF2FA3C  ; XREF OUT: 0xFFF2FA3C:sub_FFF2FA3C
  FFF3127E  EF03              mov.l   sp, r3
  FFF31280  710204            add     #28h+var_24, sp, r2
  FFF31283  71711B            add     #1Bh, r7, r1
  FFF31286  392DE8            bsr.w   sub_FFF2FAB3  ; XREF OUT: 0xFFF2FAB3:sub_FFF2FAB3
  FFF31289  6040              sub     #4, sp
  FFF3128B  B06C              movu.b  1[r6], r4
  FFF3128D  AA82              mov.l   2Ch+var_4[sp], r2
  FFF3128F  F8090101          mov.w   #101h, 2Ch+var_2C[sp]
  FFF31293  717126            add     #26h, r7, r1 ; '&'
  FFF31296  5B93              movu.b  r9, r3
  FFF31298  3975E8            bsr.w   sub_FFF2FB0D  ; XREF OUT: 0xFFF2FB0D:sub_FFF2FB0D
  FFF3129B  6240              add     #4, sp
  FFF3129D  717637            add     #37h, r7, r6 ; '7'
  FFF312A0  EF61              mov.l   r6, r1
  FFF312A2  754313            mov.l   #13h, r3
  FFF312A5  754220            mov.l   #20h, r2 ; ' '
  FFF312A8  7F88              sstr.b
  FFF312AA  610A              cmp     #0, r10
  FFF312AC  2026              beq.b   loc_FFF312D2  ; XREF OUT: 0xFFF312D2:loc_FFF312D2
  FFF312AE  3973AB            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF312B1  EF13              mov.l   r1, r3
  FFF312B3  710108            add     #28h+var_20, sp, r1
  FFF312B6  754210            mov.l   #10h, r2
  FFF312B9  05CEA0FE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF312BD  6101              cmp     #0, r1
  FFF312BF  201A              beq.b   loc_FFF312D9  ; XREF OUT: 0xFFF312D9:loc_FFF312D9
  FFF312C1  F9742D00          mov.b   #0, 2Dh[r7]
  FFF312C5  EF61              mov.l   r6, r1
  FFF312C7  710208            add     #28h+var_20, sp, r2
  FFF312CA  754310            mov.l   #10h, r3
  FFF312CD  7F8F              smovf
  FFF312CF  3F6B10            rtsd    #40h, r6-r11 ; '@'
loc_FFF312D2:
  ; XREF IN: 0xFFF312AC(Code_Near_Jump)
  FFF312D2  F9742D00          mov.b   #0, 2Dh[r7]
  FFF312D6  3F6B10            rtsd    #40h, r6-r11 ; '@'
loc_FFF312D9:
  ; XREF IN: 0xFFF312BF(Code_Near_Jump)
  FFF312D9  F9742D01          mov.b   #1, 2Dh[r7]
  FFF312DD  71031C            add     #28h+var_C, sp, r3
  FFF312E0  710218            add     #28h+var_10, sp, r2
  FFF312E3  EF61              mov.l   r6, r1
  FFF312E5  39D0FD            bsr.w   sub_FFF310B5  ; XREF OUT: 0xFFF310B5:sub_FFF310B5
  FFF312E8  3F6B10            rtsd    #40h, r6-r11
