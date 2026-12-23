; ============================================================================
; Function: sub_FFF39314
; Address:  0xFFF39314 - 0xFFF3942F (size=283 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF28CC7 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28ED0 (sub_FFF28ED0) [Code_Near_Call]
; Callees (13):
;   -> 0xFFF39293 (sub_FFF39293) [Code_Near_Call]
;   -> 0xFFF02C47 (sub_FFF02C47) [Code_Near_Call]
;   -> 0xFFF02EA8 (sub_FFF02EA8) [Code_Near_Call]
;   -> 0xFFF02CF0 (sub_FFF02CF0) [Code_Near_Call]
;   -> 0xFFF02FF7 (sub_FFF02FF7) [Code_Near_Call]
;   -> 0xFFF02E13 (sub_FFF02E13) [Code_Near_Call]
;   -> 0xFFF3947F (sub_FFF3947F) [Code_Near_Call]
;   -> 0xFFF3949C (sub_FFF3949C) [Code_Near_Call]
;   -> 0xFFF3953F (sub_FFF3953F) [Code_Near_Call]
;   -> 0xFFF39460 (sub_FFF39460) [Code_Near_Call]
;   -> 0xFFF394BC (sub_FFF394BC) [Code_Near_Call]
;   -> 0xFFF394DF (sub_FFF394DF) [Code_Near_Call]
;   -> 0xFFF39501 (sub_FFF39501) [Code_Near_Call]
; ============================================================================

sub_FFF39314:
  ; XREF IN: 0xFFF28CC7(Code_Near_Call), 0xFFF28ED0(Code_Near_Call)
  FFF39314  7EA6              push.l  r6
  FFF39316  6040              sub     #4, sp
  FFF39318  FB3210D90000      mov.l   #byte_D910, r3  ; XREF OUT: 0x0000D910:byte_D910
  FFF3931E  5835              movu.b  [r3], r5
  FFF39320  6105              cmp     #0, r5
  FFF39322  3B0A01            bne.w   loc_FFF3942C  ; XREF OUT: 0xFFF3942C:loc_FFF3942C
  FFF39325  FB5241DA0000      mov.l   #byte_DA41, r5  ; XREF OUT: 0x0000DA41:byte_DA41
  FFF3932B  5855              movu.b  [r5], r5
  FFF3932D  6105              cmp     #0, r5
  FFF3932F  3BFD00            bne.w   loc_FFF3942C  ; XREF OUT: 0xFFF3942C:loc_FFF3942C
  FFF39332  F83401            mov.b   #1, [r3]
  FFF39335  395EFF            bsr.w   sub_FFF39293  ; XREF OUT: 0xFFF39293:sub_FFF39293
  FFF39338  050F99FC          bsr.a   sub_FFF02C47  ; XREF OUT: 0xFFF02C47:sub_FFF02C47
  FFF3933C  7541FF            mov.l   #-1, r1
  FFF3933F  05699BFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39343  7541FF            mov.l   #-1, r1
  FFF39346  05629BFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF3934A  7541FF            mov.l   #-1, r1
  FFF3934D  055B9BFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39351  7541FF            mov.l   #-1, r1
  FFF39354  05549BFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39358  7541FF            mov.l   #-1, r1
  FFF3935B  054D9BFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF3935F  7541FF            mov.l   #-1, r1
  FFF39362  05469BFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39366  7541FF            mov.l   #-1, r1
  FFF39369  053F9BFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF3936D  058399FC          bsr.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
  FFF39371  66A6              mov.l   #0Ah, r6
loc_FFF39373:
  ; XREF IN: 0xFFF39387(Code_Near_Jump)
  FFF39373  05D498FC          bsr.a   sub_FFF02C47  ; XREF OUT: 0xFFF02C47:sub_FFF02C47
  FFF39377  754186            mov.l   #-7Ah, r1
  FFF3937A  052E9BFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF3937E  6101              cmp     #0, r1
  FFF39380  11                beq.s   loc_FFF39389  ; XREF OUT: 0xFFF39389:loc_FFF39389
  FFF39381  6016              sub     #1, r6
  FFF39383  5B66              movu.b  r6, r6
  FFF39385  6106              cmp     #0, r6
  FFF39387  24EC              bgtu.b  loc_FFF39373  ; XREF OUT: 0xFFF39373:loc_FFF39373
loc_FFF39389:
  ; XREF IN: 0xFFF39380(Code_Near_Jump)
  FFF39389  FB420ED90000      mov.l   #byte_D90E, r4  ; XREF OUT: 0x0000D90E:byte_D90E
  FFF3938F  6106              cmp     #0, r6
  FFF39391  2116              bne.b   loc_FFF393A7  ; XREF OUT: 0xFFF393A7:loc_FFF393A7
  FFF39393  F84400            mov.b   #0, [r4]
  FFF39396  05619CFC          bsr.a   sub_FFF02FF7  ; XREF OUT: 0xFFF02FF7:sub_FFF02FF7
  FFF3939A  C301              mov.b   r1, 4+var_4[sp]
  FFF3939C  05779AFC          bsr.a   sub_FFF02E13  ; XREF OUT: 0xFFF02E13:sub_FFF02E13
  FFF393A0  055099FC          bsr.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
  FFF393A4  3F6602            rtsd    #8, r6-r6
loc_FFF393A7:
  ; XREF IN: 0xFFF39391(Code_Near_Jump)
  FFF393A7  F84401            mov.b   #1, [r4]
  FFF393AA  054D9CFC          bsr.a   sub_FFF02FF7  ; XREF OUT: 0xFFF02FF7:sub_FFF02FF7
  FFF393AE  C301              mov.b   r1, 4+var_4[sp]
  FFF393B0  05639AFC          bsr.a   sub_FFF02E13  ; XREF OUT: 0xFFF02E13:sub_FFF02E13
  FFF393B4  053C99FC          bsr.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
  FFF393B8  39C700            bsr.w   sub_FFF3947F  ; XREF OUT: 0xFFF3947F:sub_FFF3947F
  FFF393BB  39E100            bsr.w   sub_FFF3949C  ; XREF OUT: 0xFFF3949C:sub_FFF3949C
  FFF393BE  FB5211D90000      mov.l   #byte_D911, r5  ; XREF OUT: 0x0000D911:byte_D911
  FFF393C4  C351              mov.b   r1, [r5]
  FFF393C6  397901            bsr.w   sub_FFF3953F  ; XREF OUT: 0xFFF3953F:sub_FFF3953F
  FFF393C9  F407              btst    #7, [sp].b
  FFF393CB  214D              bne.b   loc_FFF39418  ; XREF OUT: 0xFFF39418:loc_FFF39418
  FFF393CD  F406              btst    #6, [sp].b
  FFF393CF  2149              bne.b   loc_FFF39418  ; XREF OUT: 0xFFF39418:loc_FFF39418
  FFF393D1  FB3207D90000      mov.l   #byte_D907, r3  ; XREF OUT: 0x0000D907:byte_D907
  FFF393D7  B1B5              movu.b  6[r3], r5
  FFF393D9  75257F            and     #7Fh, r5
  FFF393DC  755559            cmp     #59h, r5 ; 'Y'
  FFF393DF  2439              bgtu.b  loc_FFF39418  ; XREF OUT: 0xFFF39418:loc_FFF39418
  FFF393E1  B13D              movu.b  5[r3], r5
  FFF393E3  75257F            and     #7Fh, r5
  FFF393E6  755559            cmp     #59h, r5 ; 'Y'
  FFF393E9  242F              bgtu.b  loc_FFF39418  ; XREF OUT: 0xFFF39418:loc_FFF39418
  FFF393EB  B135              movu.b  4[r3], r5
  FFF393ED  75253F            and     #3Fh, r5 ; '?'
  FFF393F0  755523            cmp     #23h, r5 ; '#'
  FFF393F3  2425              bgtu.b  loc_FFF39418  ; XREF OUT: 0xFFF39418:loc_FFF39418
  FFF393F5  B0B5              movu.b  2[r3], r5
  FFF393F7  75253F            and     #3Fh, r5 ; '?'
  FFF393FA  6105              cmp     #0, r5
  FFF393FC  201C              beq.b   loc_FFF39418  ; XREF OUT: 0xFFF39418:loc_FFF39418
  FFF393FE  755531            cmp     #31h, r5 ; '1'
  FFF39401  2417              bgtu.b  loc_FFF39418  ; XREF OUT: 0xFFF39418:loc_FFF39418
  FFF39403  B03D              movu.b  1[r3], r5
  FFF39405  75251F            and     #1Fh, r5
  FFF39408  6105              cmp     #0, r5
  FFF3940A  200E              beq.b   loc_FFF39418  ; XREF OUT: 0xFFF39418:loc_FFF39418
  FFF3940C  755512            cmp     #12h, r5
  FFF3940F  2409              bgtu.b  loc_FFF39418  ; XREF OUT: 0xFFF39418:loc_FFF39418
  FFF39411  5835              movu.b  [r3], r5
  FFF39413  755599            cmp     #-67h, r5
  FFF39416  250D              bleu.b  loc_FFF39423  ; XREF OUT: 0xFFF39423:loc_FFF39423
loc_FFF39418:
  ; XREF IN: 0xFFF393CB(Code_Near_Jump), 0xFFF393CF(Code_Near_Jump), 0xFFF393DF(Code_Near_Jump), 0xFFF393E9(Code_Near_Jump), 0xFFF393F3(Code_Near_Jump), 0xFFF393FC(Code_Near_Jump), 0xFFF39401(Code_Near_Jump), 0xFFF3940A(Code_Near_Jump), ... (+1)
  FFF39418  394800            bsr.w   sub_FFF39460  ; XREF OUT: 0xFFF39460:sub_FFF39460
  FFF3941B  6601              mov.l   #0, r1
  FFF3941D  399F00            bsr.w   sub_FFF394BC  ; XREF OUT: 0xFFF394BC:sub_FFF394BC
  FFF39420  391F01            bsr.w   sub_FFF3953F  ; XREF OUT: 0xFFF3953F:sub_FFF3953F
loc_FFF39423:
  ; XREF IN: 0xFFF39416(Code_Near_Jump)
  FFF39423  39BC00            bsr.w   sub_FFF394DF  ; XREF OUT: 0xFFF394DF:sub_FFF394DF
  FFF39426  39DB00            bsr.w   sub_FFF39501  ; XREF OUT: 0xFFF39501:sub_FFF39501
  FFF39429  3F6602            rtsd    #8, r6-r6
loc_FFF3942C:
  ; XREF IN: 0xFFF39322(Code_Near_Jump), 0xFFF3932F(Code_Near_Jump)
  FFF3942C  3F6602            rtsd    #8, r6-r6
