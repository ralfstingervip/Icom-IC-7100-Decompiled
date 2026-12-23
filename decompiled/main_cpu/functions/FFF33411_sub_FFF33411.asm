; ============================================================================
; Function: sub_FFF33411
; Address:  0xFFF33411 - 0xFFF3360D (size=508 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3394F (sub_FFF33682) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF5B899 (sub_FFF5B899) [Code_Near_Call]
;   -> 0xFFF560FE (sub_FFF560FE) [Code_Near_Call]
;   -> 0xFFF5B846 (sub_FFF5B846) [Code_Near_Call]
;   -> 0xFFF56285 (sub_FFF56285) [Code_Near_Call]
;   -> 0xFFF2FAB3 (sub_FFF2FAB3) [Code_Near_Call]
;   -> 0xFFF4A8A1 (sub_FFF4A8A1) [Code_Near_Call]
;   -> 0xFFF2FE66 (sub_FFF2FE66) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF33411:
  ; XREF IN: 0xFFF3394F(Code_Near_Call)
  FFF33411  6E6D              pushm   r6-r13
  FFF33413  7100EC            add     #-14h, sp, sp
  FFF33416  EF3A              mov.l   r3, r10
  FFF33418  EF26              mov.l   r2, r6
  FFF3341A  EF17              mov.l   r1, r7
  FFF3341C  6608              mov.l   #0, r8
  FFF3341E  EF01              mov.l   sp, r1
  FFF33420  66B3              mov.l   #0Bh, r3
  FFF33422  754220            mov.l   #20h, r2 ; ' '
  FFF33425  EF89              mov.l   r8, r9
  FFF33427  7F88              sstr.b
  FFF33429  5865              movu.b  [r6], r5
  FFF3342B  75552D            cmp     #2Dh, r5 ; '-'
  FFF3342E  203B              beq.b   loc_FFF33469  ; XREF OUT: 0xFFF33469:loc_FFF33469
  FFF33430  D060              mov.w   [r6], 14h+var_14[sp]
  FFF33432  716503            add     #3, r6, r5
  FFF33435  D45001            mov.w   [r5], 14h+var_12[sp]
  FFF33438  710104            add     #14h+var_10, sp, r1
  FFF3343B  716206            add     #6, r6, r2
  FFF3343E  6633              mov.l   #3, r3
  FFF33440  7F8F              smovf
  FFF33442  3C0730            mov.b   #30h, 14h+var_D[sp] ; '0'
  FFF33445  C5600A08          mov.b   0Ah[r6], 14h+var_C[sp]
  FFF33449  EF02              mov.l   sp, r2
  FFF3344B  71010C            add     #14h+var_8, sp, r1
  FFF3344E  054B8402          bsr.a   sub_FFF5B899  ; XREF OUT: 0xFFF5B899:sub_FFF5B899
  FFF33452  FBD24DC30000      mov.l   #byte_C34D, r13  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF33458  717C04            add     #4, r7, r12
  FFF3345B  58D3              movu.b  [r13], r3
  FFF3345D  EF02              mov.l   sp, r2
  FFF3345F  EFC1              mov.l   r12, r1
  FFF33461  6604              mov.l   #0, r4
  FFF33463  059B2C02          bsr.a   sub_FFF560FE  ; XREF OUT: 0xFFF560FE:sub_FFF560FE
  FFF33467  2E10              bra.b   loc_FFF33477  ; XREF OUT: 0xFFF33477:loc_FFF33477
loc_FFF33469:
  ; XREF IN: 0xFFF3342E(Code_Near_Jump)
  FFF33469  717C04            add     #4, r7, r12
  FFF3346C  EFC1              mov.l   r12, r1
  FFF3346E  66A3              mov.l   #0Ah, r3
  FFF33470  75422D            mov.l   #2Dh, r2 ; '-'
  FFF33473  7F88              sstr.b
  FFF33475  6618              mov.l   #1, r8
loc_FFF33477:
  ; XREF IN: 0xFFF33467(Code_Near_Jump)
  FFF33477  FBD24DC30000      mov.l   #byte_C34D, r13  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF3347D  58D5              movu.b  [r13], r5
  FFF3347F  6105              cmp     #0, r5
  FFF33481  210C              bne.b   loc_FFF3348D  ; XREF OUT: 0xFFF3348D:loc_FFF3348D
  FFF33483  3C7613            mov.b   #13h, 6[r7]
  FFF33486  3C792E            mov.b   #2Eh, 9[r7] ; '.'
  FFF33489  3C7C27            mov.b   #27h, 0Ch[r7] ; '''
  FFF3348C  0A                bra.s   loc_FFF33496  ; XREF OUT: 0xFFF33496:loc_FFF33496
loc_FFF3348D:
  ; XREF IN: 0xFFF33481(Code_Near_Jump)
  FFF3348D  3C7613            mov.b   #13h, 6[r7]
  FFF33490  3C7927            mov.b   #27h, 9[r7] ; '''
  FFF33493  3C7C22            mov.b   #22h, 0Ch[r7] ; '"'
loc_FFF33496:
  ; XREF IN: 0xFFF3348C(Code_Near_Jump)
  FFF33496  EF01              mov.l   sp, r1
  FFF33498  66B3              mov.l   #0Bh, r3
  FFF3349A  754220            mov.l   #20h, r2 ; ' '
  FFF3349D  7F88              sstr.b
  FFF3349F  B365              movu.b  0Ch[r6], r5
  FFF334A1  75552D            cmp     #2Dh, r5 ; '-'
  FFF334A4  203C              beq.b   loc_FFF334E0  ; XREF OUT: 0xFFF334E0:loc_FFF334E0
  FFF334A6  EF01              mov.l   sp, r1
  FFF334A8  71620C            add     #0Ch, r6, r2
  FFF334AB  6633              mov.l   #3, r3
  FFF334AD  7F8F              smovf
  FFF334AF  710303            add     #14h+var_11, sp, r3
  FFF334B2  D16308            mov.w   10h[r6], [r3]
  FFF334B5  710105            add     #14h+var_F, sp, r1
  FFF334B8  716213            add     #13h, r6, r2
  FFF334BB  6633              mov.l   #3, r3
  FFF334BD  7F8F              smovf
  FFF334BF  3C0830            mov.b   #30h, 14h+var_C[sp] ; '0'
  FFF334C2  C5601709          mov.b   17h[r6], 14h+var_B[sp]
  FFF334C6  EF02              mov.l   sp, r2
  FFF334C8  710110            add     #14h+var_4, sp, r1
  FFF334CB  057B8302          bsr.a   sub_FFF5B846  ; XREF OUT: 0xFFF5B846:sub_FFF5B846
  FFF334CF  717B0E            add     #0Eh, r7, r11
  FFF334D2  58D3              movu.b  [r13], r3
  FFF334D4  EF02              mov.l   sp, r2
  FFF334D6  EFB1              mov.l   r11, r1
  FFF334D8  6604              mov.l   #0, r4
  FFF334DA  05AB2D02          bsr.a   sub_FFF56285  ; XREF OUT: 0xFFF56285:sub_FFF56285
  FFF334DE  2E10              bra.b   loc_FFF334EE  ; XREF OUT: 0xFFF334EE:loc_FFF334EE
loc_FFF334E0:
  ; XREF IN: 0xFFF334A4(Code_Near_Jump)
  FFF334E0  717B0E            add     #0Eh, r7, r11
  FFF334E3  EFB1              mov.l   r11, r1
  FFF334E5  66B3              mov.l   #0Bh, r3
  FFF334E7  75422D            mov.l   #2Dh, r2 ; '-'
  FFF334EA  7F88              sstr.b
  FFF334EC  6619              mov.l   #1, r9
loc_FFF334EE:
  ; XREF IN: 0xFFF334DE(Code_Near_Jump)
  FFF334EE  58D5              movu.b  [r13], r5
  FFF334F0  6105              cmp     #0, r5
  FFF334F2  210C              bne.b   loc_FFF334FE  ; XREF OUT: 0xFFF334FE:loc_FFF334FE
  FFF334F4  3CF113            mov.b   #13h, 11h[r7]
  FFF334F7  3CF42E            mov.b   #2Eh, 14h[r7] ; '.'
  FFF334FA  3CF727            mov.b   #27h, 17h[r7] ; '''
  FFF334FD  0A                bra.s   loc_FFF33507  ; XREF OUT: 0xFFF33507:loc_FFF33507
loc_FFF334FE:
  ; XREF IN: 0xFFF334F2(Code_Near_Jump)
  FFF334FE  3CF113            mov.b   #13h, 11h[r7]
  FFF33501  3CF427            mov.b   #27h, 14h[r7] ; '''
  FFF33504  3CF722            mov.b   #22h, 17h[r7] ; '"'
loc_FFF33507:
  ; XREF IN: 0xFFF334FD(Code_Near_Jump)
  FFF33507  6108              cmp     #0, r8
  FFF33509  1D                bne.s   loc_FFF3350E  ; XREF OUT: 0xFFF3350E:loc_FFF3350E
  FFF3350A  6109              cmp     #0, r9
  FFF3350C  2010              beq.b   loc_FFF3351C  ; XREF OUT: 0xFFF3351C:loc_FFF3351C
loc_FFF3350E:
  ; XREF IN: 0xFFF33509(Code_Near_Jump)
  FFF3350E  717819            add     #19h, r7, r8
  FFF33511  EF81              mov.l   r8, r1
  FFF33513  6663              mov.l   #6, r3
  FFF33515  754214            mov.l   #14h, r2
  FFF33518  7F88              sstr.b
  FFF3351A  2E10              bra.b   loc_FFF3352A  ; XREF OUT: 0xFFF3352A:loc_FFF3352A
loc_FFF3351C:
  ; XREF IN: 0xFFF3350C(Code_Near_Jump)
  FFF3351C  717819            add     #19h, r7, r8
  FFF3351F  710310            add     #14h+var_4, sp, r3
  FFF33522  71020C            add     #14h+var_8, sp, r2
  FFF33525  EF81              mov.l   r8, r1
  FFF33527  398CC5            bsr.w   sub_FFF2FAB3  ; XREF OUT: 0xFFF2FAB3:sub_FFF2FAB3
loc_FFF3352A:
  ; XREF IN: 0xFFF3351A(Code_Near_Jump)
  FFF3352A  EF01              mov.l   sp, r1
  FFF3352C  66B3              mov.l   #0Bh, r3
  FFF3352E  754220            mov.l   #20h, r2 ; ' '
  FFF33531  7F88              sstr.b
  FFF33533  59A205            movu.b  5[r10], r2
  FFF33536  75522D            cmp     #2Dh, r2 ; '-'
  FFF33539  2062              beq.b   loc_FFF3359B  ; XREF OUT: 0xFFF3359B:loc_FFF3359B
  FFF3353B  75522A            cmp     #2Ah, r2 ; '*'
  FFF3353E  205D              beq.b   loc_FFF3359B  ; XREF OUT: 0xFFF3359B:loc_FFF3359B
  FFF33540  59AF03            movu.b  3[r10], r15
  FFF33543  59A504            movu.b  4[r10], r5
  FFF33546  761FE803          mul     #3E8h, r15
  FFF3354A  751564            mul     #64h, r5 ; 'd'
  FFF3354D  59A407            movu.b  7[r10], r4
  FFF33550  4B5F              add     r5, r15
  FFF33552  EF25              mov.l   r2, r5
  FFF33554  7344E09EAE        add     #-516120h, r4, r4
  FFF33559  63A5              mul     #0Ah, r5
  FFF3355B  4B54              add     r5, r4
  FFF3355D  59A201            movu.b  1[r10], r2
  FFF33560  59A502            movu.b  2[r10], r5
  FFF33563  7712A08601        mul     #186A0h, r2
  FFF33568  76151027          mul     #2710h, r5
  FFF3356C  58A3              movu.b  [r10], r3
  FFF3356E  4B52              add     r5, r2
  FFF33570  4B24              add     r2, r4
  FFF33572  4B4F              add     r4, r15
  FFF33574  75532D            cmp     #2Dh, r3 ; '-'
  FFF33577  2019              beq.b   loc_FFF33590  ; XREF OUT: 0xFFF33590:loc_FFF33590
  FFF33579  EF35              mov.l   r3, r5
  FFF3357B  771540420F        mul     #0F4240h, r5
  FFF33580  4BF5              add     r15, r5
  FFF33582  7051D09323FD      add     #-2DC6C30h, r5, r1
  FFF33588  05197301          bsr.a   sub_FFF4A8A1  ; XREF OUT: 0xFFF4A8A1:sub_FFF4A8A1
  FFF3358C  EF12              mov.l   r1, r2
  FFF3358E  2E13              bra.b   loc_FFF335A1  ; XREF OUT: 0xFFF335A1:loc_FFF335A1
loc_FFF33590:
  ; XREF IN: 0xFFF33577(Code_Near_Jump)
  FFF33590  71F1D0            add     #-30h, r15, r1
  FFF33593  050E7301          bsr.a   sub_FFF4A8A1  ; XREF OUT: 0xFFF4A8A1:sub_FFF4A8A1
  FFF33597  FC0712            neg     r1, r2
  FFF3359A  0F                bra.s   loc_FFF335A1  ; XREF OUT: 0xFFF335A1:loc_FFF335A1
loc_FFF3359B:
  ; XREF IN: 0xFFF33539(Code_Near_Jump), 0xFFF3353E(Code_Near_Jump)
  FFF3359B  FB22FFFFFF7F      mov.l   #7FFFFFFFh, r2
loc_FFF335A1:
  ; XREF IN: 0xFFF3358E(Code_Near_Jump), 0xFFF3359A(Code_Near_Jump)
  FFF335A1  59D301            movu.b  1[r13], r3
  FFF335A4  EF01              mov.l   sp, r1
  FFF335A6  6614              mov.l   #1, r4
  FFF335A8  71761F            add     #1Fh, r7, r6
  FFF335AB  39BBC8            bsr.w   sub_FFF2FE66  ; XREF OUT: 0xFFF2FE66:sub_FFF2FE66
  FFF335AE  EF61              mov.l   r6, r1
  FFF335B0  EF02              mov.l   sp, r2
  FFF335B2  6683              mov.l   #8, r3
  FFF335B4  7F8F              smovf
  FFF335B6  EFC1              mov.l   r12, r1
  FFF335B8  66A2              mov.l   #0Ah, r2
  FFF335BA  05B07DFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF335BE  EF12              mov.l   r1, r2
  FFF335C0  EFC1              mov.l   r12, r1
  FFF335C2  66F4              mov.l   #0Fh, r4
  FFF335C4  754330            mov.l   #30h, r3 ; '0'
  FFF335C7  058C4AFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF335CB  EFB1              mov.l   r11, r1
  FFF335CD  66B2              mov.l   #0Bh, r2
  FFF335CF  059B7DFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF335D3  EF12              mov.l   r1, r2
  FFF335D5  EFB1              mov.l   r11, r1
  FFF335D7  66F4              mov.l   #0Fh, r4
  FFF335D9  754330            mov.l   #30h, r3 ; '0'
  FFF335DC  05774AFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF335E0  EF81              mov.l   r8, r1
  FFF335E2  6662              mov.l   #6, r2
  FFF335E4  05867DFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF335E8  EF12              mov.l   r1, r2
  FFF335EA  EF81              mov.l   r8, r1
  FFF335EC  66F4              mov.l   #0Fh, r4
  FFF335EE  754330            mov.l   #30h, r3 ; '0'
  FFF335F1  05624AFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF335F5  EF61              mov.l   r6, r1
  FFF335F7  6682              mov.l   #8, r2
  FFF335F9  05717DFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF335FD  EF12              mov.l   r1, r2
  FFF335FF  EF61              mov.l   r6, r1
  FFF33601  66F4              mov.l   #0Fh, r4
  FFF33603  754330            mov.l   #30h, r3 ; '0'
  FFF33606  054D4AFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF3360A  3F6D0D            rtsd    #34h, r6-r13
