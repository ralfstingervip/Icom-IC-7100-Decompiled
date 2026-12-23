; ============================================================================
; Function: sub_FFF039D9
; Address:  0xFFF039D9 - 0xFFF03CDF (size=774 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0378C (sub_FFF03751) [Code_Near_Call]
;   <- 0xFFF0398E (sub_FFF047FC) [Code_Near_Call]
;   <- 0xFFF039A3 (sub_FFF03998) [Code_Near_Jump]
;   <- 0xFFF039CF (sub_FFF039A5) [Code_Near_Jump]
;   <- 0xFFF1C12E (sub_FFF1C0A5) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF04A25 (sub_FFF04A25) [Code_Near_Call]
;   -> 0xFFF1B42F (sub_FFF1B42F) [Code_Near_Call]
;   -> 0xFFF04829 (sub_FFF04829) [Code_Near_Call]
;   -> 0xFFF047E9 (sub_FFF047E9) [Code_Near_Jump]
; ============================================================================

sub_FFF039D9:
  ; XREF IN: 0xFFF0378C(Code_Near_Call), 0xFFF0398E(Code_Near_Call), 0xFFF039A3(Code_Near_Jump), 0xFFF039CF(Code_Near_Jump), 0xFFF1C12E(Code_Near_Call)
  FFF039D9  6601              mov.l   #0, r1
  FFF039DB  394A10            bsr.w   sub_FFF04A25  ; XREF OUT: 0xFFF04A25:sub_FFF04A25
  FFF039DE  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF039E4  58F1              movu.b  [r15], r1
  FFF039E6  711500            add     #0, r1, r5
  FFF039E9  18                bne.s   loc_FFF039F1  ; XREF OUT: 0xFFF039F1:loc_FFF039F1
  FFF039EA  6601              mov.l   #0, r1
  FFF039EC  D7F102            mov.w   r1, 4[r15]
  FFF039EF  2E4D              bra.b   loc_FFF03A3C  ; XREF OUT: 0xFFF03A3C:loc_FFF03A3C
loc_FFF039F1:
  ; XREF IN: 0xFFF039E9(Code_Near_Jump)
  FFF039F1  5DF201            movu.w  2[r15], r2
  FFF039F4  FB323482F8FF      mov.l   #unk_FFF88234, r3  ; XREF OUT: 0xFFF88234:unk_FFF88234
  FFF039FA  05357A01          bsr.a   sub_FFF1B42F  ; XREF OUT: 0xFFF1B42F:sub_FFF1B42F
  FFF039FE  FBF2102C0000      mov.l   #byte_2C10, r15  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03A04  D7F102            mov.w   r1, 4[r15]
  FFF03A07  58F5              movu.b  [r15], r5
  FFF03A09  755111            cmp     #11h, r1
  FFF03A0C  290D              blt.b   loc_FFF03A19  ; XREF OUT: 0xFFF03A19:loc_FFF03A19
  FFF03A0E  755149            cmp     #49h, r1 ; 'I'
  FFF03A11  2A08              bgt.b   loc_FFF03A19  ; XREF OUT: 0xFFF03A19:loc_FFF03A19
  FFF03A13  F9F40E01          mov.b   #1, 0Eh[r15]
  FFF03A17  2E25              bra.b   loc_FFF03A3C  ; XREF OUT: 0xFFF03A3C:loc_FFF03A3C
loc_FFF03A19:
  ; XREF IN: 0xFFF03A0C(Code_Near_Jump), 0xFFF03A11(Code_Near_Jump)
  FFF03A19  75514A            cmp     #4Ah, r1 ; 'J'
  FFF03A1C  290D              blt.b   loc_FFF03A29  ; XREF OUT: 0xFFF03A29:loc_FFF03A29
  FFF03A1E  755154            cmp     #54h, r1 ; 'T'
  FFF03A21  2A08              bgt.b   loc_FFF03A29  ; XREF OUT: 0xFFF03A29:loc_FFF03A29
  FFF03A23  F9F40E02          mov.b   #2, 0Eh[r15]
  FFF03A27  2E15              bra.b   loc_FFF03A3C  ; XREF OUT: 0xFFF03A3C:loc_FFF03A3C
loc_FFF03A29:
  ; XREF IN: 0xFFF03A1C(Code_Near_Jump), 0xFFF03A21(Code_Near_Jump)
  FFF03A29  755155            cmp     #55h, r1 ; 'U'
  FFF03A2C  290C              blt.b   loc_FFF03A38  ; XREF OUT: 0xFFF03A38:loc_FFF03A38
  FFF03A2E  75516C            cmp     #6Ch, r1 ; 'l'
  FFF03A31  2A07              bgt.b   loc_FFF03A38  ; XREF OUT: 0xFFF03A38:loc_FFF03A38
  FFF03A33  F9F40E03          mov.b   #3, 0Eh[r15]
  FFF03A37  0D                bra.s   loc_FFF03A3C  ; XREF OUT: 0xFFF03A3C:loc_FFF03A3C
loc_FFF03A38:
  ; XREF IN: 0xFFF03A2C(Code_Near_Jump), 0xFFF03A31(Code_Near_Jump)
  FFF03A38  F9F40E00          mov.b   #0, 0Eh[r15]
loc_FFF03A3C:
  ; XREF IN: 0xFFF039EF(Code_Near_Jump), 0xFFF03A17(Code_Near_Jump), 0xFFF03A27(Code_Near_Jump), 0xFFF03A37(Code_Near_Jump)
  FFF03A3C  6125              cmp     #2, r5
  FFF03A3E  3A9800            beq.w   loc_FFF03AD6  ; XREF OUT: 0xFFF03AD6:loc_FFF03AD6
  FFF03A41  6135              cmp     #3, r5
  FFF03A43  3A9300            beq.w   loc_FFF03AD6  ; XREF OUT: 0xFFF03AD6:loc_FFF03AD6
  FFF03A46  6145              cmp     #4, r5
  FFF03A48  3A8E00            beq.w   loc_FFF03AD6  ; XREF OUT: 0xFFF03AD6:loc_FFF03AD6
  FFF03A4B  755150            cmp     #50h, r1 ; 'P'
  FFF03A4E  2805              bge.b   loc_FFF03A53  ; XREF OUT: 0xFFF03A53:loc_FFF03A53
  FFF03A50  387302            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
loc_FFF03A53:
  ; XREF IN: 0xFFF03A4E(Code_Near_Jump)
  FFF03A53  755154            cmp     #54h, r1 ; 'T'
  FFF03A56  2B05              ble.b   loc_FFF03A5B  ; XREF OUT: 0xFFF03A5B:loc_FFF03A5B
  FFF03A58  386B02            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
loc_FFF03A5B:
  ; XREF IN: 0xFFF03A56(Code_Near_Jump)
  FFF03A5B  755150            cmp     #50h, r1 ; 'P'
  FFF03A5E  2019              beq.b   loc_FFF03A77  ; XREF OUT: 0xFFF03A77:loc_FFF03A77
  FFF03A60  755151            cmp     #51h, r1 ; 'Q'
  FFF03A63  2027              beq.b   loc_FFF03A8A  ; XREF OUT: 0xFFF03A8A:loc_FFF03A8A
  FFF03A65  755152            cmp     #52h, r1 ; 'R'
  FFF03A68  2035              beq.b   loc_FFF03A9D  ; XREF OUT: 0xFFF03A9D:loc_FFF03A9D
  FFF03A6A  755153            cmp     #53h, r1 ; 'S'
  FFF03A6D  2043              beq.b   loc_FFF03AB0  ; XREF OUT: 0xFFF03AB0:loc_FFF03AB0
  FFF03A6F  755154            cmp     #54h, r1 ; 'T'
  FFF03A72  2051              beq.b   loc_FFF03AC3  ; XREF OUT: 0xFFF03AC3:loc_FFF03AC3
  FFF03A74  384F02            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
loc_FFF03A77:
  ; XREF IN: 0xFFF03A5E(Code_Near_Jump)
  FFF03A77  FB427AD40000      mov.l   #byte_D47A, r4  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03A7D  FB32AAD40000      mov.l   #byte_D4AA, r3  ; XREF OUT: 0x0000D4AA:byte_D4AA
  FFF03A83  5845              movu.b  [r4], r5
  FFF03A85  5834              movu.b  [r3], r4
  FFF03A87  38E901            bra.w   loc_FFF03C70  ; XREF OUT: 0xFFF03C70:loc_FFF03C70
loc_FFF03A8A:
  ; XREF IN: 0xFFF03A63(Code_Near_Jump)
  FFF03A8A  FB427AD40000      mov.l   #byte_D47A, r4  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03A90  FB32AAD40000      mov.l   #byte_D4AA, r3  ; XREF OUT: 0x0000D4AA:byte_D4AA
  FFF03A96  B04D              movu.b  1[r4], r5
  FFF03A98  B03C              movu.b  1[r3], r4
  FFF03A9A  38D601            bra.w   loc_FFF03C70  ; XREF OUT: 0xFFF03C70:loc_FFF03C70
loc_FFF03A9D:
  ; XREF IN: 0xFFF03A68(Code_Near_Jump)
  FFF03A9D  FB427AD40000      mov.l   #byte_D47A, r4  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03AA3  FB32AAD40000      mov.l   #byte_D4AA, r3  ; XREF OUT: 0x0000D4AA:byte_D4AA
  FFF03AA9  B0C5              movu.b  2[r4], r5
  FFF03AAB  B0B4              movu.b  2[r3], r4
  FFF03AAD  38C301            bra.w   loc_FFF03C70  ; XREF OUT: 0xFFF03C70:loc_FFF03C70
loc_FFF03AB0:
  ; XREF IN: 0xFFF03A6D(Code_Near_Jump)
  FFF03AB0  FB427AD40000      mov.l   #byte_D47A, r4  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03AB6  FB32AAD40000      mov.l   #byte_D4AA, r3  ; XREF OUT: 0x0000D4AA:byte_D4AA
  FFF03ABC  B0CD              movu.b  3[r4], r5
  FFF03ABE  B0BC              movu.b  3[r3], r4
  FFF03AC0  38B001            bra.w   loc_FFF03C70  ; XREF OUT: 0xFFF03C70:loc_FFF03C70
loc_FFF03AC3:
  ; XREF IN: 0xFFF03A72(Code_Near_Jump)
  FFF03AC3  FB427AD40000      mov.l   #byte_D47A, r4  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03AC9  FB32AAD40000      mov.l   #byte_D4AA, r3  ; XREF OUT: 0x0000D4AA:byte_D4AA
  FFF03ACF  B145              movu.b  4[r4], r5
  FFF03AD1  B134              movu.b  4[r3], r4
  FFF03AD3  389D01            bra.w   loc_FFF03C70  ; XREF OUT: 0xFFF03C70:loc_FFF03C70
loc_FFF03AD6:
  ; XREF IN: 0xFFF03A3E(Code_Near_Jump), 0xFFF03A43(Code_Near_Jump), 0xFFF03A48(Code_Near_Jump)
  FFF03AD6  7115E8            add     #-18h, r1, r5
  FFF03AD9  75552E            cmp     #2Eh, r5 ; '.'
  FFF03ADC  2505              bleu.b  loc_FFF03AE1  ; XREF OUT: 0xFFF03AE1:loc_FFF03AE1
  FFF03ADE  38E501            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
loc_FFF03AE1:
  ; XREF IN: 0xFFF03ADC(Code_Near_Jump)
  FFF03AE1  FBE264FAF9FF      mov.l   #unk_FFF9FA64, r14  ; XREF OUT: 0xFFF9FA64:unk_FFF9FA64
  FFF03AE7  FE55EE            mov.w   [r5, r14], r14
  FFF03AEA  7F4E              bra.l   r14
  FFF03AEC  FB526BD40000      mov.l   #byte_D46B, r5  ; XREF OUT: 0x0000D46B:byte_D46B
  FFF03AF2  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03AF8  C053              mov.b   [r5], [r3]
  FFF03AFA  38C901            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03AFD  FB5270D40000      mov.l   #byte_D470, r5  ; XREF OUT: 0x0000D470:byte_D470
  FFF03B03  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03B09  C053              mov.b   [r5], [r3]
  FFF03B0B  38B801            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03B0E  FB52A7D40000      mov.l   #byte_D4A7, r5  ; XREF OUT: 0x0000D4A7:byte_D4A7
  FFF03B14  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03B1A  C053              mov.b   [r5], [r3]
  FFF03B1C  38A701            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03B1F  FB5275D40000      mov.l   #byte_D475, r5  ; XREF OUT: 0x0000D475:byte_D475
  FFF03B25  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03B2B  C053              mov.b   [r5], [r3]
  FFF03B2D  389601            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03B30  FB527AD40000      mov.l   #byte_D47A, r5  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03B36  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03B3C  C053              mov.b   [r5], [r3]
  FFF03B3E  388501            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03B41  FB526BD40000      mov.l   #byte_D46B, r5  ; XREF OUT: 0x0000D46B:byte_D46B
  FFF03B47  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03B4D  C15301            mov.b   1[r5], [r3]
  FFF03B50  387301            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03B53  FB5270D40000      mov.l   #byte_D470, r5  ; XREF OUT: 0x0000D470:byte_D470
  FFF03B59  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03B5F  C15301            mov.b   1[r5], [r3]
  FFF03B62  386101            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03B65  FB52A7D40000      mov.l   #byte_D4A7, r5  ; XREF OUT: 0x0000D4A7:byte_D4A7
  FFF03B6B  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03B71  C15301            mov.b   1[r5], [r3]
  FFF03B74  384F01            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03B77  FB5275D40000      mov.l   #byte_D475, r5  ; XREF OUT: 0x0000D475:byte_D475
  FFF03B7D  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03B83  C15301            mov.b   1[r5], [r3]
  FFF03B86  383D01            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03B89  FB527AD40000      mov.l   #byte_D47A, r5  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03B8F  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03B95  C15301            mov.b   1[r5], [r3]
  FFF03B98  382B01            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03B9B  FB526BD40000      mov.l   #byte_D46B, r5  ; XREF OUT: 0x0000D46B:byte_D46B
  FFF03BA1  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03BA7  C15302            mov.b   2[r5], [r3]
  FFF03BAA  381901            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03BAD  FB5270D40000      mov.l   #byte_D470, r5  ; XREF OUT: 0x0000D470:byte_D470
  FFF03BB3  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03BB9  C15302            mov.b   2[r5], [r3]
  FFF03BBC  380701            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03BBF  FB52A7D40000      mov.l   #byte_D4A7, r5  ; XREF OUT: 0x0000D4A7:byte_D4A7
  FFF03BC5  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03BCB  C15302            mov.b   2[r5], [r3]
  FFF03BCE  38F500            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03BD1  FB5275D40000      mov.l   #byte_D475, r5  ; XREF OUT: 0x0000D475:byte_D475
  FFF03BD7  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03BDD  C15302            mov.b   2[r5], [r3]
  FFF03BE0  38E300            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03BE3  FB527AD40000      mov.l   #byte_D47A, r5  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03BE9  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03BEF  C15302            mov.b   2[r5], [r3]
  FFF03BF2  38D100            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03BF5  FB427AD40000      mov.l   #byte_D47A, r4  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03BFB  FB32AFD40000      mov.l   #byte_D4AF, r3  ; XREF OUT: 0x0000D4AF:byte_D4AF
  FFF03C01  5845              movu.b  [r4], r5
  FFF03C03  5834              movu.b  [r3], r4
  FFF03C05  2E6B              bra.b   loc_FFF03C70  ; XREF OUT: 0xFFF03C70:loc_FFF03C70
  FFF03C07  FB526BD40000      mov.l   #byte_D46B, r5  ; XREF OUT: 0x0000D46B:byte_D46B
  FFF03C0D  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03C13  C15303            mov.b   3[r5], [r3]
  FFF03C16  38AD00            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03C19  FB5270D40000      mov.l   #byte_D470, r5  ; XREF OUT: 0x0000D470:byte_D470
  FFF03C1F  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03C25  C15303            mov.b   3[r5], [r3]
  FFF03C28  389B00            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03C2B  FB5275D40000      mov.l   #byte_D475, r5  ; XREF OUT: 0x0000D475:byte_D475
  FFF03C31  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03C37  C15303            mov.b   3[r5], [r3]
  FFF03C3A  388900            bra.w   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03C3D  FB527AD40000      mov.l   #byte_D47A, r5  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03C43  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03C49  C15303            mov.b   3[r5], [r3]
  FFF03C4C  2E77              bra.b   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03C4E  FB427AD40000      mov.l   #byte_D47A, r4  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03C54  FB32AFD40000      mov.l   #byte_D4AF, r3  ; XREF OUT: 0x0000D4AF:byte_D4AF
  FFF03C5A  B04D              movu.b  1[r4], r5
  FFF03C5C  B03C              movu.b  1[r3], r4
  FFF03C5E  2E12              bra.b   loc_FFF03C70  ; XREF OUT: 0xFFF03C70:loc_FFF03C70
  FFF03C60  FB427AD40000      mov.l   #byte_D47A, r4  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03C66  FB32AFD40000      mov.l   #byte_D4AF, r3  ; XREF OUT: 0x0000D4AF:byte_D4AF
  FFF03C6C  B0C5              movu.b  2[r4], r5
  FFF03C6E  B0B4              movu.b  2[r3], r4
loc_FFF03C70:
  ; XREF IN: 0xFFF03A87(Code_Near_Jump), 0xFFF03A9A(Code_Near_Jump), 0xFFF03AAD(Code_Near_Jump), 0xFFF03AC0(Code_Near_Jump), 0xFFF03AD3(Code_Near_Jump), 0xFFF03C05(Code_Near_Jump), 0xFFF03C5E(Code_Near_Jump)
  FFF03C70  4F45              mul     r4, r5
  FFF03C72  FD7885FF00        div     #0FFh, r5
  FFF03C77  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03C7D  C335              mov.b   r5, [r3]
  FFF03C7F  2E44              bra.b   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03C81  FB526BD40000      mov.l   #byte_D46B, r5  ; XREF OUT: 0x0000D46B:byte_D46B
  FFF03C87  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03C8D  C15304            mov.b   4[r5], [r3]
  FFF03C90  2E33              bra.b   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03C92  FB5270D40000      mov.l   #byte_D470, r5  ; XREF OUT: 0x0000D470:byte_D470
  FFF03C98  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03C9E  C15304            mov.b   4[r5], [r3]
  FFF03CA1  2E22              bra.b   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03CA3  FB5275D40000      mov.l   #byte_D475, r5  ; XREF OUT: 0x0000D475:byte_D475
  FFF03CA9  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03CAF  C15304            mov.b   4[r5], [r3]
  FFF03CB2  2E11              bra.b   loc_FFF03CC3  ; XREF OUT: 0xFFF03CC3:loc_FFF03CC3
  FFF03CB4  FB527AD40000      mov.l   #byte_D47A, r5  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF03CBA  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03CC0  C15304            mov.b   4[r5], [r3]
loc_FFF03CC3:
  ; XREF IN: 0xFFF03A50(Code_Near_Jump), 0xFFF03A58(Code_Near_Jump), 0xFFF03A74(Code_Near_Jump), 0xFFF03ADE(Code_Near_Jump), 0xFFF03AFA(Code_Near_Jump), 0xFFF03B0B(Code_Near_Jump), 0xFFF03B1C(Code_Near_Jump), 0xFFF03B2D(Code_Near_Jump), ... (+19)
  FFF03CC3  FB4240CCF7FF      mov.l   #unk_FFF7CC40, r4  ; XREF OUT: 0xFFF7CC40:unk_FFF7CC40
  FFF03CC9  6C31              shll    #3, r1
  FFF03CCB  FEC141            movu.b  [r1, r4], r1
  FFF03CCE  C7F10C            mov.b   r1, 0Ch[r15]
  FFF03CD1  39580B            bsr.w   sub_FFF04829  ; XREF OUT: 0xFFF04829:sub_FFF04829
  FFF03CD4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF03CDA  F054              bset    #4, [r5].b
  FFF03CDC  380D0B            bra.w   sub_FFF047E9  ; XREF OUT: 0xFFF047E9:sub_FFF047E9
