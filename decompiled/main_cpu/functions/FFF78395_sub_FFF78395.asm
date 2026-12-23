; ============================================================================
; Function: sub_FFF78395
; Address:  0xFFF78395 - 0xFFF78653 (size=702 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF6105F (sub_FFF6104A) [Code_Near_Call]
;   <- 0xFFF79B94 (sub_FFF79B1D) [Code_Near_Call]
;   <- 0xFFF79BB2 (sub_FFF79B1D) [Code_Near_Call]
;   <- 0xFFF7A61E (sub_FFF7A5F7) [Code_Near_Call]
;   <- 0xFFF7A636 (sub_FFF7A5F7) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF7A588 (sub_FFF7A588) [Code_Near_Call]
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF77EA6 (sub_FFF77EA6) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF780B2 (sub_FFF780B2) [Code_Near_Call]
;   -> 0xFFF77FD0 (sub_FFF77FD0) [Code_Near_Call]
;   -> 0xFFF78326 (sub_FFF78326) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF78099 (sub_FFF78099) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF78395:
  ; XREF IN: 0xFFF6105F(Code_Near_Call), 0xFFF79B94(Code_Near_Call), 0xFFF79BB2(Code_Near_Call), 0xFFF7A61E(Code_Near_Call), 0xFFF7A636(Code_Near_Call)
  FFF78395  6E6C              pushm   r6-r12
  FFF78397  710098            add     #-68h, sp, sp
  FFF7839A  6608              mov.l   #0, r8
  FFF7839C  EF39              mov.l   r3, r9
  FFF7839E  EF17              mov.l   r1, r7
  FFF783A0  E302              mov.l   r2, 68h+var_68[sp]
  FFF783A2  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF783A8  E70803            mov.l   r8, 68h+var_5C[sp]
  FFF783AB  710104            add     #68h+var_64, sp, r1
  FFF783AE  6643              mov.l   #4, r3
  FFF783B0  EF4B              mov.l   r4, r11
  FFF783B2  EC5A              mov.l   [r5], r10
  FFF783B4  05D42100          bsr.a   sub_FFF7A588  ; XREF OUT: 0xFFF7A588:sub_FFF7A588
  FFF783B8  711600            add     #0, r1, r6
  FFF783BB  3B8E02            bne.w   loc_FFF78649  ; XREF OUT: 0xFFF78649:loc_FFF78649
  FFF783BE  710204            add     #68h+var_64, sp, r2
  FFF783C1  E302              mov.l   r2, 68h+var_68[sp]
  FFF783C3  EF71              mov.l   r7, r1
  FFF783C5  393CFA            bsr.w   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF783C8  711C00            add     #0, r1, r12
  FFF783CB  2805              bge.b   loc_FFF783D0  ; XREF OUT: 0xFFF783D0:loc_FFF783D0
  FFF783CD  388102            bra.w   loc_FFF7864E  ; XREF OUT: 0xFFF7864E:loc_FFF7864E
loc_FFF783D0:
  ; XREF IN: 0xFFF783CB(Code_Near_Jump)
  FFF783D0  710208            add     #68h+var_60, sp, r2
  FFF783D3  EF91              mov.l   r9, r1
  FFF783D5  39D1FA            bsr.w   sub_FFF77EA6  ; XREF OUT: 0xFFF77EA6:sub_FFF77EA6
  FFF783D8  711600            add     #0, r1, r6
  FFF783DB  3B6E02            bne.w   loc_FFF78649  ; XREF OUT: 0xFFF78649:loc_FFF78649
  FFF783DE  ECA1              mov.l   [r10], r1
  FFF783E0  05552100          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF783E4  6611              mov.l   #1, r1
  FFF783E6  3982FC            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF783E9  711600            add     #0, r1, r6
  FFF783EC  3B3D02            bne.w   loc_FFF78629  ; XREF OUT: 0xFFF78629:loc_FFF78629
  FFF783EF  EDA502            mov.l   8[r10], r5
  FFF783F2  6105              cmp     #0, r5
  FFF783F4  18                bne.s   loc_FFF783FC  ; XREF OUT: 0xFFF783FC:loc_FFF783FC
  FFF783F5  FB6AF7B9          mov.l   #-4609h, r6
  FFF783F9  382D02            bra.w   loc_FFF78626  ; XREF OUT: 0xFFF78626:loc_FFF78626
loc_FFF783FC:
  ; XREF IN: 0xFFF783F4(Code_Near_Jump)
  FFF783FC  EFB9              mov.l   r11, r9
  FFF783FE  6419              and     #1, r9
  FFF78400  6109              cmp     #0, r9
  FFF78402  FCDB41            scne.l  r4
  FFF78405  EF58              mov.l   r5, r8
  FFF78407  E55A0702          mov.l   1Ch[r5], 8[r10]
  FFF7840B  E35C              mov.l   r12, [r5]
  FFF7840D  90D4              mov.w   r4, 4[r5]
  FFF7840F  7C4B              btst    #4, r11
  FFF78411  15                beq.s   loc_FFF78416  ; XREF OUT: 0xFFF78416:loc_FFF78416
  FFF78412  7844              bset    #4, r4
  FFF78414  2E0D              bra.b   loc_FFF78421  ; XREF OUT: 0xFFF78421:loc_FFF78421
loc_FFF78416:
  ; XREF IN: 0xFFF78411(Code_Near_Jump)
  FFF78416  7C5B              btst    #5, r11
  FFF78418  14                beq.s   loc_FFF7841C  ; XREF OUT: 0xFFF7841C:loc_FFF7841C
  FFF78419  7854              bset    #5, r4
  FFF7841B  0E                bra.s   loc_FFF78421  ; XREF OUT: 0xFFF78421:loc_FFF78421
loc_FFF7841C:
  ; XREF IN: 0xFFF78418(Code_Near_Jump)
  FFF7841C  7C6B              btst    #6, r11
  FFF7841E  16                beq.s   loc_FFF78424  ; XREF OUT: 0xFFF78424:loc_FFF78424
  FFF7841F  7864              bset    #6, r4
loc_FFF78421:
  ; XREF IN: 0xFFF78414(Code_Near_Jump), 0xFFF7841B(Code_Near_Jump)
  FFF78421  D78402            mov.w   r4, 4[r8]
loc_FFF78424:
  ; XREF IN: 0xFFF7841E(Code_Near_Jump)
  FFF78424  7C2B              btst    #2, r11
  FFF78426  14                beq.s   loc_FFF7842A  ; XREF OUT: 0xFFF7842A:loc_FFF7842A
  FFF78427  F18205            bset    #2, 5[r8].b
loc_FFF7842A:
  ; XREF IN: 0xFFF78426(Code_Near_Jump)
  FFF7842A  7C3B              btst    #3, r11
  FFF7842C  14                beq.s   loc_FFF78430  ; XREF OUT: 0xFFF78430:loc_FFF78430
  FFF7842D  F18305            bset    #3, 5[r8].b
loc_FFF78430:
  ; XREF IN: 0xFFF7842C(Code_Near_Jump)
  FFF78430  7CCB              btst    #0Ch, r11
  FFF78432  200C              beq.b   loc_FFF7843E  ; XREF OUT: 0xFFF7843E:loc_FFF7843E
  FFF78434  5D8502            movu.w  4[r8], r5
  FFF78437  76350410          or      #1004h, r5
  FFF7843B  D78502            mov.w   r5, 4[r8]
loc_FFF7843E:
  ; XREF IN: 0xFFF78432(Code_Near_Jump)
  FFF7843E  6605              mov.l   #0, r5
  FFF78440  E7850D            mov.l   r5, 34h[r8]
  FFF78443  E78502            mov.l   r5, 8[r8]
  FFF78446  E78503            mov.l   r5, 0Ch[r8]
  FFF78449  E5080205          mov.l   68h+var_60[sp], 14h[r8]
  FFF7844D  A884              mov.l   68h+var_60[sp], r4
  FFF7844F  EFC2              mov.l   r12, r2
  FFF78451  E5480104          mov.l   4[r4], 10h[r8]
  FFF78455  E78506            mov.l   r5, 18h[r8]
  FFF78458  EDA103            mov.l   0Ch[r10], r1
  FFF7845B  3957FC            bsr.w   sub_FFF780B2  ; XREF OUT: 0xFFF780B2:sub_FFF780B2
  FFF7845E  6101              cmp     #0, r1
  FFF78460  3BC201            bne.w   loc_FFF78622  ; XREF OUT: 0xFFF78622:loc_FFF78622
  FFF78463  3E8700            mov.l   #0, 68h+var_C[sp]
  FFF78466  EDA103            mov.l   0Ch[r10], r1
loc_FFF78469:
  ; XREF IN: 0xFFF78480(Code_Near_Jump)
  FFF78469  EC02              mov.l   68h+var_68[sp], r2
  FFF7846B  5825              movu.b  [r2], r5
  FFF7846D  6105              cmp     #0, r5
  FFF7846F  2017              beq.b   loc_FFF78486  ; XREF OUT: 0xFFF78486:loc_FFF78486
  FFF78471  71030C            add     #68h+var_5C, sp, r3
  FFF78474  EF02              mov.l   sp, r2
  FFF78476  395AFB            bsr.w   sub_FFF77FD0  ; XREF OUT: 0xFFF77FD0:sub_FFF77FD0
  FFF78479  6101              cmp     #0, r1
  FFF7847B  17                beq.s   loc_FFF78482  ; XREF OUT: 0xFFF78482:loc_FFF78482
  FFF7847C  A589              mov.l   r1, 68h+var_C[sp]
  FFF7847E  A991              mov.l   18h[r1], r1
  FFF78480  2EE9              bra.b   loc_FFF78469  ; XREF OUT: 0xFFF78469:loc_FFF78469
loc_FFF78482:
  ; XREF IN: 0xFFF7847B(Code_Near_Jump)
  FFF78482  EC02              mov.l   68h+var_68[sp], r2
  FFF78484  5825              movu.b  [r2], r5
loc_FFF78486:
  ; XREF IN: 0xFFF7846F(Code_Near_Jump)
  FFF78486  6105              cmp     #0, r5
  FFF78488  3A9A01            beq.w   loc_FFF78622  ; XREF OUT: 0xFFF78622:loc_FFF78622
  FFF7848B  EF21              mov.l   r2, r1
  FFF7848D  6602              mov.l   #0, r2
  FFF7848F  FB36FF            mov.l   #-1, r3
  FFF78492  7F80              suntil.b
  FFF78494  FB56FE            mov.l   #-2, r5
  FFF78497  4335              sub     r3, r5
  FFF78499  D78503            mov.w   r5, 6[r8]
  FFF7849C  DF55              mov.w   r5, r5
  FFF7849E  755510            cmp     #10h, r5
  FFF784A1  2909              blt.b   loc_FFF784AA  ; XREF OUT: 0xFFF784AA:loc_FFF784AA
  FFF784A3  FB6AF4B9          mov.l   #-460Ch, r6
  FFF784A7  387F01            bra.w   loc_FFF78626  ; XREF OUT: 0xFFF78626:loc_FFF78626
loc_FFF784AA:
  ; XREF IN: 0xFFF784A1(Code_Near_Jump)
  FFF784AA  EC02              mov.l   68h+var_68[sp], r2
  FFF784AC  718124            add     #24h, r8, r1 ; '$'
  FFF784AF  FB36FF            mov.l   #-1, r3
  FFF784B2  7F87              smovu
  FFF784B4  AD8C              mov.l   68h+var_C[sp], r4
  FFF784B6  6104              cmp     #0, r4
  FFF784B8  2063              beq.b   loc_FFF7851B  ; XREF OUT: 0xFFF7851B:loc_FFF7851B
  FFF784BA  A8C5              mov.l   8[r4], r5
  FFF784BC  710110            add     #68h+var_58, sp, r1
  FFF784BF  6215              add     #1, r5
  FFF784C1  A0C5              mov.l   r5, 8[r4]
  FFF784C3  754338            mov.l   #38h, r3 ; '8'
  FFF784C6  6602              mov.l   #0, r2
  FFF784C8  7F88              sstr.b
  FFF784CA  710510            add     #68h+var_58, sp, r5
  FFF784CD  7EA5              push.l  r5
  FFF784CF  718534            add     #34h, r8, r5 ; '4'
  FFF784D2  7EA5              push.l  r5
  FFF784D4  710550            add     #70h+var_20, sp, r5
  FFF784D7  7EA5              push.l  r5
  FFF784D9  71030C            add     #74h+var_68, sp, r3
  FFF784DC  6602              mov.l   #0, r2
  FFF784DE  710168            add     #74h+var_C, sp, r1
  FFF784E1  6644              mov.l   #4, r4
  FFF784E3  3943FE            bsr.w   sub_FFF78326  ; XREF OUT: 0xFFF78326:sub_FFF78326
  FFF784E6  62C0              add     #0Ch, sp
  FFF784E8  AD8C              mov.l   68h+var_C[sp], r4
  FFF784EA  EF16              mov.l   r1, r6
  FFF784EC  6104              cmp     #0, r4
  FFF784EE  17                beq.s   loc_FFF784F5  ; XREF OUT: 0xFFF784F5:loc_FFF784F5
  FFF784EF  A8C5              mov.l   8[r4], r5
  FFF784F1  6015              sub     #1, r5
  FFF784F3  A0C5              mov.l   r5, 8[r4]
loc_FFF784F5:
  ; XREF IN: 0xFFF784EE(Code_Near_Jump)
  FFF784F5  6106              cmp     #0, r6
  FFF784F7  3B2F01            bne.w   loc_FFF78626  ; XREF OUT: 0xFFF78626:loc_FFF78626
  FFF784FA  ED810D            mov.l   34h[r8], r1
  FFF784FD  FB6AEDB9          mov.l   #-4613h, r6
  FFF78501  391AEF            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF78504  ED840D            mov.l   34h[r8], r4
  FFF78507  5845              movu.b  [r4], r5
  FFF78509  6125              cmp     #2, r5
  FFF7850B  3B1B01            bne.w   loc_FFF78626  ; XREF OUT: 0xFFF78626:loc_FFF78626
  FFF7850E  A8C5              mov.l   8[r4], r5
  FFF78510  FB6AF5B9          mov.l   #-460Bh, r6
  FFF78514  6115              cmp     #1, r5
  FFF78516  3B1001            bne.w   loc_FFF78626  ; XREF OUT: 0xFFF78626:loc_FFF78626
  FFF78519  2E29              bra.b   loc_FFF78542  ; XREF OUT: 0xFFF78542:loc_FFF78542
loc_FFF7851B:
  ; XREF IN: 0xFFF784B8(Code_Near_Jump)
  FFF7851B  DD8303            mov.w   6[r8], r3
  FFF7851E  6103              cmp     #0, r3
  FFF78520  2A05              bgt.b   loc_FFF78525  ; XREF OUT: 0xFFF78525:loc_FFF78525
  FFF78522  38FB00            bra.w   loc_FFF7861D  ; XREF OUT: 0xFFF7861D:loc_FFF7861D
loc_FFF78525:
  ; XREF IN: 0xFFF78520(Code_Near_Jump)
  FFF78525  EC02              mov.l   68h+var_68[sp], r2
  FFF78527  5825              movu.b  [r2], r5
  FFF78529  75552F            cmp     #2Fh, r5 ; '/'
  FFF7852C  15                beq.s   loc_FFF78531  ; XREF OUT: 0xFFF78531:loc_FFF78531
  FFF7852D  75555C            cmp     #5Ch, r5 ; '\'
  FFF78530  1F                bne.s   loc_FFF78537  ; XREF OUT: 0xFFF78537:loc_FFF78537
loc_FFF78531:
  ; XREF IN: 0xFFF7852C(Code_Near_Jump)
  FFF78531  B02D              movu.b  1[r2], r5
  FFF78533  6105              cmp     #0, r5
  FFF78535  200D              beq.b   loc_FFF78542  ; XREF OUT: 0xFFF78542:loc_FFF78542
loc_FFF78537:
  ; XREF IN: 0xFFF78530(Code_Near_Jump)
  FFF78537  6012              sub     #1, r2
  FFF78539  FEC324            movu.b  [r3, r2], r4
  FFF7853C  75543A            cmp     #3Ah, r4 ; ':'
  FFF7853F  3BDE00            bne.w   loc_FFF7861D  ; XREF OUT: 0xFFF7861D:loc_FFF7861D
loc_FFF78542:
  ; XREF IN: 0xFFF78519(Code_Near_Jump), 0xFFF78535(Code_Near_Jump)
  FFF78542  FDA8C5            shar    #8, r12, r5
  FFF78545  5B55              movu.b  r5, r5
  FFF78547  FB72207FF8FF      mov.l   #byte_FFF87F20, r7; BE32 data -> 0xFFF9F9FC  ; XREF OUT: 0xFFF87F20:byte_FFF87F20
  FFF7854D  6C35              shll    #3, r5
  FFF7854F  4B57              add     r5, r7
  FFF78551  A87D              mov.l   4[r7], r5
  FFF78553  EC5F              mov.l   [r5], r15
  FFF78555  710560            add     #68h+var_8, sp, r5
  FFF78558  7EA5              push.l  r5
  FFF7855A  71853C            add     #3Ch, r8, r5 ; '<'
  FFF7855D  7EA5              push.l  r5
  FFF7855F  718440            add     #40h, r8, r4 ; '@'
  FFF78562  718338            add     #38h, r8, r3 ; '8'
  FFF78565  6109              cmp     #0, r9
  FFF78567  FCDB20            sceq.l  r2
  FFF7856A  EFC1              mov.l   r12, r1
  FFF7856C  7F1F              jsr     r15
  FFF7856E  6280              add     #8, sp
  FFF78570  711600            add     #0, r1, r6
  FFF78573  3BB300            bne.w   loc_FFF78626  ; XREF OUT: 0xFFF78626:loc_FFF78626
  FFF78576  AE05              mov.l   68h+var_8[sp], r5
  FFF78578  EFB2              mov.l   r11, r2
  FFF7857A  C78544            mov.b   r5, 44h[r8]
  FFF7857D  F9861E00          mov.l   #0, 78h[r8]
  FFF78581  ED8504            mov.l   10h[r8], r5
  FFF78584  EF81              mov.l   r8, r1
  FFF78586  A85C              mov.l   4[r5], r4
  FFF78588  7F14              jsr     r4
  FFF7858A  711600            add     #0, r1, r6
  FFF7858D  2010              beq.b   loc_FFF7859D  ; XREF OUT: 0xFFF7859D:loc_FFF7859D
  FFF7858F  A87D              mov.l   4[r7], r5
  FFF78591  ED810E            mov.l   38h[r8], r1
  FFF78594  A85C              mov.l   4[r5], r4
  FFF78596  EFC2              mov.l   r12, r2
  FFF78598  7F14              jsr     r4
  FFF7859A  388C00            bra.w   loc_FFF78626  ; XREF OUT: 0xFFF78626:loc_FFF78626
loc_FFF7859D:
  ; XREF IN: 0xFFF7858D(Code_Near_Jump)
  FFF7859D  ED850D            mov.l   34h[r8], r5
  FFF785A0  6105              cmp     #0, r5
  FFF785A2  14                beq.s   loc_FFF785A6  ; XREF OUT: 0xFFF785A6:loc_FFF785A6
  FFF785A3  F15503            bset    #5, 3[r5].b
loc_FFF785A6:
  ; XREF IN: 0xFFF785A2(Code_Near_Jump)
  FFF785A6  AD8D              mov.l   68h+var_C[sp], r5
  FFF785A8  6105              cmp     #0, r5
  FFF785AA  2019              beq.b   loc_FFF785C3  ; XREF OUT: 0xFFF785C3:loc_FFF785C3
  FFF785AC  A88D              mov.l   68h+var_5C[sp], r5
  FFF785AE  6105              cmp     #0, r5
  FFF785B0  2126              bne.b   loc_FFF785D6  ; XREF OUT: 0xFFF785D6:loc_FFF785D6
  FFF785B2  F9860800          mov.l   #0, 20h[r8]
  FFF785B6  AD8D              mov.l   68h+var_C[sp], r5
  FFF785B8  E5580607          mov.l   18h[r5], 1Ch[r8]
  FFF785BC  AD8D              mov.l   68h+var_C[sp], r5
  FFF785BE  E75806            mov.l   r8, 18h[r5]
  FFF785C1  2E22              bra.b   loc_FFF785E3  ; XREF OUT: 0xFFF785E3:loc_FFF785E3
loc_FFF785C3:
  ; XREF IN: 0xFFF785AA(Code_Near_Jump)
  FFF785C3  A88D              mov.l   68h+var_5C[sp], r5
  FFF785C5  6105              cmp     #0, r5
  FFF785C7  210F              bne.b   loc_FFF785D6  ; XREF OUT: 0xFFF785D6:loc_FFF785D6
  FFF785C9  F9860800          mov.l   #0, 20h[r8]
  FFF785CD  E5A80307          mov.l   0Ch[r10], 1Ch[r8]
  FFF785D1  E7A803            mov.l   r8, 0Ch[r10]
  FFF785D4  2E0F              bra.b   loc_FFF785E3  ; XREF OUT: 0xFFF785E3:loc_FFF785E3
loc_FFF785D6:
  ; XREF IN: 0xFFF785B0(Code_Near_Jump), 0xFFF785C7(Code_Near_Jump)
  FFF785D6  E5580707          mov.l   1Ch[r5], 1Ch[r8]
  FFF785DA  E5080308          mov.l   68h+var_5C[sp], 20h[r8]
  FFF785DE  A88D              mov.l   68h+var_5C[sp], r5
  FFF785E0  E75807            mov.l   r8, 1Ch[r5]
loc_FFF785E3:
  ; XREF IN: 0xFFF785C1(Code_Near_Jump), 0xFFF785D4(Code_Near_Jump)
  FFF785E3  ED8507            mov.l   1Ch[r8], r5
  FFF785E6  6105              cmp     #0, r5
  FFF785E8  14                beq.s   loc_FFF785EC  ; XREF OUT: 0xFFF785EC:loc_FFF785EC
  FFF785E9  E75808            mov.l   r8, 20h[r5]
loc_FFF785EC:
  ; XREF IN: 0xFFF785E8(Code_Near_Jump)
  FFF785EC  EDA504            mov.l   10h[r10], r5
  FFF785EF  6105              cmp     #0, r5
  FFF785F1  1C                bne.s   loc_FFF785F5  ; XREF OUT: 0xFFF785F5:loc_FFF785F5
  FFF785F2  E7A804            mov.l   r8, 10h[r10]
loc_FFF785F5:
  ; XREF IN: 0xFFF785F1(Code_Near_Jump)
  FFF785F5  A87C              mov.l   4[r7], r4
  FFF785F7  A945              mov.l   10h[r4], r5
  FFF785F9  6105              cmp     #0, r5
  FFF785FB  2014              beq.b   loc_FFF7860F  ; XREF OUT: 0xFFF7860F:loc_FFF7860F
  FFF785FD  3E8900            mov.l   #0, 68h+var_4[sp]
  FFF78600  A945              mov.l   10h[r4], r5
  FFF78602  710364            add     #68h+var_4, sp, r3
  FFF78605  FB2204000240      mov.l   #40020004h, r2
  FFF7860B  EFC1              mov.l   r12, r1
  FFF7860D  7F15              jsr     r5
loc_FFF7860F:
  ; XREF IN: 0xFFF785FB(Code_Near_Jump)
  FFF7860F  398AFA            bsr.w   sub_FFF78099  ; XREF OUT: 0xFFF78099:sub_FFF78099
  FFF78612  ECA1              mov.l   [r10], r1
  FFF78614  05371F00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF78618  6601              mov.l   #0, r1
  FFF7861A  3F6C21            rtsd    #84h, r6-r12
loc_FFF7861D:
  ; XREF IN: 0xFFF78522(Code_Near_Jump), 0xFFF7853F(Code_Near_Jump)
  FFF7861D  FB6AEAB9          mov.l   #-4616h, r6
  FFF78621  0D                bra.s   loc_FFF78626  ; XREF OUT: 0xFFF78626:loc_FFF78626
loc_FFF78622:
  ; XREF IN: 0xFFF78460(Code_Near_Jump), 0xFFF78488(Code_Near_Jump)
  FFF78622  FB6AF6B9          mov.l   #-460Ah, r6
loc_FFF78626:
  ; XREF IN: 0xFFF783F9(Code_Near_Jump), 0xFFF784A7(Code_Near_Jump), 0xFFF784F7(Code_Near_Jump), 0xFFF7850B(Code_Near_Jump), 0xFFF78516(Code_Near_Jump), 0xFFF78573(Code_Near_Jump), 0xFFF7859A(Code_Near_Jump), 0xFFF78621(Code_Near_Jump)
  FFF78626  3973FA            bsr.w   sub_FFF78099  ; XREF OUT: 0xFFF78099:sub_FFF78099
loc_FFF78629:
  ; XREF IN: 0xFFF783EC(Code_Near_Jump)
  FFF78629  6108              cmp     #0, r8
  FFF7862B  2018              beq.b   loc_FFF78643  ; XREF OUT: 0xFFF78643:loc_FFF78643
  FFF7862D  ED810D            mov.l   34h[r8], r1
  FFF78630  6101              cmp     #0, r1
  FFF78632  16                beq.s   loc_FFF78638  ; XREF OUT: 0xFFF78638:loc_FFF78638
  FFF78633  6602              mov.l   #0, r2
  FFF78635  39F3EF            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF78638:
  ; XREF IN: 0xFFF78632(Code_Near_Jump)
  FFF78638  F9850200          mov.w   #0, 4[r8]
  FFF7863C  E5A80207          mov.l   8[r10], 1Ch[r8]
  FFF78640  E7A802            mov.l   r8, 8[r10]
loc_FFF78643:
  ; XREF IN: 0xFFF7862B(Code_Near_Jump)
  FFF78643  ECA1              mov.l   [r10], r1
  FFF78645  05061F00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
loc_FFF78649:
  ; XREF IN: 0xFFF783BB(Code_Near_Jump), 0xFFF783DB(Code_Near_Jump)
  FFF78649  EF61              mov.l   r6, r1
  FFF7864B  3F6C21            rtsd    #84h, r6-r12
loc_FFF7864E:
  ; XREF IN: 0xFFF783CD(Code_Near_Jump)
  FFF7864E  EFC1              mov.l   r12, r1
  FFF78650  3F6C21            rtsd    #84h, r6-r12
