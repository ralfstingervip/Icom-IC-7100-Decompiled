; ============================================================================
; Function: sub_FFF104E2
; Address:  0xFFF104E2 - 0xFFF10760 (size=638 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F55F (sub_FFF0F487) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF0345A (sub_FFF0345A) [Code_Near_Call]
;   -> 0xFFF031AC (sub_FFF031AC) [Code_Near_Call]
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF038F8 (sub_FFF038F8) [Code_Near_Call]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF04A1C (sub_FFF04A1C) [Code_Near_Call]
;   -> 0xFFF04359 (sub_FFF04359) [Code_Near_Call]
;   -> 0xFFF04B26 (sub_FFF04B26) [Code_Near_Call]
;   -> 0xFFF04B2D (sub_FFF04B2D) [Code_Near_Call]
; ============================================================================

sub_FFF104E2:
  ; XREF IN: 0xFFF0F55F(Code_Near_Call)
  FFF104E2  6E67              pushm   r6-r7
  FFF104E4  5B16              movu.b  r1, r6
  FFF104E6  05742FFF          bsr.a   sub_FFF0345A  ; XREF OUT: 0xFFF0345A:sub_FFF0345A
  FFF104EA  6101              cmp     #0, r1
  FFF104EC  3B7102            bne.w   loc_FFF1075D  ; XREF OUT: 0xFFF1075D:loc_FFF1075D
  FFF104EF  EF61              mov.l   r6, r1
  FFF104F1  05BB2CFF          bsr.a   sub_FFF031AC  ; XREF OUT: 0xFFF031AC:sub_FFF031AC
  FFF104F5  711700            add     #0, r1, r7
  FFF104F8  3A6502            beq.w   loc_FFF1075D  ; XREF OUT: 0xFFF1075D:loc_FFF1075D
  FFF104FB  6106              cmp     #0, r6
  FFF104FD  210D              bne.b   loc_FFF1050A  ; XREF OUT: 0xFFF1050A:loc_FFF1050A
  FFF104FF  6611              mov.l   #1, r1
  FFF10501  39B508            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF10504  39B508            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF10507  39E708            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
loc_FFF1050A:
  ; XREF IN: 0xFFF104FD(Code_Near_Jump)
  FFF1050A  FB62598D0000      mov.l   #byte_8D59, r6  ; XREF OUT: 0x00008D59:byte_8D59
  FFF10510  5864              movu.b  [r6], r4
  FFF10512  6104              cmp     #0, r4
  FFF10514  3A4902            beq.w   loc_FFF1075D  ; XREF OUT: 0xFFF1075D:loc_FFF1075D
  FFF10517  7175FF            add     #-1, r7, r5
  FFF1051A  61F5              cmp     #0Fh, r5
  FFF1051C  2505              bleu.b  loc_FFF10521  ; XREF OUT: 0xFFF10521:loc_FFF10521
  FFF1051E  383F02            bra.w   loc_FFF1075D  ; XREF OUT: 0xFFF1075D:loc_FFF1075D
loc_FFF10521:
  ; XREF IN: 0xFFF1051C(Code_Near_Jump)
  FFF10521  FBE2C2FAF9FF      mov.l   #unk_FFF9FAC2, r14  ; XREF OUT: 0xFFF9FAC2:unk_FFF9FAC2
  FFF10527  FE55EE            mov.w   [r5, r14], r14
  FFF1052A  7F4E              bra.l   r14
  FFF1052C  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF10532  5DF102            movu.w  4[r15], r1
  FFF10535  05C333FF          bsr.a   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF10539  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF1053F  F457              btst    #7, [r5].b
  FFF10541  FCDB52            scgeu.l r5
  FFF10544  6040              sub     #4, sp
  FFF10546  C305              mov.b   r5, 4+var_4[sp]
  FFF10548  754314            mov.l   #14h, r3
  FFF1054B  6612              mov.l   #1, r2
  FFF1054D  2E23              bra.b   loc_FFF10570  ; XREF OUT: 0xFFF10570:loc_FFF10570
  FFF1054F  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF10555  5DF102            movu.w  4[r15], r1
  FFF10558  05A033FF          bsr.a   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF1055C  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10562  F457              btst    #7, [r5].b
  FFF10564  FCDB52            scgeu.l r5
  FFF10567  6040              sub     #4, sp
  FFF10569  C305              mov.b   r5, 8+var_8[sp]
  FFF1056B  75438A            mov.l   #-76h, r3
  FFF1056E  6602              mov.l   #0, r2
loc_FFF10570:
  ; XREF IN: 0xFFF1054D(Code_Near_Jump)
  FFF10570  5864              movu.b  [r6], r4
  FFF10572  2E7C              bra.b   loc_FFF105EE  ; XREF OUT: 0xFFF105EE:loc_FFF105EE
  FFF10574  FB32F1880000      mov.l   #byte_88F1, r3  ; XREF OUT: 0x000088F1:byte_88F1
  FFF1057A  5835              movu.b  [r3], r5
  FFF1057C  6105              cmp     #0, r5
  FFF1057E  3AA001            beq.w   loc_FFF1071E  ; XREF OUT: 0xFFF1071E:loc_FFF1071E
  FFF10581  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF10587  5DF102            movu.w  4[r15], r1
  FFF1058A  056E33FF          bsr.a   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF1058E  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10594  F457              btst    #7, [r5].b
  FFF10596  FCDB52            scgeu.l r5
  FFF10599  6040              sub     #4, sp
  FFF1059B  5864              movu.b  [r6], r4
  FFF1059D  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF1059F  7543FF            mov.l   #-1, r3
  FFF105A2  6602              mov.l   #0, r2
  FFF105A4  39E7F8            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF105A7  6240              add     #4, sp
  FFF105A9  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF105AF  5DF102            movu.w  4[r15], r1
  FFF105B2  6191              cmp     #9, r1
  FFF105B4  3B6A01            bne.w   loc_FFF1071E  ; XREF OUT: 0xFFF1071E:loc_FFF1071E
  FFF105B7  054133FF          bsr.a   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF105BB  5811              movu.b  [r1], r1
  FFF105BD  055F44FF          bsr.a   sub_FFF04A1C  ; XREF OUT: 0xFFF04A1C:sub_FFF04A1C
  FFF105C1  385D01            bra.w   loc_FFF1071E  ; XREF OUT: 0xFFF1071E:loc_FFF1071E
  FFF105C4  FB32F1880000      mov.l   #byte_88F1, r3  ; XREF OUT: 0x000088F1:byte_88F1
  FFF105CA  5835              movu.b  [r3], r5
  FFF105CC  6105              cmp     #0, r5
  FFF105CE  3B2801            bne.w   loc_FFF106F6  ; XREF OUT: 0xFFF106F6:loc_FFF106F6
  FFF105D1  384D01            bra.w   loc_FFF1071E  ; XREF OUT: 0xFFF1071E:loc_FFF1071E
  FFF105D4  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF105DA  F457              btst    #7, [r5].b
  FFF105DC  FCDB52            scgeu.l r5
  FFF105DF  6040              sub     #4, sp
  FFF105E1  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF105E3  FB12BCD50000      mov.l   #byte_D5BC, r1  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF105E9  7543FF            mov.l   #-1, r3
  FFF105EC  6602              mov.l   #0, r2
loc_FFF105EE:
  ; XREF IN: 0xFFF10572(Code_Near_Jump)
  FFF105EE  399DF8            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF105F1  6240              add     #4, sp
  FFF105F3  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF105F9  385F01            bra.w   loc_FFF10758  ; XREF OUT: 0xFFF10758:loc_FFF10758
  FFF105FC  FB32F1880000      mov.l   #byte_88F1, r3  ; XREF OUT: 0x000088F1:byte_88F1
  FFF10602  5835              movu.b  [r3], r5
  FFF10604  6105              cmp     #0, r5
  FFF10606  15                beq.s   loc_FFF1060B  ; XREF OUT: 0xFFF1060B:loc_FFF1060B
  FFF10607  6611              mov.l   #1, r1
  FFF10609  2E11              bra.b   loc_FFF1061A  ; XREF OUT: 0xFFF1061A:loc_FFF1061A
loc_FFF1060B:
  ; XREF IN: 0xFFF10606(Code_Near_Jump)
  FFF1060B  FB32F2880000      mov.l   #byte_88F2, r3  ; XREF OUT: 0x000088F2:byte_88F2
  FFF10611  5835              movu.b  [r3], r5
  FFF10613  6105              cmp     #0, r5
  FFF10615  3A4801            beq.w   loc_FFF1075D  ; XREF OUT: 0xFFF1075D:loc_FFF1075D
  FFF10618  6601              mov.l   #0, r1
loc_FFF1061A:
  ; XREF IN: 0xFFF10609(Code_Near_Jump)
  FFF1061A  053F3DFF          bsr.a   sub_FFF04359  ; XREF OUT: 0xFFF04359:sub_FFF04359
  FFF1061E  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10624  F457              btst    #7, [r5].b
  FFF10626  FCDB52            scgeu.l r5
  FFF10629  6040              sub     #4, sp
  FFF1062B  5864              movu.b  [r6], r4
  FFF1062D  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF1062F  7543FF            mov.l   #-1, r3
  FFF10632  6602              mov.l   #0, r2
  FFF10634  3957F8            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF10637  6240              add     #4, sp
  FFF10639  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1063F  F057              bset    #7, [r5].b
  FFF10641  381701            bra.w   loc_FFF10758  ; XREF OUT: 0xFFF10758:loc_FFF10758
  FFF10644  FB32F1880000      mov.l   #byte_88F1, r3  ; XREF OUT: 0x000088F1:byte_88F1
  FFF1064A  5835              movu.b  [r3], r5
  FFF1064C  6105              cmp     #0, r5
  FFF1064E  2019              beq.b   loc_FFF10667  ; XREF OUT: 0xFFF10667:loc_FFF10667
  FFF10650  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10656  F457              btst    #7, [r5].b
  FFF10658  FCDB52            scgeu.l r5
  FFF1065B  6040              sub     #4, sp
  FFF1065D  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF1065F  FB1240D50000      mov.l   #byte_D540, r1  ; XREF OUT: 0x0000D540:byte_D540
  FFF10665  2E24              bra.b   loc_FFF10689  ; XREF OUT: 0xFFF10689:loc_FFF10689
loc_FFF10667:
  ; XREF IN: 0xFFF1064E(Code_Near_Jump)
  FFF10667  FB32F2880000      mov.l   #byte_88F2, r3  ; XREF OUT: 0x000088F2:byte_88F2
  FFF1066D  5835              movu.b  [r3], r5
  FFF1066F  6105              cmp     #0, r5
  FFF10671  3AEC00            beq.w   loc_FFF1075D  ; XREF OUT: 0xFFF1075D:loc_FFF1075D
  FFF10674  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF1067A  F457              btst    #7, [r5].b
  FFF1067C  FCDB52            scgeu.l r5
  FFF1067F  6040              sub     #4, sp
  FFF10681  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF10683  FB123FD50000      mov.l   #byte_D53F, r1  ; XREF OUT: 0x0000D53F:byte_D53F
loc_FFF10689:
  ; XREF IN: 0xFFF10665(Code_Near_Jump)
  FFF10689  7543FF            mov.l   #-1, r3
  FFF1068C  6602              mov.l   #0, r2
  FFF1068E  388B00            bra.w   loc_FFF10719  ; XREF OUT: 0xFFF10719:loc_FFF10719
  FFF10691  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10697  F457              btst    #7, [r5].b
  FFF10699  FCDB52            scgeu.l r5
  FFF1069C  6040              sub     #4, sp
  FFF1069E  C305              mov.b   r5, 10h+var_10[sp]
  FFF106A0  FB1207D50000      mov.l   #byte_D507, r1  ; XREF OUT: 0x0000D507:byte_D507
  FFF106A6  7543FF            mov.l   #-1, r3
  FFF106A9  6602              mov.l   #0, r2
  FFF106AB  39E0F7            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF106AE  6240              add     #4, sp
  FFF106B0  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF106B6  F052              bset    #2, [r5].b
  FFF106B8  38A000            bra.w   loc_FFF10758  ; XREF OUT: 0xFFF10758:loc_FFF10758
  FFF106BB  056B44FF          bsr.a   sub_FFF04B26  ; XREF OUT: 0xFFF04B26:sub_FFF04B26
  FFF106BF  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF106C5  F457              btst    #7, [r5].b
  FFF106C7  FCDB52            scgeu.l r5
  FFF106CA  6040              sub     #4, sp
  FFF106CC  5864              movu.b  [r6], r4
  FFF106CE  C305              mov.b   r5, 10h+var_10[sp]
  FFF106D0  754321            mov.l   #21h, r3 ; '!'
  FFF106D3  6602              mov.l   #0, r2
  FFF106D5  39B6F7            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF106D8  6240              add     #4, sp
  FFF106DA  055344FF          bsr.a   sub_FFF04B2D  ; XREF OUT: 0xFFF04B2D:sub_FFF04B2D
  FFF106DE  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF106E4  F051              bset    #1, [r5].b
  FFF106E6  2E72              bra.b   loc_FFF10758  ; XREF OUT: 0xFFF10758:loc_FFF10758
  FFF106E8  FB32F1880000      mov.l   #byte_88F1, r3  ; XREF OUT: 0x000088F1:byte_88F1
  FFF106EE  5835              movu.b  [r3], r5
  FFF106F0  6105              cmp     #0, r5
  FFF106F2  2136              bne.b   loc_FFF10728  ; XREF OUT: 0xFFF10728:loc_FFF10728
  FFF106F4  2E5C              bra.b   loc_FFF10750  ; XREF OUT: 0xFFF10750:loc_FFF10750
loc_FFF106F6:
  ; XREF IN: 0xFFF105CE(Code_Near_Jump)
  FFF106F6  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF106FC  5DF102            movu.w  4[r15], r1
  FFF106FF  05F931FF          bsr.a   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF10703  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10709  F457              btst    #7, [r5].b
  FFF1070B  FCDB52            scgeu.l r5
  FFF1070E  6040              sub     #4, sp
  FFF10710  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF10712  7543FF            mov.l   #-1, r3
  FFF10715  6602              mov.l   #0, r2
  FFF10717  5864              movu.b  [r6], r4
loc_FFF10719:
  ; XREF IN: 0xFFF1068E(Code_Near_Jump)
  FFF10719  3972F7            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF1071C  6240              add     #4, sp
loc_FFF1071E:
  ; XREF IN: 0xFFF1057E(Code_Near_Jump), 0xFFF105B4(Code_Near_Jump), 0xFFF105C1(Code_Near_Jump), 0xFFF105D1(Code_Near_Jump)
  FFF1071E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF10724  F055              bset    #5, [r5].b
  FFF10726  2E32              bra.b   loc_FFF10758  ; XREF OUT: 0xFFF10758:loc_FFF10758
loc_FFF10728:
  ; XREF IN: 0xFFF106F2(Code_Near_Jump)
  FFF10728  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF1072E  5DF102            movu.w  4[r15], r1
  FFF10731  05C731FF          bsr.a   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF10735  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF1073B  F457              btst    #7, [r5].b
  FFF1073D  FCDB52            scgeu.l r5
  FFF10740  6040              sub     #4, sp
  FFF10742  5864              movu.b  [r6], r4
  FFF10744  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF10746  7543FF            mov.l   #-1, r3
  FFF10749  6602              mov.l   #0, r2
  FFF1074B  3940F7            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF1074E  6240              add     #4, sp
loc_FFF10750:
  ; XREF IN: 0xFFF106F4(Code_Near_Jump)
  FFF10750  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF10756  F056              bset    #6, [r5].b
loc_FFF10758:
  ; XREF IN: 0xFFF105F9(Code_Near_Jump), 0xFFF10641(Code_Near_Jump), 0xFFF106B8(Code_Near_Jump), 0xFFF106E6(Code_Near_Jump), 0xFFF10726(Code_Near_Jump)
  FFF10758  F054              bset    #4, [r5].b
  FFF1075A  3F6702            rtsd    #8, r6-r7
loc_FFF1075D:
  ; XREF IN: 0xFFF104EC(Code_Near_Jump), 0xFFF104F8(Code_Near_Jump), 0xFFF10514(Code_Near_Jump), 0xFFF1051E(Code_Near_Jump), 0xFFF10615(Code_Near_Jump), 0xFFF10671(Code_Near_Jump)
  FFF1075D  3F6702            rtsd    #8, r6-r7
