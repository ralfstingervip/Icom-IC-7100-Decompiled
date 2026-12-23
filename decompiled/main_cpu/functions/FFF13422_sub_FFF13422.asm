; ============================================================================
; Function: sub_FFF13422
; Address:  0xFFF13422 - 0xFFF13669 (size=583 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF12586 (sub_FFF1244D) [Code_Near_Call]
;   <- 0xFFF133DF (sub_FFF1268F) [Code_Near_Jump]
;   <- 0xFFF1391B (sub_FFF3DA0B) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF133E1 (sub_FFF133E1) [Code_Near_Call]
;   -> 0xFFF13837 (sub_FFF13837) [Code_Near_Call]
;   -> 0xFFF19693 (sub_FFF19693) [Code_Near_Call]
; ============================================================================

sub_FFF13422:
  ; XREF IN: 0xFFF12586(Code_Near_Call), 0xFFF133DF(Code_Near_Jump), 0xFFF1391B(Code_Near_Jump)
  FFF13422  6E67              pushm   r6-r7
  FFF13424  6040              sub     #4, sp
  FFF13426  39BBFF            bsr.w   sub_FFF133E1  ; XREF OUT: 0xFFF133E1:sub_FFF133E1
  FFF13429  FB7278040000      mov.l   #byte_478, r7  ; XREF OUT: 0x00000478:byte_478
  FFF1342F  EC71              mov.l   [r7], r1
  FFF13431  FB62D4040000      mov.l   #byte_4D4, r6  ; XREF OUT: 0x000004D4:byte_4D4
  FFF13437  068461            cmp     [r6].l, r1
  FFF1343A  16                beq.s   loc_FFF13440  ; XREF OUT: 0xFFF13440:loc_FFF13440
  FFF1343B  E361              mov.l   r1, [r6]
  FFF1343D  39FA03            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF13440:
  ; XREF IN: 0xFFF1343A(Code_Near_Jump)
  FFF13440  A879              mov.l   4[r7], r1
  FFF13442  06856101          cmp     4[r6].l, r1
  FFF13446  16                beq.s   loc_FFF1344C  ; XREF OUT: 0xFFF1344C:loc_FFF1344C
  FFF13447  A069              mov.l   r1, 4[r6]
  FFF13449  39EE03            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF1344C:
  ; XREF IN: 0xFFF13446(Code_Near_Jump)
  FFF1344C  A8F5              mov.l   8[r7], r5
  FFF1344E  06856502          cmp     8[r6].l, r5
  FFF13452  210F              bne.b   loc_FFF13461  ; XREF OUT: 0xFFF13461:loc_FFF13461
  FFF13454  FB42858D0000      mov.l   #byte_8D85, r4  ; XREF OUT: 0x00008D85:byte_8D85
  FFF1345A  5845              movu.b  [r4], r5
  FFF1345C  6105              cmp     #0, r5
  FFF1345E  3A9200            beq.w   loc_FFF134F0  ; XREF OUT: 0xFFF134F0:loc_FFF134F0
loc_FFF13461:
  ; XREF IN: 0xFFF13452(Code_Near_Jump)
  FFF13461  FB228A8D0000      mov.l   #byte_8D8A, r2  ; XREF OUT: 0x00008D8A:byte_8D8A
  FFF13467  B02D              movu.b  1[r2], r5
  FFF13469  FB42858D0000      mov.l   #byte_8D85, r4  ; XREF OUT: 0x00008D85:byte_8D85
  FFF1346F  F84400            mov.b   #0, [r4]
  FFF13472  6105              cmp     #0, r5
  FFF13474  2129              bne.b   loc_FFF1349D  ; XREF OUT: 0xFFF1349D:loc_FFF1349D
  FFF13476  FB428F8D0000      mov.l   #byte_8D8F, r4  ; XREF OUT: 0x00008D8F:byte_8D8F
  FFF1347C  5845              movu.b  [r4], r5
  FFF1347E  6105              cmp     #0, r5
  FFF13480  201D              beq.b   loc_FFF1349D  ; XREF OUT: 0xFFF1349D:loc_FFF1349D
  FFF13482  FB5274040000      mov.l   #byte_474, r5  ; XREF OUT: 0x00000474:byte_474
  FFF13488  B35C              movu.b  0Dh[r5], r4
  FFF1348A  FB32D0040000      mov.l   #byte_4D0, r3  ; XREF OUT: 0x000004D0:byte_4D0
  FFF13490  45340D            cmp     0Dh[r3], r4
  FFF13493  12                beq.s   loc_FFF1349D  ; XREF OUT: 0xFFF1349D:loc_FFF1349D
  FFF13494  FB428E8D0000      mov.l   #byte_8D8E, r4  ; XREF OUT: 0x00008D8E:byte_8D8E
  FFF1349A  F84402            mov.b   #2, [r4]
loc_FFF1349D:
  ; XREF IN: 0xFFF13474(Code_Near_Jump), 0xFFF13480(Code_Near_Jump), 0xFFF13493(Code_Near_Jump)
  FFF1349D  5825              movu.b  [r2], r5
  FFF1349F  6105              cmp     #0, r5
  FFF134A1  2148              bne.b   loc_FFF134E9  ; XREF OUT: 0xFFF134E9:loc_FFF134E9
  FFF134A3  FB428F8D0000      mov.l   #byte_8D8F, r4  ; XREF OUT: 0x00008D8F:byte_8D8F
  FFF134A9  5845              movu.b  [r4], r5
  FFF134AB  6105              cmp     #0, r5
  FFF134AD  203C              beq.b   loc_FFF134E9  ; XREF OUT: 0xFFF134E9:loc_FFF134E9
  FFF134AF  FB4274040000      mov.l   #byte_474, r4  ; XREF OUT: 0x00000474:byte_474
  FFF134B5  B3C5              movu.b  0Eh[r4], r5
  FFF134B7  FB42D0040000      mov.l   #byte_4D0, r4  ; XREF OUT: 0x000004D0:byte_4D0
  FFF134BD  B3C2              movu.b  0Eh[r4], r2
  FFF134BF  4725              cmp     r2, r5
  FFF134C1  2028              beq.b   loc_FFF134E9  ; XREF OUT: 0xFFF134E9:loc_FFF134E9
  FFF134C3  61F5              cmp     #0Fh, r5
  FFF134C5  201B              beq.b   loc_FFF134E0  ; XREF OUT: 0xFFF134E0:loc_FFF134E0
  FFF134C7  61F2              cmp     #0Fh, r2
  FFF134C9  2017              beq.b   loc_FFF134E0  ; XREF OUT: 0xFFF134E0:loc_FFF134E0
  FFF134CB  FB321786F9FF      mov.l   #unk_FFF98617, r3  ; XREF OUT: 0xFFF98617:unk_FFF98617
  FFF134D1  FEC534            movu.b  [r5, r3], r4
  FFF134D4  FEC235            movu.b  [r2, r3], r5
  FFF134D7  4754              cmp     r5, r4
  FFF134D9  17                beq.s   loc_FFF134E0  ; XREF OUT: 0xFFF134E0:loc_FFF134E0
  FFF134DA  6651              mov.l   #5, r1
  FFF134DC  05B76100          bsr.a   sub_FFF19693  ; XREF OUT: 0xFFF19693:sub_FFF19693
loc_FFF134E0:
  ; XREF IN: 0xFFF134C5(Code_Near_Jump), 0xFFF134C9(Code_Near_Jump), 0xFFF134D9(Code_Near_Jump)
  FFF134E0  FB428E8D0000      mov.l   #byte_8D8E, r4  ; XREF OUT: 0x00008D8E:byte_8D8E
  FFF134E6  F84402            mov.b   #2, [r4]
loc_FFF134E9:
  ; XREF IN: 0xFFF134A1(Code_Near_Jump), 0xFFF134AD(Code_Near_Jump), 0xFFF134C1(Code_Near_Jump)
  FFF134E9  A8F1              mov.l   8[r7], r1
  FFF134EB  A0E1              mov.l   r1, 8[r6]
  FFF134ED  394A03            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF134F0:
  ; XREF IN: 0xFFF1345E(Code_Near_Jump)
  FFF134F0  A8F9              mov.l   0Ch[r7], r1
  FFF134F2  06856103          cmp     0Ch[r6].l, r1
  FFF134F6  16                beq.s   loc_FFF134FC  ; XREF OUT: 0xFFF134FC:loc_FFF134FC
  FFF134F7  A0E9              mov.l   r1, 0Ch[r6]
  FFF134F9  393E03            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF134FC:
  ; XREF IN: 0xFFF134F6(Code_Near_Jump)
  FFF134FC  A971              mov.l   10h[r7], r1
  FFF134FE  06856104          cmp     10h[r6].l, r1
  FFF13502  16                beq.s   loc_FFF13508  ; XREF OUT: 0xFFF13508:loc_FFF13508
  FFF13503  A161              mov.l   r1, 10h[r6]
  FFF13505  393203            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF13508:
  ; XREF IN: 0xFFF13502(Code_Near_Jump)
  FFF13508  A979              mov.l   14h[r7], r1
  FFF1350A  06856105          cmp     14h[r6].l, r1
  FFF1350E  16                beq.s   loc_FFF13514  ; XREF OUT: 0xFFF13514:loc_FFF13514
  FFF1350F  A169              mov.l   r1, 14h[r6]
  FFF13511  392603            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF13514:
  ; XREF IN: 0xFFF1350E(Code_Near_Jump)
  FFF13514  A9F1              mov.l   18h[r7], r1
  FFF13516  06856106          cmp     18h[r6].l, r1
  FFF1351A  16                beq.s   loc_FFF13520  ; XREF OUT: 0xFFF13520:loc_FFF13520
  FFF1351B  A1E1              mov.l   r1, 18h[r6]
  FFF1351D  391A03            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF13520:
  ; XREF IN: 0xFFF1351A(Code_Near_Jump)
  FFF13520  A9F9              mov.l   1Ch[r7], r1
  FFF13522  06856107          cmp     1Ch[r6].l, r1
  FFF13526  16                beq.s   loc_FFF1352C  ; XREF OUT: 0xFFF1352C:loc_FFF1352C
  FFF13527  A1E9              mov.l   r1, 1Ch[r6]
  FFF13529  390E03            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF1352C:
  ; XREF IN: 0xFFF13526(Code_Near_Jump)
  FFF1352C  AA71              mov.l   20h[r7], r1
  FFF1352E  06856108          cmp     20h[r6].l, r1
  FFF13532  16                beq.s   loc_FFF13538  ; XREF OUT: 0xFFF13538:loc_FFF13538
  FFF13533  A261              mov.l   r1, 20h[r6]
  FFF13535  390203            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF13538:
  ; XREF IN: 0xFFF13532(Code_Near_Jump)
  FFF13538  AA79              mov.l   24h[r7], r1
  FFF1353A  06856109          cmp     24h[r6].l, r1
  FFF1353E  16                beq.s   loc_FFF13544  ; XREF OUT: 0xFFF13544:loc_FFF13544
  FFF1353F  A269              mov.l   r1, 24h[r6]
  FFF13541  39F602            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF13544:
  ; XREF IN: 0xFFF1353E(Code_Near_Jump)
  FFF13544  AAF1              mov.l   28h[r7], r1
  FFF13546  0685610A          cmp     28h[r6].l, r1
  FFF1354A  16                beq.s   loc_FFF13550  ; XREF OUT: 0xFFF13550:loc_FFF13550
  FFF1354B  A2E1              mov.l   r1, 28h[r6]
  FFF1354D  39EA02            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF13550:
  ; XREF IN: 0xFFF1354A(Code_Near_Jump)
  FFF13550  FB42E8360000      mov.l   #byte_36E8, r4  ; XREF OUT: 0x000036E8:byte_36E8
  FFF13556  5845              movu.b  [r4], r5
  FFF13558  6105              cmp     #0, r5
  FFF1355A  2012              beq.b   loc_FFF1356C  ; XREF OUT: 0xFFF1356C:loc_FFF1356C
  FFF1355C  AAF9              mov.l   2Ch[r7], r1
  FFF1355E  A2E9              mov.l   r1, 2Ch[r6]
  FFF13560  39D702            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
  FFF13563  FB42E8360000      mov.l   #byte_36E8, r4  ; XREF OUT: 0x000036E8:byte_36E8
  FFF13569  F84400            mov.b   #0, [r4]
loc_FFF1356C:
  ; XREF IN: 0xFFF1355A(Code_Near_Jump)
  FFF1356C  AB71              mov.l   30h[r7], r1
  FFF1356E  0685610C          cmp     30h[r6].l, r1
  FFF13572  16                beq.s   loc_FFF13578  ; XREF OUT: 0xFFF13578:loc_FFF13578
  FFF13573  A361              mov.l   r1, 30h[r6]
  FFF13575  39C202            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF13578:
  ; XREF IN: 0xFFF13572(Code_Near_Jump)
  FFF13578  AB79              mov.l   34h[r7], r1
  FFF1357A  0685610D          cmp     34h[r6].l, r1
  FFF1357E  16                beq.s   loc_FFF13584  ; XREF OUT: 0xFFF13584:loc_FFF13584
  FFF1357F  A369              mov.l   r1, 34h[r6]
  FFF13581  39B602            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF13584:
  ; XREF IN: 0xFFF1357E(Code_Near_Jump)
  FFF13584  ABF1              mov.l   38h[r7], r1
  FFF13586  0685610E          cmp     38h[r6].l, r1
  FFF1358A  16                beq.s   loc_FFF13590  ; XREF OUT: 0xFFF13590:loc_FFF13590
  FFF1358B  A3E1              mov.l   r1, 38h[r6]
  FFF1358D  39AA02            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF13590:
  ; XREF IN: 0xFFF1358A(Code_Near_Jump)
  FFF13590  ABF9              mov.l   3Ch[r7], r1
  FFF13592  0685610F          cmp     3Ch[r6].l, r1
  FFF13596  16                beq.s   loc_FFF1359C  ; XREF OUT: 0xFFF1359C:loc_FFF1359C
  FFF13597  A3E9              mov.l   r1, 3Ch[r6]
  FFF13599  399E02            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF1359C:
  ; XREF IN: 0xFFF13596(Code_Near_Jump)
  FFF1359C  AC71              mov.l   40h[r7], r1
  FFF1359E  06856110          cmp     40h[r6].l, r1
  FFF135A2  16                beq.s   loc_FFF135A8  ; XREF OUT: 0xFFF135A8:loc_FFF135A8
  FFF135A3  A461              mov.l   r1, 40h[r6]
  FFF135A5  399202            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF135A8:
  ; XREF IN: 0xFFF135A2(Code_Near_Jump)
  FFF135A8  AC79              mov.l   44h[r7], r1
  FFF135AA  06856111          cmp     44h[r6].l, r1
  FFF135AE  16                beq.s   loc_FFF135B4  ; XREF OUT: 0xFFF135B4:loc_FFF135B4
  FFF135AF  A469              mov.l   r1, 44h[r6]
  FFF135B1  398602            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF135B4:
  ; XREF IN: 0xFFF135AE(Code_Near_Jump)
  FFF135B4  ACF1              mov.l   48h[r7], r1
  FFF135B6  06856112          cmp     48h[r6].l, r1
  FFF135BA  16                beq.s   loc_FFF135C0  ; XREF OUT: 0xFFF135C0:loc_FFF135C0
  FFF135BB  A4E1              mov.l   r1, 48h[r6]
  FFF135BD  397A02            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF135C0:
  ; XREF IN: 0xFFF135BA(Code_Near_Jump)
  FFF135C0  ACF9              mov.l   4Ch[r7], r1
  FFF135C2  06856113          cmp     4Ch[r6].l, r1
  FFF135C6  16                beq.s   loc_FFF135CC  ; XREF OUT: 0xFFF135CC:loc_FFF135CC
  FFF135C7  A4E9              mov.l   r1, 4Ch[r6]
  FFF135C9  396E02            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF135CC:
  ; XREF IN: 0xFFF135C6(Code_Near_Jump)
  FFF135CC  AD71              mov.l   50h[r7], r1
  FFF135CE  06856114          cmp     50h[r6].l, r1
  FFF135D2  16                beq.s   loc_FFF135D8  ; XREF OUT: 0xFFF135D8:loc_FFF135D8
  FFF135D3  A561              mov.l   r1, 50h[r6]
  FFF135D5  396202            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF135D8:
  ; XREF IN: 0xFFF135D2(Code_Near_Jump)
  FFF135D8  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF135DE  5845              movu.b  [r4], r5
  FFF135E0  6115              cmp     #1, r5
  FFF135E2  3B8400            bne.w   loc_FFF13666  ; XREF OUT: 0xFFF13666:loc_FFF13666
  FFF135E5  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF135EB  B8C5              movu.w  4[r4], r5
  FFF135ED  755556            cmp     #56h, r5 ; 'V'
  FFF135F0  2017              beq.b   loc_FFF13607  ; XREF OUT: 0xFFF13607:loc_FFF13607
  FFF135F2  B8C5              movu.w  4[r4], r5
  FFF135F4  755557            cmp     #57h, r5 ; 'W'
  FFF135F7  2010              beq.b   loc_FFF13607  ; XREF OUT: 0xFFF13607:loc_FFF13607
  FFF135F9  B8C5              movu.w  4[r4], r5
  FFF135FB  755561            cmp     #61h, r5 ; 'a'
  FFF135FE  11                beq.s   loc_FFF13607  ; XREF OUT: 0xFFF13607:loc_FFF13607
  FFF135FF  B8C5              movu.w  4[r4], r5
  FFF13601  6603              mov.l   #0, r3
  FFF13603  755567            cmp     #67h, r5 ; 'g'
  FFF13606  1B                bne.s   loc_FFF13609  ; XREF OUT: 0xFFF13609:loc_FFF13609
loc_FFF13607:
  ; XREF IN: 0xFFF135F0(Code_Near_Jump), 0xFFF135F7(Code_Near_Jump), 0xFFF135FE(Code_Near_Jump)
  FFF13607  6613              mov.l   #1, r3
loc_FFF13609:
  ; XREF IN: 0xFFF13606(Code_Near_Jump)
  FFF13609  FB12F8880000      mov.l   #byte_88F8, r1  ; XREF OUT: 0x000088F8:byte_88F8
  FFF1360F  5812              movu.b  [r1], r2
  FFF13611  6102              cmp     #0, r2
  FFF13613  210C              bne.b   loc_FFF1361F  ; XREF OUT: 0xFFF1361F:loc_FFF1361F
  FFF13615  FB52F7880000      mov.l   #byte_88F7, r5  ; XREF OUT: 0x000088F7:byte_88F7
  FFF1361B  4453              cmp     [r5], r3
  FFF1361D  2049              beq.b   loc_FFF13666  ; XREF OUT: 0xFFF13666:loc_FFF13666
loc_FFF1361F:
  ; XREF IN: 0xFFF13613(Code_Near_Jump)
  FFF1361F  FB42888D0000      mov.l   #byte_8D88, r4  ; XREF OUT: 0x00008D88:byte_8D88
  FFF13625  FB52F7880000      mov.l   #byte_88F7, r5  ; XREF OUT: 0x000088F7:byte_88F7
  FFF1362B  F84400            mov.b   #0, [r4]
  FFF1362E  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF13634  C353              mov.b   r3, [r5]
  FFF13636  B8C5              movu.w  4[r4], r5
  FFF13638  F8020000006B      mov.l   #6B000000h, 4+var_4[sp]
  FFF1363E  755556            cmp     #56h, r5 ; 'V'
  FFF13641  17                beq.s   loc_FFF13648  ; XREF OUT: 0xFFF13648:loc_FFF13648
  FFF13642  66B3              mov.l   #0Bh, r3
  FFF13644  755557            cmp     #57h, r5 ; 'W'
  FFF13647  1C                bne.s   loc_FFF1364B  ; XREF OUT: 0xFFF1364B:loc_FFF1364B
loc_FFF13648:
  ; XREF IN: 0xFFF13641(Code_Near_Jump)
  FFF13648  75431F            mov.l   #1Fh, r3
loc_FFF1364B:
  ; XREF IN: 0xFFF13647(Code_Near_Jump)
  FFF1364B  B08C              movu.b  4+var_1[sp], r4
  FFF1364D  75233F            and     #3Fh, r3 ; '?'
  FFF13650  6434              and     #3, r4
  FFF13652  6C23              shll    #2, r3
  FFF13654  5734              or      r3, r4
  FFF13656  808C              mov.b   r4, 4+var_1[sp]
  FFF13658  7C02              btst    #0, r2
  FFF1365A  FCE50203          bmgeu   #1, 4+var_1[sp].b
  FFF1365E  F81400            mov.b   #0, [r1]
  FFF13661  EC01              mov.l   4+var_4[sp], r1
  FFF13663  39D401            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF13666:
  ; XREF IN: 0xFFF135E2(Code_Near_Jump), 0xFFF1361D(Code_Near_Jump)
  FFF13666  3F6703            rtsd    #0Ch, r6-r7
