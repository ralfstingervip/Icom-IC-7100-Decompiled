; ============================================================================
; Function: sub_FFF37575
; Address:  0xFFF37575 - 0xFFF37774 (size=511 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF268E6 (sub_FFF268D9) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF36EFA (sub_FFF36EFA) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9ED50: 'P :          -          '
; ============================================================================

sub_FFF37575:
  ; XREF IN: 0xFFF268E6(Code_Near_Call)
  FFF37575  6E6D              pushm   r6-r13
  FFF37577  7100CC            add     #-34h, sp, sp
  FFF3757A  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37580  5845              movu.b  [r4], r5
  FFF37582  FBF204FEF7FF      mov.l   #unk_FFF7FE04, r15  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF37588  751530            mul     #30h, r5 ; '0'
  FFF3758B  4B5F              add     r5, r15
  FFF3758D  EDF408            mov.l   20h[r15], r4
  FFF37590  6607              mov.l   #0, r7
  FFF37592  E70F09            mov.l   r15, 34h+var_10[sp]
  FFF37595  EF76              mov.l   r7, r6
  FFF37597  EF75              mov.l   r7, r5
  FFF37599  6104              cmp     #0, r4
  FFF3759B  2021              beq.b   loc_FFF375BC  ; XREF OUT: 0xFFF375BC:loc_FFF375BC
  FFF3759D  5841              movu.b  [r4], r1
  FFF3759F  395BF9            bsr.w   sub_FFF36EFA  ; XREF OUT: 0xFFF36EFA:sub_FFF36EFA
  FFF375A2  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF375A8  EF17              mov.l   r1, r7
  FFF375AA  B0D1              movu.b  2[r5], r1
  FFF375AC  394EF9            bsr.w   sub_FFF36EFA  ; XREF OUT: 0xFFF36EFA:sub_FFF36EFA
  FFF375AF  ED0F09            mov.l   34h+var_10[sp], r15
  FFF375B2  EF16              mov.l   r1, r6
  FFF375B4  59F101            movu.b  1[r15], r1
  FFF375B7  3943F9            bsr.w   sub_FFF36EFA  ; XREF OUT: 0xFFF36EFA:sub_FFF36EFA
  FFF375BA  EF15              mov.l   r1, r5
loc_FFF375BC:
  ; XREF IN: 0xFFF3759B(Code_Near_Jump)
  FFF375BC  FB32AC070000      mov.l   #byte_7AC, r3  ; XREF OUT: 0x000007AC:byte_7AC
  FFF375C2  4367              sub     r6, r7
  FFF375C4  5834              movu.b  [r3], r4
  FFF375C6  6A26              shar    #2, r6
  FFF375C8  6A25              shar    #2, r5
  FFF375CA  DF77              mov.w   r7, r7
  FFF375CC  FB323FB40000      mov.l   #byte_B43F, r3  ; XREF OUT: 0x0000B43F:byte_B43F
  FFF375D2  6216              add     #1, r6
  FFF375D4  6215              add     #1, r5
  FFF375D6  C334              mov.b   r4, [r3]
  FFF375D8  803E              mov.b   r6, 1[r3]
  FFF375DA  80B5              mov.b   r5, 2[r3]
  FFF375DC  6107              cmp     #0, r7
  FFF375DE  290A              blt.b   loc_FFF375E8  ; XREF OUT: 0xFFF375E8:loc_FFF375E8
  FFF375E0  6147              cmp     #4, r7
  FFF375E2  2806              bge.b   loc_FFF375E8  ; XREF OUT: 0xFFF375E8:loc_FFF375E8
  FFF375E4  717501            add     #1, r7, r5
  FFF375E7  0B                bra.s   loc_FFF375EA  ; XREF OUT: 0xFFF375EA:loc_FFF375EA
loc_FFF375E8:
  ; XREF IN: 0xFFF375DE(Code_Near_Jump), 0xFFF375E2(Code_Near_Jump)
  FFF375E8  6605              mov.l   #0, r5
loc_FFF375EA:
  ; XREF IN: 0xFFF375E7(Code_Near_Jump)
  FFF375EA  FBB242B40000      mov.l   #byte_B442, r11  ; XREF OUT: 0x0000B442:byte_B442
  FFF375F0  FB423FB40000      mov.l   #byte_B43F, r4  ; XREF OUT: 0x0000B43F:byte_B43F
  FFF375F6  C745CB            mov.b   r5, 0CBh[r4]
  FFF375F9  71B501            add     #1, r11, r5
  FFF375FC  71BA19            add     #19h, r11, r10
  FFF375FF  A305              mov.l   r5, 34h+var_4[sp]
  FFF37601  E70A08            mov.l   r10, 34h+var_14[sp]
  FFF37604  E70B07            mov.l   r11, 34h+var_18[sp]
  FFF37607  3E0A00            mov.l   #0, 34h+var_C[sp]
  FFF3760A  3E0B04            mov.l   #4, 34h+var_8[sp]
  FFF3760D  FB72B0070000      mov.l   #byte_7B0, r7  ; XREF OUT: 0x000007B0:byte_7B0
  FFF37613  660D              mov.l   #0, r13
  FFF37615  FB6234080000      mov.l   #byte_834, r6  ; XREF OUT: 0x00000834:byte_834
  FFF3761B  FB82B4070000      mov.l   #byte_7B4, r8  ; XREF OUT: 0x000007B4:byte_7B4
  FFF37621  FBC214080000      mov.l   #byte_814, r12  ; XREF OUT: 0x00000814:byte_814
loc_FFF37627:
  ; XREF IN: 0xFFF376CC(Code_Near_Jump)
  FFF37627  ED090C            mov.l   34h+var_4[sp], r9
  FFF3762A  C07B              mov.b   [r7], [r11]
  FFF3762C  4BD9              add     r13, r9
  FFF3762E  EF91              mov.l   r9, r1
  FFF37630  EF82              mov.l   r8, r2
  FFF37632  754318            mov.l   #18h, r3
  FFF37635  7F8F              smovf
  FFF37637  ED0F09            mov.l   34h+var_10[sp], r15
  FFF3763A  59F528            movu.b  28h[r15], r5
  FFF3763D  6115              cmp     #1, r5
  FFF3763F  200C              beq.b   loc_FFF3764B  ; XREF OUT: 0xFFF3764B:loc_FFF3764B
  FFF37641  6125              cmp     #2, r5
  FFF37643  205C              beq.b   loc_FFF3769F  ; XREF OUT: 0xFFF3769F:loc_FFF3769F
  FFF37645  6155              cmp     #5, r5
  FFF37647  2067              beq.b   loc_FFF376AE  ; XREF OUT: 0xFFF376AE:loc_FFF376AE
  FFF37649  2E68              bra.b   loc_FFF376B1  ; XREF OUT: 0xFFF376B1:loc_FFF376B1
loc_FFF3764B:
  ; XREF IN: 0xFFF3763F(Code_Near_Jump)
  FFF3764B  AA85              mov.l   34h+var_C[sp], r5
  FFF3764D  6135              cmp     #3, r5
  FFF3764F  2862              bge.b   loc_FFF376B1  ; XREF OUT: 0xFFF376B1:loc_FFF376B1
  FFF37651  FB2250EDF9FF      mov.l   #aP_0, r2; "P :          -          "  ; XREF OUT: 0xFFF9ED50:aP_0
  FFF37657  EF01              mov.l   sp, r1
  FFF37659  754319            mov.l   #19h, r3
  FFF3765C  7F8F              smovf
  FFF3765E  FF29DA            add     r13, r10, r9
  FFF37661  EF91              mov.l   r9, r1
  FFF37663  EF02              mov.l   sp, r2
  FFF37665  754318            mov.l   #18h, r3
  FFF37668  7F8F              smovf
  FFF3766A  AA84              mov.l   34h+var_C[sp], r4
  FFF3766C  714531            add     #31h, r4, r5 ; '1'
  FFF3766F  C7B51A            mov.b   r5, 1Ah[r11]
  FFF37672  6040              sub     #4, sp
  FFF37674  ECC2              mov.l   [r12], r2
  FFF37676  F80401            mov.b   #1, 38h+var_38[sp]
  FFF37679  71B11C            add     #1Ch, r11, r1
  FFF3767C  6614              mov.l   #1, r4
  FFF3767E  6603              mov.l   #0, r3
  FFF37680  051EDAFE          bsr.a   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF37684  EDC201            mov.l   4[r12], r2
  FFF37687  F80401            mov.b   #1, 38h+var_38[sp]
  FFF3768A  71B127            add     #27h, r11, r1 ; '''
  FFF3768D  6614              mov.l   #1, r4
  FFF3768F  6603              mov.l   #0, r3
  FFF37691  050DDAFE          bsr.a   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF37695  6240              add     #4, sp
  FFF37697  EF91              mov.l   r9, r1
  FFF37699  6694              mov.l   #9, r4
  FFF3769B  75432E            mov.l   #2Eh, r3 ; '.'
  FFF3769E  08                bra.s   loc_FFF376A6  ; XREF OUT: 0xFFF376A6:loc_FFF376A6
loc_FFF3769F:
  ; XREF IN: 0xFFF37643(Code_Near_Jump)
  FFF3769F  EF91              mov.l   r9, r1
  FFF376A1  66F4              mov.l   #0Fh, r4
  FFF376A3  754330            mov.l   #30h, r3 ; '0'
loc_FFF376A6:
  ; XREF IN: 0xFFF3769E(Code_Near_Jump)
  FFF376A6  754218            mov.l   #18h, r2
  FFF376A9  05AA09FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF376AD  0C                bra.s   loc_FFF376B1  ; XREF OUT: 0xFFF376B1:loc_FFF376B1
loc_FFF376AE:
  ; XREF IN: 0xFFF37647(Code_Near_Jump)
  FFF376AE  C46B31            mov.b   [r6], 31h[r11]
loc_FFF376B1:
  ; XREF IN: 0xFFF37649(Code_Near_Jump), 0xFFF3764F(Code_Near_Jump), 0xFFF376AD(Code_Near_Jump)
  FFF376B1  AA85              mov.l   34h+var_C[sp], r5
  FFF376B3  6216              add     #1, r6
  FFF376B5  6215              add     #1, r5
  FFF376B7  A285              mov.l   r5, 34h+var_C[sp]
  FFF376B9  AA8D              mov.l   34h+var_8[sp], r5
  FFF376BB  71DD32            add     #32h, r13, r13 ; '2'
  FFF376BE  71BB32            add     #32h, r11, r11 ; '2'
  FFF376C1  628C              add     #8, r12
  FFF376C3  6217              add     #1, r7
  FFF376C5  718818            add     #18h, r8, r8
  FFF376C8  6015              sub     #1, r5
  FFF376CA  A28D              mov.l   r5, 34h+var_8[sp]
  FFF376CC  3B5BFF            bne.w   loc_FFF37627  ; XREF OUT: 0xFFF37627:loc_FFF37627
  FFF376CF  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF376D5  5855              movu.b  [r5], r5
  FFF376D7  ED0A07            mov.l   34h+var_18[sp], r10
  FFF376DA  6115              cmp     #1, r5
  FFF376DC  15                beq.s   loc_FFF376E1  ; XREF OUT: 0xFFF376E1:loc_FFF376E1
  FFF376DD  6125              cmp     #2, r5
  FFF376DF  215E              bne.b   loc_FFF3773D  ; XREF OUT: 0xFFF3773D:loc_FFF3773D
loc_FFF376E1:
  ; XREF IN: 0xFFF376DC(Code_Near_Jump)
  FFF376E1  6646              mov.l   #4, r6
loc_FFF376E3:
  ; XREF IN: 0xFFF3773B(Code_Near_Jump)
  FFF376E3  58A5              movu.b  [r10], r5
  FFF376E5  755526            cmp     #26h, r5 ; '&'
  FFF376E8  2125              bne.b   loc_FFF3770D  ; XREF OUT: 0xFFF3770D:loc_FFF3770D
  FFF376EA  FB32D41A0100      mov.l   #byte_11AD4, r3  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF376F0  5835              movu.b  [r3], r5
  FFF376F2  6115              cmp     #1, r5
  FFF376F4  2014              beq.b   loc_FFF37708  ; XREF OUT: 0xFFF37708:loc_FFF37708
  FFF376F6  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF376FC  5A453001          movu.b  130h[r4], r5
  FFF37700  6115              cmp     #1, r5
  FFF37702  16                beq.s   loc_FFF37708  ; XREF OUT: 0xFFF37708:loc_FFF37708
  FFF37703  754527            mov.l   #27h, r5 ; '''
  FFF37706  2E2E              bra.b   loc_FFF37734  ; XREF OUT: 0xFFF37734:loc_FFF37734
loc_FFF37708:
  ; XREF IN: 0xFFF376F4(Code_Near_Jump), 0xFFF37702(Code_Near_Jump)
  FFF37708  754528            mov.l   #28h, r5 ; '('
  FFF3770B  2E29              bra.b   loc_FFF37734  ; XREF OUT: 0xFFF37734:loc_FFF37734
loc_FFF3770D:
  ; XREF IN: 0xFFF376E8(Code_Near_Jump)
  FFF3770D  755520            cmp     #20h, r5 ; ' '
  FFF37710  2112              bne.b   loc_FFF37722  ; XREF OUT: 0xFFF37722:loc_FFF37722
  FFF37712  05B6F6FF          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF37716  754521            mov.l   #21h, r5 ; '!'
  FFF37719  6101              cmp     #0, r1
  FFF3771B  2019              beq.b   loc_FFF37734  ; XREF OUT: 0xFFF37734:loc_FFF37734
  FFF3771D  754522            mov.l   #22h, r5 ; '"'
  FFF37720  2E14              bra.b   loc_FFF37734  ; XREF OUT: 0xFFF37734:loc_FFF37734
loc_FFF37722:
  ; XREF IN: 0xFFF37710(Code_Near_Jump)
  FFF37722  755523            cmp     #23h, r5 ; '#'
  FFF37725  2111              bne.b   loc_FFF37736  ; XREF OUT: 0xFFF37736:loc_FFF37736
  FFF37727  0583BE00          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF3772B  754524            mov.l   #24h, r5 ; '$'
  FFF3772E  6101              cmp     #0, r1
  FFF37730  14                beq.s   loc_FFF37734  ; XREF OUT: 0xFFF37734:loc_FFF37734
  FFF37731  754525            mov.l   #25h, r5 ; '%'
loc_FFF37734:
  ; XREF IN: 0xFFF37706(Code_Near_Jump), 0xFFF3770B(Code_Near_Jump), 0xFFF3771B(Code_Near_Jump), 0xFFF37720(Code_Near_Jump), 0xFFF37730(Code_Near_Jump)
  FFF37734  C3A5              mov.b   r5, [r10]
loc_FFF37736:
  ; XREF IN: 0xFFF37725(Code_Near_Jump)
  FFF37736  71AA32            add     #32h, r10, r10 ; '2'
  FFF37739  6016              sub     #1, r6
  FFF3773B  21A8              bne.b   loc_FFF376E3  ; XREF OUT: 0xFFF376E3:loc_FFF376E3
loc_FFF3773D:
  ; XREF IN: 0xFFF376DF(Code_Near_Jump)
  FFF3773D  FB220BB50000      mov.l   #byte_B50B, r2  ; XREF OUT: 0x0000B50B:byte_B50B
  FFF37743  6621              mov.l   #2, r1
  FFF37745  05DAD8FE          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF37749  FB423FB40000      mov.l   #byte_B43F, r4  ; XREF OUT: 0x0000B43F:byte_B43F
  FFF3774F  5945CC            movu.b  0CCh[r4], r5
  FFF37752  755565            cmp     #65h, r5 ; 'e'
  FFF37755  200F              beq.b   loc_FFF37764  ; XREF OUT: 0xFFF37764:loc_FFF37764
  FFF37757  755566            cmp     #66h, r5 ; 'f'
  FFF3775A  12                beq.s   loc_FFF37764  ; XREF OUT: 0xFFF37764:loc_FFF37764
  FFF3775B  755567            cmp     #67h, r5 ; 'g'
  FFF3775E  16                beq.s   loc_FFF37764  ; XREF OUT: 0xFFF37764:loc_FFF37764
  FFF3775F  755568            cmp     #68h, r5 ; 'h'
  FFF37762  210F              bne.b   loc_FFF37771  ; XREF OUT: 0xFFF37771:loc_FFF37771
loc_FFF37764:
  ; XREF IN: 0xFFF37755(Code_Near_Jump), 0xFFF3775A(Code_Near_Jump), 0xFFF3775E(Code_Near_Jump)
  FFF37764  FB423FB40000      mov.l   #byte_B43F, r4  ; XREF OUT: 0x0000B43F:byte_B43F
  FFF3776A  F944CB00          mov.b   #0, 0CBh[r4]
  FFF3776E  3F6D15            rtsd    #54h, r6-r13 ; 'T'
loc_FFF37771:
  ; XREF IN: 0xFFF37762(Code_Near_Jump)
  FFF37771  3F6D15            rtsd    #54h, r6-r13
