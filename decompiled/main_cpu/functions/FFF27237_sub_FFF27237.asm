; ============================================================================
; Function: sub_FFF27237
; Address:  0xFFF27237 - 0xFFF2739A (size=355 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2EF18 (sub_FFF2E6C3) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF2B0F0 (sub_FFF2B0F0) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF2AF85 (sub_FFF2AF85) [Code_Near_Call]
;   -> 0xFFF2AF36 (sub_FFF2AF36) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; Strings referenced (8):
;   0xFFF9B69D: '1A1B2A2B3A3BC1C2C1C2CALL1CALL2CALL1CALL2'
;   0xFFF9B9F3: 'LSB   LSB-D USB   USB-D CW    CW    CW-R  CW-R  RTTY  RTTY  RTTY-RRTTY-RAM    AM-D  FM    FM-D  DV    DV    WFM   WFM   '
;   0xFFF9E884: 'SPLIT'
;   0xFFF9E88A: 'DUP- '
;   0xFFF9E890: 'DUP+ '
;   0xFFF9E896: '     '
;   0xFFF9E879: '---.---.--'
;   0xFFF9E872: '------'
; ============================================================================

sub_FFF27237:
  ; XREF IN: 0xFFF2EF18(Code_Near_Call)
  FFF27237  6E6C              pushm   r6-r12
  FFF27239  6040              sub     #4, sp
  FFF2723B  5B24              movu.b  r2, r4
  FFF2723D  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF27243  75144E            mul     #4Eh, r4 ; 'N'
  FFF27246  5B16              movu.b  r1, r6
  FFF27248  4B45              add     r4, r5
  FFF2724A  72571201          add     #112h, r5, r7
  FFF2724E  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF27254  EF61              mov.l   r6, r1
  FFF27256  59584C            movu.b  4Ch[r5], r8
  FFF27259  05973E00          bsr.a   sub_FFF2B0F0  ; XREF OUT: 0xFFF2B0F0:sub_FFF2B0F0
  FFF2725D  FBF24ED50000      mov.l   #byte_D54E, r15  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF27263  59FB04            movu.b  4[r15], r11
  FFF27266  F5F705            btst    #7, 5[r15].b
  FFF27269  FCDB52            scgeu.l r5
  FFF2726C  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF27272  754314            mov.l   #14h, r3
  FFF27275  754220            mov.l   #20h, r2 ; ' '
  FFF27278  ECFA              mov.l   [r15], r10
  FFF2727A  64FB              and     #0Fh, r11
  FFF2727C  EF59              mov.l   r5, r9
  FFF2727E  FBC296D50000      mov.l   #byte_D596, r12  ; XREF OUT: 0x0000D596:byte_D596
  FFF27284  7F88              sstr.b
  FFF27286  FB42FBB10000      mov.l   #byte_B1FB, r4  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF2728C  718541            add     #41h, r8, r5 ; 'A'
  FFF2728F  3C4142            mov.b   #42h, 1[r4] ; 'B'
  FFF27292  F949014E41        mov.w   #414Eh, 2[r4]
  FFF27297  F949022D4B        mov.w   #4B2Dh, 4[r4]
  FFF2729C  81C5              mov.b   r5, 6[r4]
  FFF2729E  3C7200            mov.b   #0, 2[r7]
  FFF272A1  755664            cmp     #64h, r6 ; 'd'
  FFF272A4  281F              bge.b   loc_FFF272C3  ; XREF OUT: 0xFFF272C3:loc_FFF272C3
  FFF272A6  EF61              mov.l   r6, r1
  FFF272A8  052137FF          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF272AC  C301              mov.b   r1, 4+var_4[sp]
  FFF272AE  6040              sub     #4, sp
  FFF272B0  F80506            mov.w   #6, 8+var_8[sp]
  FFF272B3  EF72              mov.l   r7, r2
  FFF272B5  710104            add     #8+var_4, sp, r1
  FFF272B8  6624              mov.l   #2, r4
  FFF272BA  6613              mov.l   #1, r3
  FFF272BC  39C2DD            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF272BF  6240              add     #4, sp
  FFF272C1  2E22              bra.b   loc_FFF272E3  ; XREF OUT: 0xFFF272E3:loc_FFF272E3
loc_FFF272C3:
  ; XREF IN: 0xFFF272A4(Code_Near_Jump)
  FFF272C3  75566C            cmp     #6Ch, r6 ; 'l'
  FFF272C6  2906              blt.b   loc_FFF272CC  ; XREF OUT: 0xFFF272CC:loc_FFF272CC
  FFF272C8  3C7202            mov.b   #2, 2[r7]
  FFF272CB  09                bra.s   loc_FFF272D4  ; XREF OUT: 0xFFF272D4:loc_FFF272D4
loc_FFF272CC:
  ; XREF IN: 0xFFF272C6(Code_Near_Jump)
  FFF272CC  75566A            cmp     #6Ah, r6 ; 'j'
  FFF272CF  2905              blt.b   loc_FFF272D4  ; XREF OUT: 0xFFF272D4:loc_FFF272D4
  FFF272D1  3C7201            mov.b   #1, 2[r7]
loc_FFF272D4:
  ; XREF IN: 0xFFF272CB(Code_Near_Jump), 0xFFF272CF(Code_Near_Jump)
  FFF272D4  71659C            add     #-64h, r6, r5
  FFF272D7  FB429DB6F9FF      mov.l   #unk_FFF9B69D, r4  ; XREF OUT: 0xFFF9B69D:unk_FFF9B69D
  FFF272DD  6C15              shll    #1, r5
  FFF272DF  4B54              add     r5, r4
  FFF272E1  D047              mov.w   [r4], [r7]
loc_FFF272E3:
  ; XREF IN: 0xFFF272C1(Code_Near_Jump)
  FFF272E3  EF61              mov.l   r6, r1
  FFF272E5  05A03C00          bsr.a   sub_FFF2AF85  ; XREF OUT: 0xFFF2AF85:sub_FFF2AF85
  FFF272E9  6605              mov.l   #0, r5
  FFF272EB  6101              cmp     #0, r1
  FFF272ED  13                beq.s   loc_FFF272F0  ; XREF OUT: 0xFFF272F0:loc_FFF272F0
  FFF272EE  6615              mov.l   #1, r5
loc_FFF272F0:
  ; XREF IN: 0xFFF272ED(Code_Near_Jump)
  FFF272F0  80FD              mov.b   r5, 3[r7]
  FFF272F2  EF62              mov.l   r6, r2
  FFF272F4  EF81              mov.l   r8, r1
  FFF272F6  05403C00          bsr.a   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF272FA  6101              cmp     #0, r1
  FFF272FC  3B8100            bne.w   loc_FFF2737D  ; XREF OUT: 0xFFF2737D:loc_FFF2737D
  FFF272FF  6040              sub     #4, sp
  FFF27301  F80401            mov.b   #1, 8+var_8[sp]
  FFF27304  717104            add     #4, r7, r1
  FFF27307  6614              mov.l   #1, r4
  FFF27309  6603              mov.l   #0, r3
  FFF2730B  EFA2              mov.l   r10, r2
  FFF2730D  3991DD            bsr.w   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF27310  6240              add     #4, sp
  FFF27312  EF95              mov.l   r9, r5
  FFF27314  EFB4              mov.l   r11, r4
  FFF27316  6365              mul     #6, r5
  FFF27318  63C4              mul     #0Ch, r4
  FFF2731A  FB22F3B9F9FF      mov.l   #aLsbLsbDUsbUsbD, r2; "LSB   LSB-D USB   USB-D CW    CW    CW-"...  ; XREF OUT: 0xFFF9B9F3:aLsbLsbDUsbUsbD
  FFF27320  4B45              add     r4, r5
  FFF27322  71710E            add     #0Eh, r7, r1
  FFF27325  4B52              add     r5, r2
  FFF27327  6663              mov.l   #6, r3
  FFF27329  7F8F              smovf
  FFF2732B  FB524DD50000      mov.l   #byte_D54D, r5  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF27331  F456              btst    #6, [r5].b
  FFF27333  11                beq.s   loc_FFF2733C  ; XREF OUT: 0xFFF2733C:loc_FFF2733C
  FFF27334  FB2284E8F9FF      mov.l   #aSplit, r2; "SPLIT"  ; XREF OUT: 0xFFF9E884:aSplit
  FFF2733A  2E2F              bra.b   loc_FFF27369  ; XREF OUT: 0xFFF27369:loc_FFF27369
loc_FFF2733C:
  ; XREF IN: 0xFFF27333(Code_Near_Jump)
  FFF2733C  FBF24ED50000      mov.l   #byte_D54E, r15  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF27342  59F405            movu.b  5[r15], r4
  FFF27345  6DD4              shll    #1Dh, r4
  FFF27347  69E4              shlr    #1Eh, r4
  FFF27349  5B45              movu.b  r4, r5
  FFF2734B  6115              cmp     #1, r5
  FFF2734D  17                beq.s   loc_FFF27354  ; XREF OUT: 0xFFF27354:loc_FFF27354
  FFF2734E  6125              cmp     #2, r5
  FFF27350  200C              beq.b   loc_FFF2735C  ; XREF OUT: 0xFFF2735C:loc_FFF2735C
  FFF27352  2E11              bra.b   loc_FFF27363  ; XREF OUT: 0xFFF27363:loc_FFF27363
loc_FFF27354:
  ; XREF IN: 0xFFF2734D(Code_Near_Jump)
  FFF27354  FB228AE8F9FF      mov.l   #aDup_1, r2; "DUP- "  ; XREF OUT: 0xFFF9E88A:aDup_1
  FFF2735A  2E0F              bra.b   loc_FFF27369  ; XREF OUT: 0xFFF27369:loc_FFF27369
loc_FFF2735C:
  ; XREF IN: 0xFFF27350(Code_Near_Jump)
  FFF2735C  FB2290E8F9FF      mov.l   #aDup_2, r2; "DUP+ "  ; XREF OUT: 0xFFF9E890:aDup_2
  FFF27362  0F                bra.s   loc_FFF27369  ; XREF OUT: 0xFFF27369:loc_FFF27369
loc_FFF27363:
  ; XREF IN: 0xFFF27352(Code_Near_Jump)
  FFF27363  FB2296E8F9FF      mov.l   #asc_FFF9E896, r2; "     "  ; XREF OUT: 0xFFF9E896:asc_FFF9E896
loc_FFF27369:
  ; XREF IN: 0xFFF2733A(Code_Near_Jump), 0xFFF2735A(Code_Near_Jump), 0xFFF27362(Code_Near_Jump)
  FFF27369  717114            add     #14h, r7, r1
  FFF2736C  059B37FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF27370  717119            add     #19h, r7, r1
  FFF27373  754310            mov.l   #10h, r3
  FFF27376  EFC2              mov.l   r12, r2
  FFF27378  7F8F              smovf
  FFF2737A  3F6C08            rtsd    #20h, r6-r12 ; ' '
loc_FFF2737D:
  ; XREF IN: 0xFFF272FC(Code_Near_Jump)
  FFF2737D  FB2279E8F9FF      mov.l   #asc_FFF9E879, r2; "---.---.--"  ; XREF OUT: 0xFFF9E879:asc_FFF9E879
  FFF27383  717104            add     #4, r7, r1
  FFF27386  058137FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF2738A  FB2272E8F9FF      mov.l   #asc_FFF9E872, r2; "------"  ; XREF OUT: 0xFFF9E872:asc_FFF9E872
  FFF27390  71710E            add     #0Eh, r7, r1
  FFF27393  057437FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF27397  3F6C08            rtsd    #20h, r6-r12
