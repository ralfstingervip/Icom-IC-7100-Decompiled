; ============================================================================
; Function: sub_FFF703EC
; Address:  0xFFF703EC - 0xFFF704D3 (size=231 bytes, chunks=1)
; Callers (16):
;   <- 0xFFF70981 (sub_FFF70974) [Code_Near_Call]
;   <- 0xFFF709AB (sub_FFF70974) [Code_Near_Call]
;   <- 0xFFF70B47 (sub_FFF70B3A) [Code_Near_Call]
;   <- 0xFFF70B88 (sub_FFF70B3A) [Code_Near_Call]
;   <- 0xFFF70B9F (sub_FFF70B3A) [Code_Near_Call]
;   <- 0xFFF70DC4 (sub_FFF70DB3) [Code_Near_Call]
;   <- 0xFFF70F92 (sub_FFF70EF6) [Code_Near_Call]
;   <- 0xFFF70FCA (sub_FFF70FBB) [Code_Near_Call]
;   <- 0xFFF71075 (sub_FFF71066) [Code_Near_Call]
;   <- 0xFFF7111F (sub_FFF71111) [Code_Near_Call]
;   <- 0xFFF71178 (sub_FFF71164) [Code_Near_Call]
;   <- 0xFFF7120F (sub_FFF711A1) [Code_Near_Call]
;   <- 0xFFF712C5 (sub_FFF712B7) [Code_Near_Call]
;   <- 0xFFF71325 (sub_FFF71302) [Code_Near_Call]
;   <- 0xFFF713E8 (sub_FFF71378) [Code_Near_Call]
;   <- 0xFFF7151A (sub_FFF714F7) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF70909 (sub_FFF70909) [Code_Near_Call]
;   -> 0xFFF704D3 (sub_FFF704D3) [Code_Near_Call]
;   -> 0xFFF7057E (sub_FFF7057E) [Code_Near_Call]
;   -> 0xFFF70372 (sub_FFF70372) [Code_Near_Call]
;   -> 0xFFF70636 (sub_FFF70636) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF703EC:
  ; XREF IN: 0xFFF70981(Code_Near_Call), 0xFFF709AB(Code_Near_Call), 0xFFF70B47(Code_Near_Call), 0xFFF70B88(Code_Near_Call), 0xFFF70B9F(Code_Near_Call), 0xFFF70DC4(Code_Near_Call), 0xFFF70F92(Code_Near_Call), 0xFFF70FCA(Code_Near_Call), ... (+8)
  FFF703EC  6E6B              pushm   r6-r11
  FFF703EE  6040              sub     #4, sp
  FFF703F0  FB72A42B0100      mov.l   #byte_12BA4, r7  ; XREF OUT: 0x00012BA4:byte_12BA4
  FFF703F6  E302              mov.l   r2, 4+var_4[sp]
  FFF703F8  C371              mov.b   r1, [r7]
  FFF703FA  C40701            mov.b   4+var_4[sp], 1[r7]
  FFF703FD  C5070102          mov.b   4+var_3[sp], 2[r7]
  FFF70401  C5070203          mov.b   4+var_2[sp], 3[r7]
  FFF70405  C5070304          mov.b   4+var_1[sp], 4[r7]
  FFF70409  EF71              mov.l   r7, r1
  FFF7040B  EF38              mov.l   r3, r8
  FFF7040D  EF49              mov.l   r4, r9
  FFF7040F  39FA04            bsr.w   sub_FFF70909  ; XREF OUT: 0xFFF70909:sub_FFF70909
  FFF70412  8179              mov.b   r1, 5[r7]
  FFF70414  3C76FF            mov.b   #-1, 6[r7]
  FFF70417  FBA2AB2B0100      mov.l   #byte_12BAB, r10  ; XREF OUT: 0x00012BAB:byte_12BAB
  FFF7041D  71AB01            add     #1, r10, r11
  FFF70420  2E73              bra.b   loc_FFF70493  ; XREF OUT: 0xFFF70493:loc_FFF70493
loc_FFF70422:
  ; XREF IN: 0xFFF70497(Code_Near_Jump)
  FFF70422  6611              mov.l   #1, r1
  FFF70424  39AF00            bsr.w   sub_FFF704D3  ; XREF OUT: 0xFFF704D3:sub_FFF704D3
  FFF70427  6671              mov.l   #7, r1
  FFF70429  EF72              mov.l   r7, r2
  FFF7042B  395301            bsr.w   sub_FFF7057E  ; XREF OUT: 0xFFF7057E:sub_FFF7057E
  FFF7042E  6101              cmp     #0, r1
  FFF70430  2961              blt.b   loc_FFF70491  ; XREF OUT: 0xFFF70491:loc_FFF70491
  FFF70432  6631              mov.l   #3, r1
  FFF70434  053EFFFF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF70438  F8A4FF            mov.b   #-1, [r10]
  FFF7043B  6686              mov.l   #8, r6
loc_FFF7043D:
  ; XREF IN: 0xFFF7044D(Code_Near_Jump)
  FFF7043D  6611              mov.l   #1, r1
  FFF7043F  EFA2              mov.l   r10, r2
  FFF70441  39F501            bsr.w   sub_FFF70636  ; XREF OUT: 0xFFF70636:sub_FFF70636
  FFF70444  F4A7              btst    #7, [r10].b
  FFF70446  11                beq.s   loc_FFF7044F  ; XREF OUT: 0xFFF7044F:loc_FFF7044F
  FFF70447  6016              sub     #1, r6
  FFF70449  5B66              movu.b  r6, r6
  FFF7044B  6106              cmp     #0, r6
  FFF7044D  2AF0              bgt.b   loc_FFF7043D  ; XREF OUT: 0xFFF7043D:loc_FFF7043D
loc_FFF7044F:
  ; XREF IN: 0xFFF70446(Code_Near_Jump)
  FFF7044F  6106              cmp     #0, r6
  FFF70451  210F              bne.b   loc_FFF70460  ; XREF OUT: 0xFFF70460:loc_FFF70460
  FFF70453  6611              mov.l   #1, r1
  FFF70455  397E00            bsr.w   sub_FFF704D3  ; XREF OUT: 0xFFF704D3:sub_FFF704D3
  FFF70458  FB12006E61C0      mov.l   #-3F9E9200h, r1
  FFF7045E  2E57              bra.b   loc_FFF704B5  ; XREF OUT: 0xFFF704B5:loc_FFF704B5
loc_FFF70460:
  ; XREF IN: 0xFFF70451(Code_Near_Jump)
  FFF70460  5B88              movu.b  r8, r8
  FFF70462  6118              cmp     #1, r8
  FFF70464  2B12              ble.b   loc_FFF70476  ; XREF OUT: 0xFFF70476:loc_FFF70476
  FFF70466  6018              sub     #1, r8
  FFF70468  5B88              movu.b  r8, r8
  FFF7046A  EFB2              mov.l   r11, r2
  FFF7046C  EF81              mov.l   r8, r1
  FFF7046E  39C801            bsr.w   sub_FFF70636  ; XREF OUT: 0xFFF70636:sub_FFF70636
  FFF70471  711600            add     #0, r1, r6
  FFF70474  294B              blt.b   loc_FFF704BF  ; XREF OUT: 0xFFF704BF:loc_FFF704BF
loc_FFF70476:
  ; XREF IN: 0xFFF70464(Code_Near_Jump)
  FFF70476  5875              movu.b  [r7], r5
  FFF70478  58A4              movu.b  [r10], r4
  FFF7047A  75554C            cmp     #4Ch, r5 ; 'L'
  FFF7047D  19                bne.s   loc_FFF70486  ; XREF OUT: 0xFFF70486:loc_FFF70486
  FFF7047E  FD78C4BE00        tst     #0BEh, r4
  FFF70483  11                beq.s   loc_FFF7048C  ; XREF OUT: 0xFFF7048C:loc_FFF7048C
  FFF70484  2E0D              bra.b   loc_FFF70491  ; XREF OUT: 0xFFF70491:loc_FFF70491
loc_FFF70486:
  ; XREF IN: 0xFFF7047D(Code_Near_Jump)
  FFF70486  FD78C4FE00        tst     #0FEh, r4
  FFF7048B  1E                bne.s   loc_FFF70491  ; XREF OUT: 0xFFF70491:loc_FFF70491
loc_FFF7048C:
  ; XREF IN: 0xFFF70483(Code_Near_Jump)
  FFF7048C  6601              mov.l   #0, r1
  FFF7048E  3F6B07            rtsd    #1Ch, r6-r11
loc_FFF70491:
  ; XREF IN: 0xFFF70430(Code_Near_Jump), 0xFFF70484(Code_Near_Jump), 0xFFF7048B(Code_Near_Jump)
  FFF70491  6019              sub     #1, r9
loc_FFF70493:
  ; XREF IN: 0xFFF70420(Code_Near_Jump)
  FFF70493  5F99              movu.w  r9, r9
  FFF70495  6109              cmp     #0, r9
  FFF70497  218B              bne.b   loc_FFF70422  ; XREF OUT: 0xFFF70422:loc_FFF70422
  FFF70499  58A5              movu.b  [r10], r5
  FFF7049B  FB1200A261C0      mov.l   #-3F9E5E00h, r1
  FFF704A1  6415              and     #1, r5
  FFF704A3  2012              beq.b   loc_FFF704B5  ; XREF OUT: 0xFFF704B5:loc_FFF704B5
  FFF704A5  FB12009E61C0      mov.l   #-3F9E6200h, r1
  FFF704AB  059AFDFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF704AF  FB16FA            mov.l   #-6, r1
  FFF704B2  3F6B07            rtsd    #1Ch, r6-r11
loc_FFF704B5:
  ; XREF IN: 0xFFF7045E(Code_Near_Jump), 0xFFF704A3(Code_Near_Jump)
  FFF704B5  0590FDFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF704B9  FB16F9            mov.l   #-7, r1
  FFF704BC  3F6B07            rtsd    #1Ch, r6-r11
loc_FFF704BF:
  ; XREF IN: 0xFFF70474(Code_Near_Jump)
  FFF704BF  6611              mov.l   #1, r1
  FFF704C1  391200            bsr.w   sub_FFF704D3  ; XREF OUT: 0xFFF704D3:sub_FFF704D3
  FFF704C4  FB12007A61C0      mov.l   #-3F9E8600h, r1
  FFF704CA  057BFDFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF704CE  EF61              mov.l   r6, r1
  FFF704D0  3F6B07            rtsd    #1Ch, r6-r11
