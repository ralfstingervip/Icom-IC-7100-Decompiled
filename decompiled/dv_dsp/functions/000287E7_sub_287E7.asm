; ============================================================================
; Function: sub_287E7
; Address:  0x000287E7 - 0x00028A00 (size=537 bytes, chunks=1)
; Callers (1):
;   <- 0x00022D8E (sub_22BEB) [Code_Near_Call]
; Callees (4):
;   -> 0x0002B5E8 (sub_2B5E8) [Code_Near_Call]
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x00024538 (sub_24538) [Code_Near_Call]
;   -> 0x0002B593 (sub_2B593) [Code_Near_Call]
; ============================================================================

sub_287E7:
  ; XREF IN: 0x00022D8E(Code_Near_Call)
  000287E7  3876              psh     T3, T2
  000287E9  50D5              pshboth XAR5
  000287EB  50E5              pshboth XAR6
  000287ED  EC01DE            amar    *AR0, XAR5
  000287F0  51F5              || pshboth XAR7
  000287F2  4EFC              aadd    #-4, SP
  000287F4  EC41EE            amar    *AR2, XAR6
  000287F7  EB0095            mov     XAR1, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000287FA  ECC18E            amar    *AR6, XAR0
  000287FD  EC61FE            amar    *AR3, XAR7
  00028800  3D84              || mov #8, T0
  00028802  6C02B5E8          call    sub_2B5E8  ; XREF OUT: 0x0002B5E8:sub_2B5E8
  00028806  2246              mov     T0, T2
  00028808  ECC18E            amar    *AR6, XAR0
  0002880B  3D84              || mov #8, T0
  0002880D  6C02B5E8          call    sub_2B5E8  ; XREF OUT: 0x0002B5E8:sub_2B5E8
  00028811  2247              mov     T0, T3
  00028813  5270              mov     T3, hi(AC0)
  00028815  79787800          mpyk    #7878h, AC0
  00028819  100508            sfts    AC0, #8
  0002881C  4407              mov     hi(AC0), T3
  0002881E  04263A            bcc     loc_2885B, T2 < #0  ; XREF OUT: 0x0002885B:loc_2885B
  00028821  76001098          mov     #10h, AR1
  00028825  126490            cmp     T2 < AR1, TC1
  00028828  04642A            bcc     loc_28855, TC1  ; XREF OUT: 0x00028855:loc_28855
  0002882B  76001498          mov     #14h, AR1
  0002882F  126490            cmp     T2 < AR1, TC1
  00028832  04641A            bcc     loc_2884F, TC1  ; XREF OUT: 0x0002884F:loc_2884F
  00028835  76002598          mov     #25h, AR1
  00028839  126490            cmp     T2 < AR1, TC1
  0002883C  04641C            bcc     loc_2885B, TC1  ; XREF OUT: 0x0002885B:loc_2885B
  0002883F  76009A98          mov     #9Ah, AR1
  00028843  129460            cmp     AR1 < T2, TC1
  00028846  046412            bcc     loc_2885B, TC1  ; XREF OUT: 0x0002885B:loc_2885B
  00028849  7C002066          sub     #20h, T2
  0002884D  4A0E              b       loc_2885D  ; XREF OUT: 0x0002885D:loc_2885D
loc_2884F:
  ; XREF IN: 0x00028832(Code_Near_Jump)
  0002884F  7B009066          add     #90h, T2
  00028853  4A08              b       loc_2885D  ; XREF OUT: 0x0002885D:loc_2885D
loc_28855:
  ; XREF IN: 0x00028828(Code_Near_Jump)
  00028855  7B008066          add     #80h, T2
  00028859  4A02              b       loc_2885D  ; XREF OUT: 0x0002885D:loc_2885D
loc_2885B:
  ; XREF IN: 0x0002881E(Code_Near_Jump), 0x0002883C(Code_Near_Jump), 0x00028846(Code_Near_Jump)
  0002885B  3E16              mov     #-1, T2
loc_2885D:
  ; XREF IN: 0x0002884D(Code_Near_Jump), 0x00028853(Code_Near_Jump), 0x00028859(Code_Near_Jump)
  0002885D  ECA18E            amar    *AR5, XAR0
  00028860  76003858          mov     #38h, T1
  00028864  76B00048          mov     #-5000h, T0
  00028868  140884            aadd    #8, AR0
  0002886B  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  0002886F  76008098          mov     #80h, AR1
  00028873  126490            cmp     T2 < AR1, TC1
  00028876  E6A103            mov     #3, *AR5
  00028879  65E4              bcc     loc_28886, TC1  ; XREF OUT: 0x00028886:loc_28886
  0002887B  7600A498          mov     #0A4h, AR1
  0002887F  126490            cmp     T2 < AR1, TC1
  00028882  6D6400D9          bcc     loc_2895F, TC1  ; XREF OUT: 0x0002895F:loc_2895F
loc_28886:
  ; XREF IN: 0x00028879(Code_Near_Jump)
  00028886  3C59              mov     #5, AR1
  00028888  126490            cmp     T2 < AR1, TC1
  0002888B  6D6400C8          bcc     loc_28957, TC1  ; XREF OUT: 0x00028957:loc_28957
  0002888F  76007A98          mov     #7Ah, AR1
  00028893  129460            cmp     AR1 < T2, TC1
  00028896  6D6400BD          bcc     loc_28957, TC1  ; XREF OUT: 0x00028957:loc_28957
  0002889A  2260              mov     T2, AC0
  0002889C  A9F9              mov     *AR7(short(#4)), AR1
  0002889E  11053C            || sfts AC0, #-4
  000288A1  220E              mov     AC0, AR6
  000288A3  043942            bcc     loc_288E8, AR1 <= #0  ; XREF OUT: 0x000288E8:loc_288E8
  000288A6  3C2A              mov     #2, AR2
  000288A8  27E9              || sub AR6, AR1
  000288AA  3499              neg     AR1
  000288AC  9EA9              xccpart AR1 < #0
  000288AE  1298A0            cmp     AR1 >= AR2, TC1
  000288B1  046434            bcc     loc_288E8, TC1  ; XREF OUT: 0x000288E8:loc_288E8
  000288B4  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  000288BA  A9F9              mov     *AR7(short(#4)), AR1
  000288BC  90B0              mov     XAR3, AC0
  000288BE  5291              mov     AR1, hi(AC1)
  000288C0  2410              add     AC1, AC0
  000288C2  100508            sfts    AC0, #8
  000288C5  5260              mov     T2, hi(AC0)
  000288C7  4505              || mov hi(AC0), T1
  000288C9  104504            sfts    AC0, #4, AC1
  000288CC  7AFDB60A          mov     #-24Ah << #16, AC0
  000288D0  108700            sftl    AC0, #0, AC2
  000288D3  1A0001            or      #0, AC1, AC0
  000288D6  5626              mas     T1, AC2, AC0
  000288D8  6750              bcc     loc_288E8, AC0 >= #0  ; XREF OUT: 0x000288E8:loc_288E8
  000288DA  2250              mov     T1, AC0
  000288DC  10850C            sfts    AC0, #12, AC2
  000288DF  10830E            add     AC0 << #14, AC2
  000288E2  2621              sub     AC2, AC1
  000288E4  229E              mov     AR1, AR6
  000288E6  9EC1              xccpart AC1 > #0
loc_288E8:
  ; XREF IN: 0x000288A3(Code_Near_Jump), 0x000288B1(Code_Near_Jump), 0x000288D8(Code_Near_Jump)
  000288E8  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  000288EE  52E2              mov     AR6, hi(AC2)
  000288F0  22E0              mov     AR6, AC0
  000288F2  90B1              mov     XAR3, AC1
  000288F4  2421              add     AC2, AC1
  000288F6  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  000288F9  5360              || mov T2, hi(AC0)
  000288FB  105508            sfts    AC1, #8
  000288FE  4414              mov     hi(AC1), T0
  00028900  110504            || sfts AC0, #4
  00028903  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  00028907  76003898          mov     #38h, AR1
  0002890B  7B0001AE          add     #1, AR6, AR2
  0002890F  C0BD              mov     AC0, *AR5(short(#6))
  00028911  13E890            || cmp AR6 >= AR1, TC1
  00028914  CAB5              mov     AR2, *AR5(short(#2))
  00028916  64E4              bcc     loc_28921, TC1  ; XREF OUT: 0x00028921:loc_28921
  00028918  3C99              mov     #9, AR1
  0002891A  A02498            mov     mmap(@AR2), AC0  ; XREF OUT: 0x00000024:MMR_AR2
  0002891D  4A04              b       loc_28925  ; XREF OUT: 0x00028925:loc_28925
  0002891F  2F90              || max AR1, AC0
loc_28921:
  ; XREF IN: 0x00028916(Code_Near_Jump)
  00028921  76003808          mov     #38h, AC0
loc_28925:
  ; XREF IN: 0x0002891D(Code_Near_Jump)
  00028925  76780098          mov     #7800h, AR1
  00028929  127890            cmp     T3 >= AR1, TC1
  0002892C  C0B5              mov     AC0, *AR5(short(#2))
  0002892E  6664              bcc     loc_2893C, TC1  ; XREF OUT: 0x0002893C:loc_2893C
  00028930  76B00098          mov     #-5000h, AR1
  00028934  2270              mov     T3, AC0
  00028936  2E90              max     AR1, AC0
  00028938  4A04              b       loc_28940  ; XREF OUT: 0x00028940:loc_28940
  0002893A  2307              || mov AC0, T3
loc_2893C:
  ; XREF IN: 0x0002892E(Code_Near_Jump)
  0002893C  7677FF78          mov     #77FFh, T3
loc_28940:
  ; XREF IN: 0x00028938(Code_Near_Jump)
  00028940  ECA1BE            amar    *AR5, XAR3
  00028943  8E04BD1808E0      mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00028949  C76D0008          mov     T3, *AR3(#8)
  0002894D  C6B3              mov     T2, *AR5(short(#1))
  0002894F  EBB908            mov     AC0, dbl(*AR5(short(#4)))
  00028952  CEF9              mov     AR6, *AR7(short(#4))
  00028954  06008F            b       loc_289E6  ; XREF OUT: 0x000289E6:loc_289E6
loc_28957:
  ; XREF IN: 0x0002888B(Code_Near_Jump), 0x00028896(Code_Near_Jump)
  00028957  E6F9FF            mov     #-1, *AR7(short(#4))
  0002895A  060089            b       loc_289E8  ; XREF OUT: 0x000289E8:loc_289E8
  0002895D  3D16              || mov #1, T2
loc_2895F:
  ; XREF IN: 0x00028882(Code_Near_Jump)
  0002895F  7C008066          sub     #80h, T2
  00028963  2264              mov     T2, T0
  00028965  EC31BE00C943      amar    *(#word_19286), XAR3  ; XREF OUT: 0x00019286:word_19286
  0002896B  7A00000A          mov     #0 << #16, AC0
  0002896F  2361              || mov T2, AC1
  00028971  7EC96700          or      #0C967h, AC0, AC0
  00028975  5010              sftl    AC1, #1
  00028977  A96B              mov     *AR3(T0), AR1
  00028979  2510              || add AC1, AC0
  0002897B  900B              mov     AC0, XAR3
  0002897D  C9BD              mov     AR1, *AR5(short(#6))
  0002897F  A961              mov     *AR3, AR1
  00028981  B463              amar    *AR3+
  00028983  AA61              mov     *AR3, AR2
  00028985  7B0001CA          add     #1, AR2, AR4
  00028989  CCB5              mov     AR4, *AR5(short(#2))
  0002898B  AB61              mov     *AR3, AR3
  0002898D  760038C8          mov     #38h, AR4
  00028991  401B              add     #1, AR3
  00028993  12C4B0            cmp     AR4 < AR3, TC1
  00028996  64E4              bcc     loc_289A1, TC1  ; XREF OUT: 0x000289A1:loc_289A1
  00028998  A02698            mov     mmap(@AR3), AC0  ; XREF OUT: 0x00000026:MMR_AR3
  0002899B  3C9B              mov     #9, AR3
  0002899D  4A04              b       loc_289A5  ; XREF OUT: 0x000289A5:loc_289A5
  0002899F  2FB0              || max AR3, AC0
loc_289A1:
  ; XREF IN: 0x00028996(Code_Near_Jump)
  000289A1  76003808          mov     #38h, AC0
loc_289A5:
  ; XREF IN: 0x0002899D(Code_Near_Jump)
  000289A5  767000B8          mov     #7000h, AR3
  000289A9  1278B0            cmp     T3 >= AR3, TC1
  000289AC  C0B5              mov     AC0, *AR5(short(#2))
  000289AE  6664              bcc     loc_289BC, TC1  ; XREF OUT: 0x000289BC:loc_289BC
  000289B0  76B000B8          mov     #-5000h, AR3
  000289B4  2270              mov     T3, AC0
  000289B6  2EB0              max     AR3, AC0
  000289B8  4A04              b       loc_289C0  ; XREF OUT: 0x000289C0:loc_289C0
  000289BA  2307              || mov AC0, T3
loc_289BC:
  ; XREF IN: 0x000289AE(Code_Near_Jump)
  000289BC  766FFF78          mov     #6FFFh, T3
loc_289C0:
  ; XREF IN: 0x000289B8(Code_Near_Jump)
  000289C0  ECA1BE            amar    *AR5, XAR3
  000289C3  1490B0            aadd    AR1, AR3
  000289C6  C77F              mov     T3, *AR3(short(#7))
  000289C8  2391              || mov AR1, AC1
  000289CA  ECA1BE            amar    *AR5, XAR3
  000289CD  23A0              || mov AR2, AC0
  000289CF  14A0B0            aadd    AR2, AR3
  000289D2  111308            || add AC1 << #8, AC0
  000289D5  7B008096          add     #80h, T2, AR1
  000289D9  C77F              mov     T3, *AR3(short(#7))
  000289DB  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  000289DE  C9B3              mov     AR1, *AR5(short(#1))
  000289E0  EBB908            mov     AC0, dbl(*AR5(short(#4)))
  000289E3  E6F9FF            mov     #-1, *AR7(short(#4))
loc_289E6:
  ; XREF IN: 0x00028954(Code_Near_Jump)
  000289E6  3C06              mov     #0, T2
loc_289E8:
  ; XREF IN: 0x0002895A(Code_Near_Jump)
  000289E8  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  000289EB  ECA19E            amar    *AR5, XAR1
  000289EE  6C02B593          call    sub_2B593  ; XREF OUT: 0x0002B593:sub_2B593
  000289F2  4E04              aadd    #4, SP
  000289F4  50F4              popboth XAR7
  000289F6  50E4              popboth XAR6
  000289F8  2264              mov     T2, T0
  000289FA  50D4              popboth XAR5
  000289FC  3A76              pop     T3, T2
  000289FE  4804              ret
