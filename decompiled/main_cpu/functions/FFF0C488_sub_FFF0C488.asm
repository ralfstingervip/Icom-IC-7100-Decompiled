; ============================================================================
; Function: sub_FFF0C488
; Address:  0xFFF0C488 - 0xFFF0C626 (size=414 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D830 (sub_FFF0D815) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF0CA3F (sub_FFF0CA3F) [Code_Near_Call]
; ============================================================================

sub_FFF0C488:
  ; XREF IN: 0xFFF0D830(Code_Near_Call)
  FFF0C488  6E6B              pushm   r6-r11
  FFF0C48A  7100B8            add     #-48h, sp, sp
  FFF0C48D  FB72FC030000      mov.l   #byte_3FC, r7  ; XREF OUT: 0x000003FC:byte_3FC
  FFF0C493  EC74              mov.l   [r7], r4
  FFF0C495  6606              mov.l   #0, r6
  FFF0C497  EF45              mov.l   r4, r5
  FFF0C499  EF69              mov.l   r6, r9
  FFF0C49B  6415              and     #1, r5
  FFF0C49D  1B                bne.s   loc_FFF0C4A0  ; XREF OUT: 0xFFF0C4A0:loc_FFF0C4A0
  FFF0C49E  6616              mov.l   #1, r6
loc_FFF0C4A0:
  ; XREF IN: 0xFFF0C49D(Code_Near_Jump)
  FFF0C4A0  7143FB            add     #-5, r4, r3
  FFF0C4A3  FB22D08A0000      mov.l   #byte_8AD0, r2  ; XREF OUT: 0x00008AD0:byte_8AD0
  FFF0C4A9  EF01              mov.l   sp, r1
  FFF0C4AB  050FEA00          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF0C4AF  6101              cmp     #0, r1
  FFF0C4B1  13                beq.s   loc_FFF0C4B4  ; XREF OUT: 0xFFF0C4B4:loc_FFF0C4B4
  FFF0C4B2  6616              mov.l   #1, r6
loc_FFF0C4B4:
  ; XREF IN: 0xFFF0C4B1(Code_Near_Jump)
  FFF0C4B4  B103              movu.b  48h+var_44[sp], r3
  FFF0C4B6  EF3F              mov.l   r3, r15
  FFF0C4B8  755320            cmp     #20h, r3 ; ' '
  FFF0C4BB  2504              bleu.b  loc_FFF0C4BF  ; XREF OUT: 0xFFF0C4BF:loc_FFF0C4BF
  FFF0C4BD  6616              mov.l   #1, r6
loc_FFF0C4BF:
  ; XREF IN: 0xFFF0C4BB(Code_Near_Jump)
  FFF0C4BF  EC74              mov.l   [r7], r4
  FFF0C4C1  6054              sub     #5, r4
  FFF0C4C3  6814              shlr    #1, r4
  FFF0C4C5  6054              sub     #5, r4
  FFF0C4C7  5F45              movu.w  r4, r5
  FFF0C4C9  EF5B              mov.l   r5, r11
  FFF0C4CB  4735              cmp     r3, r5
  FFF0C4CD  13                beq.s   loc_FFF0C4D0  ; XREF OUT: 0xFFF0C4D0:loc_FFF0C4D0
  FFF0C4CE  6616              mov.l   #1, r6
loc_FFF0C4D0:
  ; XREF IN: 0xFFF0C4CD(Code_Near_Jump)
  FFF0C4D0  5802              movu.b  48h+var_48[sp], r2
  FFF0C4D2  B00C              movu.b  48h+var_47[sp], r4
  FFF0C4D4  6D82              shll    #18h, r2
  FFF0C4D6  6D04              shll    #10h, r4
  FFF0C4D8  FF2724            add     r2, r4, r7
  FFF0C4DB  B084              movu.b  48h+var_46[sp], r4
  FFF0C4DD  660A              mov.l   #0, r10
  FFF0C4DF  6C84              shll    #8, r4
  FFF0C4E1  4B47              add     r4, r7
  FFF0C4E3  490703            add     48h+var_45[sp], r7
  FFF0C4E6  FF04AA            sub     r10, r10, r4
  FFF0C4E9  4774              cmp     r7, r4
  FFF0C4EB  2505              bleu.b  loc_FFF0C4F0  ; XREF OUT: 0xFFF0C4F0:loc_FFF0C4F0
  FFF0C4ED  382E01            bra.w   loc_FFF0C61B  ; XREF OUT: 0xFFF0C61B:loc_FFF0C61B
loc_FFF0C4F0:
  ; XREF IN: 0xFFF0C4EB(Code_Near_Jump)
  FFF0C4F0  6604              mov.l   #0, r4
  FFF0C4F2  734420DF01        add     #1DF20h, r4, r4
  FFF0C4F7  FF2237            add     r3, r7, r2
  FFF0C4FA  43A4              sub     r10, r4
  FFF0C4FC  6012              sub     #1, r2
  FFF0C4FE  71431F            add     #1Fh, r4, r3
  FFF0C501  4732              cmp     r3, r2
  FFF0C503  2505              bleu.b  loc_FFF0C508  ; XREF OUT: 0xFFF0C508:loc_FFF0C508
  FFF0C505  381601            bra.w   loc_FFF0C61B  ; XREF OUT: 0xFFF0C61B:loc_FFF0C61B
loc_FFF0C508:
  ; XREF IN: 0xFFF0C503(Code_Near_Jump)
  FFF0C508  6116              cmp     #1, r6
  FFF0C50A  3A1101            beq.w   loc_FFF0C61B  ; XREF OUT: 0xFFF0C61B:loc_FFF0C61B
  FFF0C50D  FB22C08A0000      mov.l   #byte_8AC0, r2  ; XREF OUT: 0x00008AC0:byte_8AC0
  FFF0C513  5823              movu.b  [r2], r3
  FFF0C515  FB42E8DDF7FF      mov.l   #byte_FFF7DDE8, r4; BE32 data -> 0xFFF7DD98  ; XREF OUT: 0xFFF7DDE8:byte_FFF7DDE8
  FFF0C51B  FE6341            mov.l   [r3, r4], r1
  FFF0C51E  FF2275            add     r7, r5, r2
  FFF0C521  6012              sub     #1, r2
loc_FFF0C523:
  ; XREF IN: 0xFFF0C618(Code_Near_Jump)
  FFF0C523  5B99              movu.b  r9, r9
  FFF0C525  FDC393            shll    #3, r9, r3
  FFF0C528  4B13              add     r1, r3
  FFF0C52A  EC36              mov.l   [r3], r6
  FFF0C52C  ED3801            mov.l   4[r3], r8
  FFF0C52F  7506FF            cmp     #-1, r6
  FFF0C532  3AF100            beq.w   loc_FFF0C623  ; XREF OUT: 0xFFF0C623:loc_FFF0C623
  FFF0C535  4767              cmp     r6, r7
  FFF0C537  2313              bltu.b  loc_FFF0C54A  ; XREF OUT: 0xFFF0C54A:loc_FFF0C54A
  FFF0C539  4787              cmp     r8, r7
  FFF0C53B  240F              bgtu.b  loc_FFF0C54A  ; XREF OUT: 0xFFF0C54A:loc_FFF0C54A
  FFF0C53D  4762              cmp     r6, r2
  FFF0C53F  230B              bltu.b  loc_FFF0C54A  ; XREF OUT: 0xFFF0C54A:loc_FFF0C54A
  FFF0C541  4782              cmp     r8, r2
  FFF0C543  2407              bgtu.b  loc_FFF0C54A  ; XREF OUT: 0xFFF0C54A:loc_FFF0C54A
  FFF0C545  710905            add     #48h+var_43, sp, r9
  FFF0C548  2E4A              bra.b   loc_FFF0C592  ; XREF OUT: 0xFFF0C592:loc_FFF0C592
loc_FFF0C54A:
  ; XREF IN: 0xFFF0C537(Code_Near_Jump), 0xFFF0C53B(Code_Near_Jump), 0xFFF0C53F(Code_Near_Jump), 0xFFF0C543(Code_Near_Jump)
  FFF0C54A  4776              cmp     r7, r6
  FFF0C54C  2306              bltu.b  loc_FFF0C552  ; XREF OUT: 0xFFF0C552:loc_FFF0C552
  FFF0C54E  4726              cmp     r2, r6
  FFF0C550  2510              bleu.b  loc_FFF0C560  ; XREF OUT: 0xFFF0C560:loc_FFF0C560
loc_FFF0C552:
  ; XREF IN: 0xFFF0C54C(Code_Near_Jump)
  FFF0C552  4778              cmp     r7, r8
  FFF0C554  2205              bgeu.b  loc_FFF0C559  ; XREF OUT: 0xFFF0C559:loc_FFF0C559
  FFF0C556  38C000            bra.w   loc_FFF0C616  ; XREF OUT: 0xFFF0C616:loc_FFF0C616
loc_FFF0C559:
  ; XREF IN: 0xFFF0C554(Code_Near_Jump)
  FFF0C559  4728              cmp     r2, r8
  FFF0C55B  2505              bleu.b  loc_FFF0C560  ; XREF OUT: 0xFFF0C560:loc_FFF0C560
  FFF0C55D  38B900            bra.w   loc_FFF0C616  ; XREF OUT: 0xFFF0C616:loc_FFF0C616
loc_FFF0C560:
  ; XREF IN: 0xFFF0C550(Code_Near_Jump), 0xFFF0C55B(Code_Near_Jump)
  FFF0C560  EF53              mov.l   r5, r3
  FFF0C562  710228            add     #48h+var_20, sp, r2
  FFF0C565  EF71              mov.l   r7, r1
  FFF0C567  710905            add     #48h+var_43, sp, r9
  FFF0C56A  0544B000          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0C56E  EF93              mov.l   r9, r3
  FFF0C570  6602              mov.l   #0, r2
  FFF0C572  EF75              mov.l   r7, r5
  FFF0C574  710428            add     #48h+var_20, sp, r4
  FFF0C577  2E14              bra.b   loc_FFF0C58B  ; XREF OUT: 0xFFF0C58B:loc_FFF0C58B
loc_FFF0C579:
  ; XREF IN: 0xFFF0C58D(Code_Near_Jump)
  FFF0C579  4765              cmp     r6, r5
  FFF0C57B  2306              bltu.b  loc_FFF0C581  ; XREF OUT: 0xFFF0C581:loc_FFF0C581
  FFF0C57D  4785              cmp     r8, r5
  FFF0C57F  2504              bleu.b  loc_FFF0C583  ; XREF OUT: 0xFFF0C583:loc_FFF0C583
loc_FFF0C581:
  ; XREF IN: 0xFFF0C57B(Code_Near_Jump)
  FFF0C581  C043              mov.b   [r4], [r3]
loc_FFF0C583:
  ; XREF IN: 0xFFF0C57F(Code_Near_Jump)
  FFF0C583  6212              add     #1, r2
  FFF0C585  6215              add     #1, r5
  FFF0C587  6214              add     #1, r4
  FFF0C589  6213              add     #1, r3
loc_FFF0C58B:
  ; XREF IN: 0xFFF0C577(Code_Near_Jump)
  FFF0C58B  47B2              cmp     r11, r2
  FFF0C58D  29EC              blt.b   loc_FFF0C579  ; XREF OUT: 0xFFF0C579:loc_FFF0C579
  FFF0C58F  590F04            movu.b  48h+var_44[sp], r15
loc_FFF0C592:
  ; XREF IN: 0xFFF0C548(Code_Near_Jump)
  FFF0C592  6604              mov.l   #0, r4
  FFF0C594  734580DE01        add     #1DE80h, r4, r5
  FFF0C599  FB6274030000      mov.l   #byte_374, r6  ; XREF OUT: 0x00000374:byte_374
  FFF0C59F  43A5              sub     r10, r5
  FFF0C5A1  A0E7              mov.l   r7, 8[r6]
  FFF0C5A3  4757              cmp     r5, r7
  FFF0C5A5  220A              bgeu.b  loc_FFF0C5AF  ; XREF OUT: 0xFFF0C5AF:loc_FFF0C5AF
  FFF0C5A7  EF92              mov.l   r9, r2
  FFF0C5A9  EFF3              mov.l   r15, r3
  FFF0C5AB  EF71              mov.l   r7, r1
  FFF0C5AD  2E50              bra.b   loc_FFF0C5FD  ; XREF OUT: 0xFFF0C5FD:loc_FFF0C5FD
loc_FFF0C5AF:
  ; XREF IN: 0xFFF0C5A5(Code_Near_Jump)
  FFF0C5AF  6605              mov.l   #0, r5
  FFF0C5B1  735520DF01        add     #1DF20h, r5, r5
  FFF0C5B6  43A5              sub     r10, r5
  FFF0C5B8  4757              cmp     r5, r7
  FFF0C5BA  2320              bltu.b  loc_FFF0C5DA  ; XREF OUT: 0xFFF0C5DA:loc_FFF0C5DA
  FFF0C5BC  734520DF01        add     #1DF20h, r4, r5
  FFF0C5C1  43A5              sub     r10, r5
  FFF0C5C3  715410            add     #10h, r5, r4
  FFF0C5C6  6605              mov.l   #0, r5
  FFF0C5C8  735190E301        add     #1E390h, r5, r1
  FFF0C5CD  4747              cmp     r4, r7
  FFF0C5CF  2207              bgeu.b  loc_FFF0C5D6  ; XREF OUT: 0xFFF0C5D6:loc_FFF0C5D6
  FFF0C5D1  735180E301        add     #1E380h, r5, r1
loc_FFF0C5D6:
  ; XREF IN: 0xFFF0C5CF(Code_Near_Jump)
  FFF0C5D6  43A1              sub     r10, r1
  FFF0C5D8  2E21              bra.b   loc_FFF0C5F9  ; XREF OUT: 0xFFF0C5F9:loc_FFF0C5F9
loc_FFF0C5DA:
  ; XREF IN: 0xFFF0C5BA(Code_Near_Jump)
  FFF0C5DA  FB52FFA80000      mov.l   #byte_A8FF, r5  ; XREF OUT: 0x0000A8FF:byte_A8FF
  FFF0C5E0  FB3E80DE01        mov.l   #byte_1DE80, r3  ; XREF OUT: 0x0001DE80:byte_1DE80
  FFF0C5E5  5855              movu.b  [r5], r5
  FFF0C5E7  4B34              add     r3, r4
  FFF0C5E9  7615A000          mul     #0A0h, r5
  FFF0C5ED  FF21A3            add     r10, r3, r1
  FFF0C5F0  43A4              sub     r10, r4
  FFF0C5F2  4B51              add     r5, r1
  FFF0C5F4  FF0447            sub     r4, r7, r4
  FFF0C5F7  4B41              add     r4, r1
loc_FFF0C5F9:
  ; XREF IN: 0xFFF0C5D8(Code_Near_Jump)
  FFF0C5F9  EF92              mov.l   r9, r2
  FFF0C5FB  EFF3              mov.l   r15, r3
loc_FFF0C5FD:
  ; XREF IN: 0xFFF0C5AD(Code_Near_Jump)
  FFF0C5FD  0550AF00          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF0C601  B365              movu.b  0Ch[r6], r5
  FFF0C603  FB42302C0000      mov.l   #byte_2C30, r4  ; XREF OUT: 0x00002C30:byte_2C30
  FFF0C609  6215              add     #1, r5
  FFF0C60B  8365              mov.b   r5, 0Ch[r6]
  FFF0C60D  5C45              movu.w  [r4], r5
  FFF0C60F  6215              add     #1, r5
  FFF0C611  D345              mov.w   r5, [r4]
  FFF0C613  3F6B18            rtsd    #60h, r6-r11 ; '`'
loc_FFF0C616:
  ; XREF IN: 0xFFF0C556(Code_Near_Jump), 0xFFF0C55D(Code_Near_Jump)
  FFF0C616  6219              add     #1, r9
  FFF0C618  380BFF            bra.w   loc_FFF0C523  ; XREF OUT: 0xFFF0C523:loc_FFF0C523
loc_FFF0C61B:
  ; XREF IN: 0xFFF0C4ED(Code_Near_Jump), 0xFFF0C505(Code_Near_Jump), 0xFFF0C50A(Code_Near_Jump)
  FFF0C61B  6601              mov.l   #0, r1
  FFF0C61D  392204            bsr.w   sub_FFF0CA3F  ; XREF OUT: 0xFFF0CA3F:sub_FFF0CA3F
  FFF0C620  3F6B18            rtsd    #60h, r6-r11 ; '`'
loc_FFF0C623:
  ; XREF IN: 0xFFF0C532(Code_Near_Jump)
  FFF0C623  3F6B18            rtsd    #60h, r6-r11
