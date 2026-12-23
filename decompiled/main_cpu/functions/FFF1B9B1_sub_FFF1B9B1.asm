; ============================================================================
; Function: sub_FFF1B9B1
; Address:  0xFFF1B9B1 - 0xFFF1C0A5 (size=1780 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C168 (sub_FFF1C0A5) [Code_Near_Call]
; Callees (150):
;   -> 0xFFF44B1E (sub_FFF44B1E) [Code_Near_Call]
;   -> 0xFFF04A25 (sub_FFF04A25) [Code_Near_Call]
;   -> 0xFFF143A6 (sub_FFF143A6) [Code_Near_Call]
;   -> 0xFFF180A2 (sub_FFF180A2) [Code_Near_Call]
;   -> 0xFFF1C530 (sub_FFF1C530) [Code_Near_Call]
;   -> 0xFFF1CB43 (sub_FFF1CB43) [Code_Near_Call]
;   -> 0xFFF24ECC (sub_FFF24ECC) [Code_Near_Call]
;   -> 0xFFF28586 (sub_FFF28586) [Code_Near_Call]
;   -> 0xFFF18C26 (sub_FFF18C26) [Code_Near_Call]
;   -> 0xFFF1C739 (sub_FFF1C739) [Code_Near_Call]
;   -> 0xFFF2B080 (sub_FFF2B080) [Code_Near_Call]
;   -> 0xFFF1C721 (sub_FFF1C721) [Code_Near_Call]
;   -> 0xFFF18C60 (sub_FFF18C60) [Code_Near_Call]
;   -> 0xFFF3E307 (sub_FFF3E2CF) [Code_Near_Call]
;   -> 0xFFF3F228 (sub_FFF3F228) [Code_Near_Call]
;   -> 0xFFF425BE (sub_FFF425BE) [Code_Near_Call]
;   -> 0xFFF3D0DB (sub_FFF3D0DB) [Code_Near_Call]
;   -> 0xFFF3D0EF (sub_FFF3D0EF) [Code_Near_Call]
;   -> 0xFFF3CE51 (sub_FFF3CE51) [Code_Near_Call]
;   -> 0xFFF35B28 (sub_FFF35B28) [Code_Near_Call]
;   -> 0xFFF2A632 (sub_FFF2A632) [Code_Near_Call]
;   -> 0xFFF04B7D (sub_FFF04B7D) [Code_Near_Call]
;   -> 0xFFF295C1 (sub_FFF295C1) [Code_Near_Call]
;   -> 0xFFF24ED5 (sub_FFF24ED5) [Code_Near_Call]
;   -> 0xFFF11A2B (sub_FFF11A2B) [Code_Near_Call]
;   -> 0xFFF4D633 (sub_FFF4D633) [Code_Near_Call]
;   -> 0xFFF4C953 (sub_FFF4C953) [Code_Near_Call]
;   -> 0xFFF506C5 (sub_FFF506C5) [Code_Near_Call]
;   -> 0xFFF535C1 (sub_FFF535C1) [Code_Near_Call]
;   -> 0xFFF59AB8 (sub_FFF59AB8) [Code_Near_Call]
;   -> 0xFFF5A8AD (sub_FFF5A8AD) [Code_Near_Call]
;   -> 0xFFF53545 (sub_FFF53545) [Code_Near_Call]
;   -> 0xFFF5658D (sub_FFF5658D) [Code_Near_Call]
;   -> 0xFFF53033 (sub_FFF53033) [Code_Near_Call]
;   -> 0xFFF4C62F (sub_FFF4C62F) [Code_Near_Call]
;   -> 0xFFF3EF7E (sub_FFF3EF7E) [Code_Near_Call]
;   -> 0xFFF24E64 (sub_FFF24E64) [Code_Near_Call]
;   -> 0xFFF5BCDC (sub_FFF5BCDC) [Code_Near_Call]
;   -> 0xFFF43580 (sub_FFF43580) [Code_Near_Call]
;   -> 0xFFF1C774 (sub_FFF1C774) [Code_Near_Call]
;   -> 0xFFF3F790 (sub_FFF3F790) [Code_Near_Call]
;   -> 0xFFF10E8E (sub_FFF10E8E) [Code_Near_Call]
;   -> 0xFFF28BA7 (sub_FFF28BA7) [Code_Near_Call]
;   -> 0xFFF1DE4F (sub_FFF1DE4F) [Code_Near_Call]
;   -> 0xFFF4326B (sub_FFF4326B) [Code_Near_Call]
;   -> 0xFFF198C6 (sub_FFF198C6) [Code_Near_Call]
;   -> 0xFFF356FF (sub_FFF356FF) [Code_Near_Call]
;   -> 0xFFF185E6 (sub_FFF185E6) [Code_Near_Call]
;   -> 0xFFF34DAA (sub_FFF34DAA) [Code_Near_Call]
;   -> 0xFFF351B0 (sub_FFF351B0) [Code_Near_Call]
;   ... (100 more callees)
; ============================================================================

sub_FFF1B9B1:
  ; XREF IN: 0xFFF1C168(Code_Near_Call)
  FFF1B9B1  6E68              pushm   r6-r8
  FFF1B9B3  6080              sub     #8, sp
  FFF1B9B5  FB42BAD50000      mov.l   #byte_D5BA, r4  ; XREF OUT: 0x0000D5BA:byte_D5BA
  FFF1B9BB  6605              mov.l   #0, r5
  FFF1B9BD  F84401            mov.b   #1, [r4]
  FFF1B9C0  C305              mov.b   r5, 8+var_8[sp]
  FFF1B9C2  8105              mov.b   r5, 8+var_4[sp]
  FFF1B9C4  055A9102          bsr.a   sub_FFF44B1E  ; XREF OUT: 0xFFF44B1E:sub_FFF44B1E
  FFF1B9C8  FB42B8D50000      mov.l   #byte_D5B8, r4  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF1B9CE  5845              movu.b  [r4], r5
  FFF1B9D0  6115              cmp     #1, r5
  FFF1B9D2  210E              bne.b   loc_FFF1B9E0  ; XREF OUT: 0xFFF1B9E0:loc_FFF1B9E0
  FFF1B9D4  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1B9DA  F84401            mov.b   #1, [r4]
  FFF1B9DD  383D01            bra.w   loc_FFF1BB1A  ; XREF OUT: 0xFFF1BB1A:loc_FFF1BB1A
loc_FFF1B9E0:
  ; XREF IN: 0xFFF1B9D2(Code_Near_Jump)
  FFF1B9E0  6125              cmp     #2, r5
  FFF1B9E2  211B              bne.b   loc_FFF1B9FD  ; XREF OUT: 0xFFF1B9FD:loc_FFF1B9FD
  FFF1B9E4  6601              mov.l   #0, r1
  FFF1B9E6  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1B9EC  C341              mov.b   r1, [r4]
  FFF1B9EE  053790FE          bsr.a   sub_FFF04A25  ; XREF OUT: 0xFFF04A25:sub_FFF04A25
  FFF1B9F2  05B489FF          bsr.a   sub_FFF143A6  ; XREF OUT: 0xFFF143A6:sub_FFF143A6
  FFF1B9F6  05ACC6FF          bsr.a   sub_FFF180A2  ; XREF OUT: 0xFFF180A2:sub_FFF180A2
  FFF1B9FA  382001            bra.w   loc_FFF1BB1A  ; XREF OUT: 0xFFF1BB1A:loc_FFF1BB1A
loc_FFF1B9FD:
  ; XREF IN: 0xFFF1B9E2(Code_Near_Jump)
  FFF1B9FD  6135              cmp     #3, r5
  FFF1B9FF  3AD700            beq.w   loc_FFF1BAD6  ; XREF OUT: 0xFFF1BAD6:loc_FFF1BAD6
  FFF1BA02  FB42B8D50000      mov.l   #byte_D5B8, r4  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF1BA08  5845              movu.b  [r4], r5
  FFF1BA0A  6185              cmp     #8, r5
  FFF1BA0C  207B              beq.b   loc_FFF1BA87  ; XREF OUT: 0xFFF1BA87:loc_FFF1BA87
  FFF1BA0E  FB62B8D50000      mov.l   #byte_D5B8, r6  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF1BA14  5865              movu.b  [r6], r5
  FFF1BA16  6145              cmp     #4, r5
  FFF1BA18  2124              bne.b   loc_FFF1BA3C  ; XREF OUT: 0xFFF1BA3C:loc_FFF1BA3C
  FFF1BA1A  6601              mov.l   #0, r1
  FFF1BA1C  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1BA22  C341              mov.b   r1, [r4]
  FFF1BA24  050190FE          bsr.a   sub_FFF04A25  ; XREF OUT: 0xFFF04A25:sub_FFF04A25
  FFF1BA28  FB42F2AA0000      mov.l   #byte_AAF2, r4  ; XREF OUT: 0x0000AAF2:byte_AAF2
  FFF1BA2E  F84400            mov.b   #0, [r4]
  FFF1BA31  6611              mov.l   #1, r1
  FFF1BA33  39FD0A            bsr.w   sub_FFF1C530  ; XREF OUT: 0xFFF1C530:sub_FFF1C530
  FFF1BA36  F86400            mov.b   #0, [r6]
  FFF1BA39  38E100            bra.w   loc_FFF1BB1A  ; XREF OUT: 0xFFF1BB1A:loc_FFF1BB1A
loc_FFF1BA3C:
  ; XREF IN: 0xFFF1BA18(Code_Near_Jump)
  FFF1BA3C  6155              cmp     #5, r5
  FFF1BA3E  2123              bne.b   loc_FFF1BA61  ; XREF OUT: 0xFFF1BA61:loc_FFF1BA61
  FFF1BA40  6601              mov.l   #0, r1
  FFF1BA42  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1BA48  C341              mov.b   r1, [r4]
  FFF1BA4A  05DB8FFE          bsr.a   sub_FFF04A25  ; XREF OUT: 0xFFF04A25:sub_FFF04A25
  FFF1BA4E  6601              mov.l   #0, r1
  FFF1BA50  FB42F2AA0000      mov.l   #byte_AAF2, r4  ; XREF OUT: 0x0000AAF2:byte_AAF2
  FFF1BA56  C341              mov.b   r1, [r4]
  FFF1BA58  39D80A            bsr.w   sub_FFF1C530  ; XREF OUT: 0xFFF1C530:sub_FFF1C530
  FFF1BA5B  F86400            mov.b   #0, [r6]
  FFF1BA5E  38BC00            bra.w   loc_FFF1BB1A  ; XREF OUT: 0xFFF1BB1A:loc_FFF1BB1A
loc_FFF1BA61:
  ; XREF IN: 0xFFF1BA3E(Code_Near_Jump)
  FFF1BA61  6165              cmp     #6, r5
  FFF1BA63  2015              beq.b   loc_FFF1BA78  ; XREF OUT: 0xFFF1BA78:loc_FFF1BA78
  FFF1BA65  FB42B8D50000      mov.l   #byte_D5B8, r4  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF1BA6B  5845              movu.b  [r4], r5
  FFF1BA6D  6175              cmp     #7, r5
  FFF1BA6F  3BAB00            bne.w   loc_FFF1BB1A  ; XREF OUT: 0xFFF1BB1A:loc_FFF1BB1A
  FFF1BA72  F84400            mov.b   #0, [r4]
  FFF1BA75  38A500            bra.w   loc_FFF1BB1A  ; XREF OUT: 0xFFF1BB1A:loc_FFF1BB1A
loc_FFF1BA78:
  ; XREF IN: 0xFFF1BA63(Code_Near_Jump)
  FFF1BA78  FB42F7AA0000      mov.l   #byte_AAF7, r4  ; XREF OUT: 0x0000AAF7:byte_AAF7
  FFF1BA7E  F84401            mov.b   #1, [r4]
  FFF1BA81  39C210            bsr.w   sub_FFF1CB43  ; XREF OUT: 0xFFF1CB43:sub_FFF1CB43
  FFF1BA84  389600            bra.w   loc_FFF1BB1A  ; XREF OUT: 0xFFF1BB1A:loc_FFF1BB1A
loc_FFF1BA87:
  ; XREF IN: 0xFFF1BA0C(Code_Near_Jump)
  FFF1BA87  6641              mov.l   #4, r1
  FFF1BA89  05439400          bsr.a   sub_FFF24ECC  ; XREF OUT: 0xFFF24ECC:sub_FFF24ECC
  FFF1BA8D  6612              mov.l   #1, r2
  FFF1BA8F  EF21              mov.l   r2, r1
  FFF1BA91  05F5CA00          bsr.a   sub_FFF28586  ; XREF OUT: 0xFFF28586:sub_FFF28586
  FFF1BA95  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1BA9B  F050              bset    #0, [r5].b
  FFF1BA9D  0589D1FF          bsr.a   sub_FFF18C26  ; XREF OUT: 0xFFF18C26:sub_FFF18C26
  FFF1BAA1  6601              mov.l   #0, r1
  FFF1BAA3  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1BAA9  C341              mov.b   r1, [r4]
  FFF1BAAB  057A8FFE          bsr.a   sub_FFF04A25  ; XREF OUT: 0xFFF04A25:sub_FFF04A25
  FFF1BAAF  FB42F2AA0000      mov.l   #byte_AAF2, r4  ; XREF OUT: 0x0000AAF2:byte_AAF2
  FFF1BAB5  F84400            mov.b   #0, [r4]
  FFF1BAB8  FB42F3AA0000      mov.l   #byte_AAF3, r4  ; XREF OUT: 0x0000AAF3:byte_AAF3
  FFF1BABE  F84401            mov.b   #1, [r4]
  FFF1BAC1  39780C            bsr.w   sub_FFF1C739  ; XREF OUT: 0xFFF1C739:sub_FFF1C739
  FFF1BAC4  05BCF500          bsr.a   sub_FFF2B080  ; XREF OUT: 0xFFF2B080:sub_FFF2B080
  FFF1BAC8  FB62B8D50000      mov.l   #byte_D5B8, r6  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF1BACE  F86400            mov.b   #0, [r6]
  FFF1BAD1  F80401            mov.b   #1, 8+var_8[sp]
  FFF1BAD4  2E46              bra.b   loc_FFF1BB1A  ; XREF OUT: 0xFFF1BB1A:loc_FFF1BB1A
loc_FFF1BAD6:
  ; XREF IN: 0xFFF1B9FF(Code_Near_Jump)
  FFF1BAD6  6631              mov.l   #3, r1
  FFF1BAD8  05F49300          bsr.a   sub_FFF24ECC  ; XREF OUT: 0xFFF24ECC:sub_FFF24ECC
  FFF1BADC  6612              mov.l   #1, r2
  FFF1BADE  EF21              mov.l   r2, r1
  FFF1BAE0  05A6CA00          bsr.a   sub_FFF28586  ; XREF OUT: 0xFFF28586:sub_FFF28586
  FFF1BAE4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1BAEA  F050              bset    #0, [r5].b
  FFF1BAEC  053AD1FF          bsr.a   sub_FFF18C26  ; XREF OUT: 0xFFF18C26:sub_FFF18C26
  FFF1BAF0  6601              mov.l   #0, r1
  FFF1BAF2  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1BAF8  C341              mov.b   r1, [r4]
  FFF1BAFA  052B8FFE          bsr.a   sub_FFF04A25  ; XREF OUT: 0xFFF04A25:sub_FFF04A25
  FFF1BAFE  FB42F2AA0000      mov.l   #byte_AAF2, r4  ; XREF OUT: 0x0000AAF2:byte_AAF2
  FFF1BB04  F84401            mov.b   #1, [r4]
  FFF1BB07  391A0C            bsr.w   sub_FFF1C721  ; XREF OUT: 0xFFF1C721:sub_FFF1C721
  FFF1BB0A  0576F500          bsr.a   sub_FFF2B080  ; XREF OUT: 0xFFF2B080:sub_FFF2B080
  FFF1BB0E  FB42B8D50000      mov.l   #byte_D5B8, r4  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF1BB14  F84400            mov.b   #0, [r4]
  FFF1BB17  F80401            mov.b   #1, 8+var_8[sp]
loc_FFF1BB1A:
  ; XREF IN: 0xFFF1B9DD(Code_Near_Jump), 0xFFF1B9FA(Code_Near_Jump), 0xFFF1BA39(Code_Near_Jump), 0xFFF1BA5E(Code_Near_Jump), 0xFFF1BA6F(Code_Near_Jump), 0xFFF1BA75(Code_Near_Jump), 0xFFF1BA84(Code_Near_Jump), 0xFFF1BAD4(Code_Near_Jump)
  FFF1BB1A  FB42F7AA0000      mov.l   #byte_AAF7, r4  ; XREF OUT: 0x0000AAF7:byte_AAF7
  FFF1BB20  5845              movu.b  [r4], r5
  FFF1BB22  6105              cmp     #0, r5
  FFF1BB24  2112              bne.b   loc_FFF1BB36  ; XREF OUT: 0xFFF1BB36:loc_FFF1BB36
  FFF1BB26  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1BB2C  5845              movu.b  [r4], r5
  FFF1BB2E  6115              cmp     #1, r5
  FFF1BB30  16                beq.s   loc_FFF1BB36  ; XREF OUT: 0xFFF1BB36:loc_FFF1BB36
  FFF1BB31  052FD1FF          bsr.a   sub_FFF18C60  ; XREF OUT: 0xFFF18C60:sub_FFF18C60
  FFF1BB35  0D                bra.s   loc_FFF1BB3A  ; XREF OUT: 0xFFF1BB3A:loc_FFF1BB3A
loc_FFF1BB36:
  ; XREF IN: 0xFFF1BB24(Code_Near_Jump), 0xFFF1BB30(Code_Near_Jump)
  FFF1BB36  05F0D0FF          bsr.a   sub_FFF18C26  ; XREF OUT: 0xFFF18C26:sub_FFF18C26
loc_FFF1BB3A:
  ; XREF IN: 0xFFF1BB35(Code_Near_Jump)
  FFF1BB3A  FB52A8B50000      mov.l   #byte_B5A8, r5  ; XREF OUT: 0x0000B5A8:byte_B5A8
  FFF1BB40  B05D              movu.b  1[r5], r5
  FFF1BB42  6125              cmp     #2, r5
  FFF1BB44  14                beq.s   loc_FFF1BB48  ; XREF OUT: 0xFFF1BB48:loc_FFF1BB48
  FFF1BB45  3C0401            mov.b   #1, 8+var_4[sp]
loc_FFF1BB48:
  ; XREF IN: 0xFFF1BB44(Code_Near_Jump)
  FFF1BB48  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1BB4E  5845              movu.b  [r4], r5
  FFF1BB50  75253E            and     #3Eh, r5 ; '>'
  FFF1BB53  C345              mov.b   r5, [r4]
  FFF1BB55  6605              mov.l   #0, r5
  FFF1BB57  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF1BB5D  C345              mov.b   r5, [r4]
  FFF1BB5F  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF1BB65  C345              mov.b   r5, [r4]
  FFF1BB67  C7454D            mov.b   r5, 4Dh[r4]
  FFF1BB6A  059D2702          bsr.a   loc_FFF3E307  ; XREF OUT: 0xFFF3E307:loc_FFF3E307
  FFF1BB6E  05BA3602          bsr.a   sub_FFF3F228  ; XREF OUT: 0xFFF3F228:sub_FFF3F228
  FFF1BB72  054C6A02          bsr.a   sub_FFF425BE  ; XREF OUT: 0xFFF425BE:sub_FFF425BE
  FFF1BB76  05651502          bsr.a   sub_FFF3D0DB  ; XREF OUT: 0xFFF3D0DB:sub_FFF3D0DB
  FFF1BB7A  05751502          bsr.a   sub_FFF3D0EF  ; XREF OUT: 0xFFF3D0EF:sub_FFF3D0EF
  FFF1BB7E  05D31202          bsr.a   sub_FFF3CE51  ; XREF OUT: 0xFFF3CE51:sub_FFF3CE51
  FFF1BB82  05A69F01          bsr.a   sub_FFF35B28  ; XREF OUT: 0xFFF35B28:sub_FFF35B28
  FFF1BB86  05ACEA00          bsr.a   sub_FFF2A632  ; XREF OUT: 0xFFF2A632:sub_FFF2A632
  FFF1BB8A  05F38FFE          bsr.a   sub_FFF04B7D  ; XREF OUT: 0xFFF04B7D:sub_FFF04B7D
  FFF1BB8E  0533DA00          bsr.a   sub_FFF295C1  ; XREF OUT: 0xFFF295C1:sub_FFF295C1
  FFF1BB92  05439300          bsr.a   sub_FFF24ED5  ; XREF OUT: 0xFFF24ED5:sub_FFF24ED5
  FFF1BB96  05955EFF          bsr.a   sub_FFF11A2B  ; XREF OUT: 0xFFF11A2B:sub_FFF11A2B
  FFF1BB9A  05991A03          bsr.a   sub_FFF4D633  ; XREF OUT: 0xFFF4D633:sub_FFF4D633
  FFF1BB9E  05B50D03          bsr.a   sub_FFF4C953  ; XREF OUT: 0xFFF4C953:sub_FFF4C953
  FFF1BBA2  05234B03          bsr.a   sub_FFF506C5  ; XREF OUT: 0xFFF506C5:sub_FFF506C5
  FFF1BBA6  051B7A03          bsr.a   sub_FFF535C1  ; XREF OUT: 0xFFF535C1:sub_FFF535C1
  FFF1BBAA  050EDF03          bsr.a   sub_FFF59AB8  ; XREF OUT: 0xFFF59AB8:sub_FFF59AB8
  FFF1BBAE  05FFEC03          bsr.a   sub_FFF5A8AD  ; XREF OUT: 0xFFF5A8AD:sub_FFF5A8AD
  FFF1BBB2  05937903          bsr.a   sub_FFF53545  ; XREF OUT: 0xFFF53545:sub_FFF53545
  FFF1BBB6  05D7A903          bsr.a   sub_FFF5658D  ; XREF OUT: 0xFFF5658D:sub_FFF5658D
  FFF1BBBA  05797403          bsr.a   sub_FFF53033  ; XREF OUT: 0xFFF53033:sub_FFF53033
  FFF1BBBE  05710A03          bsr.a   sub_FFF4C62F  ; XREF OUT: 0xFFF4C62F:sub_FFF4C62F
  FFF1BBC2  05BC3302          bsr.a   sub_FFF3EF7E  ; XREF OUT: 0xFFF3EF7E:sub_FFF3EF7E
  FFF1BBC6  6601              mov.l   #0, r1
  FFF1BBC8  059C9200          bsr.a   sub_FFF24E64  ; XREF OUT: 0xFFF24E64:sub_FFF24E64
  FFF1BBCC  05100104          bsr.a   sub_FFF5BCDC  ; XREF OUT: 0xFFF5BCDC:sub_FFF5BCDC
  FFF1BBD0  05B07902          bsr.a   sub_FFF43580  ; XREF OUT: 0xFFF43580:sub_FFF43580
  FFF1BBD4  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1BBDA  5845              movu.b  [r4], r5
  FFF1BBDC  6115              cmp     #1, r5
  FFF1BBDE  213C              bne.b   loc_FFF1BC1A  ; XREF OUT: 0xFFF1BC1A:loc_FFF1BC1A
  FFF1BBE0  6602              mov.l   #0, r2
  FFF1BBE2  EF21              mov.l   r2, r1
  FFF1BBE4  39900B            bsr.w   sub_FFF1C774  ; XREF OUT: 0xFFF1C774:sub_FFF1C774
  FFF1BBE7  FB5293C10000      mov.l   #byte_C193, r5  ; XREF OUT: 0x0000C193:byte_C193
  FFF1BBED  FB42BDD50000      mov.l   #byte_D5BD, r4  ; XREF OUT: 0x0000D5BD:byte_D5BD
  FFF1BBF3  F85400            mov.b   #0, [r5]
  FFF1BBF6  FB527EC10000      mov.l   #byte_C17E, r5  ; XREF OUT: 0x0000C17E:byte_C17E
  FFF1BBFC  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF1BC02  F844FF            mov.b   #-1, [r4]
  FFF1BC05  FB42BED50000      mov.l   #byte_D5BE, r4  ; XREF OUT: 0x0000D5BE:byte_D5BE
  FFF1BC0B  F85401            mov.b   #1, [r5]
  FFF1BC0E  F9390100FF        mov.w   #-100h, 2[r3]
  FFF1BC13  F9346B00          mov.b   #0, 6Bh[r3]
  FFF1BC17  F84400            mov.b   #0, [r4]
loc_FFF1BC1A:
  ; XREF IN: 0xFFF1BBDE(Code_Near_Jump)
  FFF1BC1A  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF1BC20  F15F0B            bclr    #7, 0Bh[r5].b
  FFF1BC23  F15E0B            bclr    #6, 0Bh[r5].b
  FFF1BC26  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF1BC2C  F05E              bclr    #6, [r5].b
  FFF1BC2E  F05B              bclr    #3, [r5].b
  FFF1BC30  05603B02          bsr.a   sub_FFF3F790  ; XREF OUT: 0xFFF3F790:sub_FFF3F790
  FFF1BC34  FB5206D90000      mov.l   #byte_D906, r5  ; XREF OUT: 0x0000D906:byte_D906
  FFF1BC3A  F456              btst    #6, [r5].b
  FFF1BC3C  1D                bne.s   loc_FFF1BC41  ; XREF OUT: 0xFFF1BC41:loc_FFF1BC41
  FFF1BC3D  055152FF          bsr.a   sub_FFF10E8E  ; XREF OUT: 0xFFF10E8E:sub_FFF10E8E
loc_FFF1BC41:
  ; XREF IN: 0xFFF1BC3C(Code_Near_Jump)
  FFF1BC41  FB5202AB0000      mov.l   #byte_AB02, r5  ; XREF OUT: 0x0000AB02:byte_AB02
  FFF1BC47  F057              bset    #7, [r5].b
  FFF1BC49  055ECF00          bsr.a   sub_FFF28BA7  ; XREF OUT: 0xFFF28BA7:sub_FFF28BA7
  FFF1BC4D  05022200          bsr.a   sub_FFF1DE4F  ; XREF OUT: 0xFFF1DE4F:sub_FFF1DE4F
  FFF1BC51  051A7602          bsr.a   sub_FFF4326B  ; XREF OUT: 0xFFF4326B:sub_FFF4326B
  FFF1BC55  0571DCFF          bsr.a   sub_FFF198C6  ; XREF OUT: 0xFFF198C6:sub_FFF198C6
  FFF1BC59  05A69A01          bsr.a   sub_FFF356FF  ; XREF OUT: 0xFFF356FF:sub_FFF356FF
  FFF1BC5D  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF1BC63  F05F              bclr    #7, [r5].b
  FFF1BC65  FB62A8D50000      mov.l   #byte_D5A8, r6  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1BC6B  F05E              bclr    #6, [r5].b
  FFF1BC6D  F06A              bclr    #2, [r6].b
  FFF1BC6F  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1BC75  FB42BBD50000      mov.l   #byte_D5BB, r4  ; XREF OUT: 0x0000D5BB:byte_D5BB
  FFF1BC7B  B0D1              movu.b  2[r5], r1
  FFF1BC7D  F84401            mov.b   #1, [r4]
  FFF1BC80  0566C9FF          bsr.a   sub_FFF185E6  ; XREF OUT: 0xFFF185E6:sub_FFF185E6
  FFF1BC84  05269101          bsr.a   sub_FFF34DAA  ; XREF OUT: 0xFFF34DAA:sub_FFF34DAA
  FFF1BC88  05289501          bsr.a   sub_FFF351B0  ; XREF OUT: 0xFFF351B0:sub_FFF351B0
  FFF1BC8C  05459D01          bsr.a   sub_FFF359D1  ; XREF OUT: 0xFFF359D1:sub_FFF359D1
  FFF1BC90  05209301          bsr.a   sub_FFF34FB0  ; XREF OUT: 0xFFF34FB0:sub_FFF34FB0
  FFF1BC94  05C47402          bsr.a   sub_FFF43158  ; XREF OUT: 0xFFF43158:sub_FFF43158
  FFF1BC98  05ABC3FF          bsr.a   sub_FFF18043  ; XREF OUT: 0xFFF18043:sub_FFF18043
  FFF1BC9C  05C6C3FF          bsr.a   sub_FFF18062  ; XREF OUT: 0xFFF18062:sub_FFF18062
  FFF1BCA0  05E2C3FF          bsr.a   sub_FFF18082  ; XREF OUT: 0xFFF18082:sub_FFF18082
  FFF1BCA4  05BEC6FF          bsr.a   sub_FFF18362  ; XREF OUT: 0xFFF18362:sub_FFF18362
  FFF1BCA8  0515C7FF          bsr.a   sub_FFF183BD  ; XREF OUT: 0xFFF183BD:sub_FFF183BD
  FFF1BCAC  0527C7FF          bsr.a   sub_FFF183D3  ; XREF OUT: 0xFFF183D3:sub_FFF183D3
  FFF1BCB0  6605              mov.l   #0, r5
  FFF1BCB2  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF1BCB8  C345              mov.b   r5, [r4]
  FFF1BCBA  FB42B1D50000      mov.l   #byte_D5B1, r4  ; XREF OUT: 0x0000D5B1:byte_D5B1
  FFF1BCC0  C345              mov.b   r5, [r4]
  FFF1BCC2  FB42B2D50000      mov.l   #byte_D5B2, r4  ; XREF OUT: 0x0000D5B2:byte_D5B2
  FFF1BCC8  C345              mov.b   r5, [r4]
  FFF1BCCA  FB42B3D50000      mov.l   #byte_D5B3, r4  ; XREF OUT: 0x0000D5B3:byte_D5B3
  FFF1BCD0  C345              mov.b   r5, [r4]
  FFF1BCD2  FB52ACD50000      mov.l   #byte_D5AC, r5  ; XREF OUT: 0x0000D5AC:byte_D5AC
  FFF1BCD8  F05A              bclr    #2, [r5].b
  FFF1BCDA  F06D              bclr    #5, [r6].b
  FFF1BCDC  6601              mov.l   #0, r1
  FFF1BCDE  FB422ADA0000      mov.l   #byte_DA2A, r4  ; XREF OUT: 0x0000DA2A:byte_DA2A
  FFF1BCE4  C341              mov.b   r1, [r4]
  FFF1BCE6  0554B9FF          bsr.a   sub_FFF1763A  ; XREF OUT: 0xFFF1763A:sub_FFF1763A
  FFF1BCEA  F06B              bclr    #3, [r6].b
  FFF1BCEC  05E15A02          bsr.a   sub_FFF417CD  ; XREF OUT: 0xFFF417CD:sub_FFF417CD
  FFF1BCF0  055CE201          bsr.a   sub_FFF39F4C  ; XREF OUT: 0xFFF39F4C:sub_FFF39F4C
  FFF1BCF4  0508AB01          bsr.a   sub_FFF367FC  ; XREF OUT: 0xFFF367FC:sub_FFF367FC
  FFF1BCF8  05076602          bsr.a   sub_FFF422FF  ; XREF OUT: 0xFFF422FF:sub_FFF422FF
  FFF1BCFC  05C49AFE          bsr.a   sub_FFF057C0  ; XREF OUT: 0xFFF057C0:sub_FFF057C0
  FFF1BD00  FB52AAD50000      mov.l   #byte_D5AA, r5  ; XREF OUT: 0x0000D5AA:byte_D5AA
  FFF1BD06  F05F              bclr    #7, [r5].b
  FFF1BD08  F05D              bclr    #5, [r5].b
  FFF1BD0A  FB4229D90000      mov.l   #byte_D929, r4  ; XREF OUT: 0x0000D929:byte_D929
  FFF1BD10  F84400            mov.b   #0, [r4]
  FFF1BD13  05212C02          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF1BD17  05FB2C02          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF1BD1B  05113002          bsr.a   sub_FFF3ED2C  ; XREF OUT: 0xFFF3ED2C:sub_FFF3ED2C
  FFF1BD1F  05EBC5FF          bsr.a   sub_FFF1830A  ; XREF OUT: 0xFFF1830A:sub_FFF1830A
  FFF1BD23  0585D3FF          bsr.a   sub_FFF190A8  ; XREF OUT: 0xFFF190A8:sub_FFF190A8
  FFF1BD27  0504D5FF          bsr.a   sub_FFF1922B  ; XREF OUT: 0xFFF1922B:sub_FFF1922B
  FFF1BD2B  058FD6FF          bsr.a   sub_FFF193BA  ; XREF OUT: 0xFFF193BA:sub_FFF193BA
  FFF1BD2F  0549BBFF          bsr.a   sub_FFF17878  ; XREF OUT: 0xFFF17878:sub_FFF17878
  FFF1BD33  0502BCFF          bsr.a   sub_FFF17935  ; XREF OUT: 0xFFF17935:sub_FFF17935
  FFF1BD37  0551BDFF          bsr.a   sub_FFF17A88  ; XREF OUT: 0xFFF17A88:sub_FFF17A88
  FFF1BD3B  055BBDFF          bsr.a   loc_FFF17A96  ; XREF OUT: 0xFFF17A96:loc_FFF17A96
  FFF1BD3F  052182FF          bsr.a   sub_FFF13F60  ; XREF OUT: 0xFFF13F60:sub_FFF13F60
  FFF1BD43  05F64802          bsr.a   sub_FFF40639  ; XREF OUT: 0xFFF40639:sub_FFF40639
  FFF1BD47  0565D901          bsr.a   sub_FFF396AC  ; XREF OUT: 0xFFF396AC:sub_FFF396AC
  FFF1BD4B  059A2CFF          bsr.a   sub_FFF0E9E5  ; XREF OUT: 0xFFF0E9E5:sub_FFF0E9E5
  FFF1BD4F  053774FE          bsr.a   sub_FFF03186  ; XREF OUT: 0xFFF03186:sub_FFF03186
  FFF1BD53  05D9E6FF          bsr.a   sub_FFF1A42C  ; XREF OUT: 0xFFF1A42C:sub_FFF1A42C
  FFF1BD57  05406902          bsr.a   sub_FFF42697  ; XREF OUT: 0xFFF42697:sub_FFF42697
  FFF1BD5B  05B96802          bsr.a   sub_FFF42614  ; XREF OUT: 0xFFF42614:sub_FFF42614
  FFF1BD5F  05396C02          bsr.a   sub_FFF42998  ; XREF OUT: 0xFFF42998:sub_FFF42998
  FFF1BD63  FB5294DA0000      mov.l   #byte_DA94, r5  ; XREF OUT: 0x0000DA94:byte_DA94
  FFF1BD69  F05F              bclr    #7, [r5].b
  FFF1BD6B  05AF2502          bsr.a   loc_FFF3E31A  ; XREF OUT: 0xFFF3E31A:loc_FFF3E31A
  FFF1BD6F  05DDEE01          bsr.a   sub_FFF3AC4C  ; XREF OUT: 0xFFF3AC4C:sub_FFF3AC4C
  FFF1BD73  0585D8FF          bsr.a   sub_FFF195F8  ; XREF OUT: 0xFFF195F8:sub_FFF195F8
  FFF1BD77  0510D9FF          bsr.a   sub_FFF19687  ; XREF OUT: 0xFFF19687:sub_FFF19687
  FFF1BD7B  05C67102          bsr.a   sub_FFF42F41  ; XREF OUT: 0xFFF42F41:sub_FFF42F41
  FFF1BD7F  050DD7FF          bsr.a   sub_FFF1948C  ; XREF OUT: 0xFFF1948C:sub_FFF1948C
  FFF1BD83  05058FFE          bsr.a   sub_FFF04C88  ; XREF OUT: 0xFFF04C88:sub_FFF04C88
  FFF1BD87  05CC3402          bsr.a   sub_FFF3F253  ; XREF OUT: 0xFFF3F253:sub_FFF3F253
  FFF1BD8B  05603702          bsr.a   sub_FFF3F4EB  ; XREF OUT: 0xFFF3F4EB:sub_FFF3F4EB
  FFF1BD8F  6611              mov.l   #1, r1
  FFF1BD91  05F93402          bsr.a   sub_FFF3F28A  ; XREF OUT: 0xFFF3F28A:sub_FFF3F28A
  FFF1BD95  057C3702          bsr.a   sub_FFF3F511  ; XREF OUT: 0xFFF3F511:sub_FFF3F511
  FFF1BD99  6601              mov.l   #0, r1
  FFF1BD9B  056F8CFE          bsr.a   sub_FFF04A0A  ; XREF OUT: 0xFFF04A0A:sub_FFF04A0A
  FFF1BD9F  6601              mov.l   #0, r1
  FFF1BDA1  057B8CFE          bsr.a   sub_FFF04A1C  ; XREF OUT: 0xFFF04A1C:sub_FFF04A1C
  FFF1BDA5  FB42F4880000      mov.l   #byte_88F4, r4  ; XREF OUT: 0x000088F4:byte_88F4
  FFF1BDAB  F844FF            mov.b   #-1, [r4]
  FFF1BDAE  FB42F6880000      mov.l   #byte_88F6, r4  ; XREF OUT: 0x000088F6:byte_88F6
  FFF1BDB4  F84401            mov.b   #1, [r4]
  FFF1BDB7  6605              mov.l   #0, r5
  FFF1BDB9  FB42F7880000      mov.l   #byte_88F7, r4  ; XREF OUT: 0x000088F7:byte_88F7
  FFF1BDBF  C345              mov.b   r5, [r4]
  FFF1BDC1  FB42F8880000      mov.l   #byte_88F8, r4  ; XREF OUT: 0x000088F8:byte_88F8
  FFF1BDC7  C345              mov.b   r5, [r4]
  FFF1BDC9  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF1BDCF  C345              mov.b   r5, [r4]
  FFF1BDD1  90C5              mov.w   r5, 4[r4]
  FFF1BDD3  FB42CBB10000      mov.l   #byte_B1CB, r4  ; XREF OUT: 0x0000B1CB:byte_B1CB
  FFF1BDD9  F447              btst    #7, [r4].b
  FFF1BDDB  201D              beq.b   loc_FFF1BDF8  ; XREF OUT: 0xFFF1BDF8:loc_FFF1BDF8
  FFF1BDDD  FB32B7D50000      mov.l   #byte_D5B7, r3  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1BDE3  5835              movu.b  [r3], r5
  FFF1BDE5  6105              cmp     #0, r5
  FFF1BDE7  2011              beq.b   loc_FFF1BDF8  ; XREF OUT: 0xFFF1BDF8:loc_FFF1BDF8
  FFF1BDE9  FB3243DA0000      mov.l   #byte_DA43, r3  ; XREF OUT: 0x0000DA43:byte_DA43
loc_FFF1BDEF:
  ; XREF IN: 0xFFF1BDF4(Code_Near_Jump)
  FFF1BDEF  B5B5              movu.b  16h[r3], r5
  FFF1BDF1  755550            cmp     #50h, r5 ; 'P'
  FFF1BDF4  23FB              bltu.b  loc_FFF1BDEF  ; XREF OUT: 0xFFF1BDEF:loc_FFF1BDEF
  FFF1BDF6  F04F              bclr    #7, [r4].b
loc_FFF1BDF8:
  ; XREF IN: 0xFFF1BDDB(Code_Near_Jump), 0xFFF1BDE7(Code_Near_Jump)
  FFF1BDF8  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1BDFE  5845              movu.b  [r4], r5
  FFF1BE00  7635E600          or      #0E6h, r5
  FFF1BE04  C345              mov.b   r5, [r4]
  FFF1BE06  052EDBFF          bsr.a   sub_FFF19934  ; XREF OUT: 0xFFF19934:sub_FFF19934
  FFF1BE0A  05639F01          bsr.a   sub_FFF35D6D  ; XREF OUT: 0xFFF35D6D:sub_FFF35D6D
  FFF1BE0E  058168FF          bsr.a   sub_FFF1268F  ; XREF OUT: 0xFFF1268F:sub_FFF1268F
  FFF1BE12  051BC5FF          bsr.a   sub_FFF1832D  ; XREF OUT: 0xFFF1832D:sub_FFF1832D
  FFF1BE16  6611              mov.l   #1, r1
  FFF1BE18  058DA501          bsr.a   sub_FFF363A5  ; XREF OUT: 0xFFF363A5:sub_FFF363A5
  FFF1BE1C  05872002          bsr.a   sub_FFF3DEA3  ; XREF OUT: 0xFFF3DEA3:sub_FFF3DEA3
  FFF1BE20  754164            mov.l   #64h, r1 ; 'd'
  FFF1BE23  057F66FE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF1BE27  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1BE2D  F045              bset    #5, [r4].b
  FFF1BE2F  FB72ABD50000      mov.l   #byte_D5AB, r7  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1BE35  FB6280B90000      mov.l   #byte_B980, r6  ; XREF OUT: 0x0000B980:byte_B980
loc_FFF1BE3B:
  ; XREF IN: 0xFFF1BE41(Code_Near_Jump), 0xFFF1BE45(Code_Near_Jump)
  FFF1BE3B  05C08800          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF1BE3F  F464              btst    #4, [r6].b
  FFF1BE41  21FA              bne.b   loc_FFF1BE3B  ; XREF OUT: 0xFFF1BE3B:loc_FFF1BE3B
  FFF1BE43  F470              btst    #0, [r7].b
  FFF1BE45  21F6              bne.b   loc_FFF1BE3B  ; XREF OUT: 0xFFF1BE3B:loc_FFF1BE3B
  FFF1BE47  05A9D2FF          bsr.a   sub_FFF190F0  ; XREF OUT: 0xFFF190F0:sub_FFF190F0
  FFF1BE4B  0595D5FF          bsr.a   sub_FFF193E0  ; XREF OUT: 0xFFF193E0:sub_FFF193E0
  FFF1BE4F  0525CCFF          bsr.a   sub_FFF18A74  ; XREF OUT: 0xFFF18A74:sub_FFF18A74
  FFF1BE53  6605              mov.l   #0, r5
  FFF1BE55  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF1BE5B  C345              mov.b   r5, [r4]
  FFF1BE5D  FB42E7DA0000      mov.l   #byte_DAE7, r4  ; XREF OUT: 0x0000DAE7:byte_DAE7
  FFF1BE63  C345              mov.b   r5, [r4]
  FFF1BE65  FB42E8DA0000      mov.l   #byte_DAE8, r4  ; XREF OUT: 0x0000DAE8:byte_DAE8
  FFF1BE6B  C345              mov.b   r5, [r4]
  FFF1BE6D  FB5E09C008        mov.l   #byte_8C009, r5  ; XREF OUT: 0x0008C009:byte_8C009
  FFF1BE72  F15620            bset    #6, 20h[r5].b
  FFF1BE75  05ACDD05          bsr.a   sub_FFF79C21  ; XREF OUT: 0xFFF79C21:sub_FFF79C21
  FFF1BE79  05045805          bsr.a   sub_FFF7167D  ; XREF OUT: 0xFFF7167D:sub_FFF7167D
  FFF1BE7D  0513AC05          bsr.a   sub_FFF76A90  ; XREF OUT: 0xFFF76A90:sub_FFF76A90
  FFF1BE81  05D83B04          bsr.a   sub_FFF5FA59  ; XREF OUT: 0xFFF5FA59:sub_FFF5FA59
  FFF1BE85  05073904          bsr.a   sub_FFF5F78C  ; XREF OUT: 0xFFF5F78C:sub_FFF5F78C
  FFF1BE89  057C8B04          bsr.a   sub_FFF64A05  ; XREF OUT: 0xFFF64A05:sub_FFF64A05
  FFF1BE8D  05BF2505          bsr.a   sub_FFF6E44C  ; XREF OUT: 0xFFF6E44C:sub_FFF6E44C
  FFF1BE91  FB6206D90000      mov.l   #byte_D906, r6  ; XREF OUT: 0x0000D906:byte_D906
  FFF1BE97  F466              btst    #6, [r6].b
  FFF1BE99  FCDB12            scgeu.l r1
  FFF1BE9C  059C8E04          bsr.a   sub_FFF64D38  ; XREF OUT: 0xFFF64D38:sub_FFF64D38
  FFF1BEA0  05E5CD04          bsr.a   sub_FFF68C85  ; XREF OUT: 0xFFF68C85:sub_FFF68C85
  FFF1BEA4  0534C904          bsr.a   sub_FFF687D8  ; XREF OUT: 0xFFF687D8:sub_FFF687D8
  FFF1BEA8  05A51D03          bsr.a   sub_FFF4DC4D  ; XREF OUT: 0xFFF4DC4D:sub_FFF4DC4D
  FFF1BEAC  05FD8F00          bsr.a   sub_FFF24EA9  ; XREF OUT: 0xFFF24EA9:sub_FFF24EA9
  FFF1BEB0  FB82B8D50000      mov.l   #byte_D5B8, r8  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF1BEB6  5885              movu.b  [r8], r5
  FFF1BEB8  6105              cmp     #0, r5
  FFF1BEBA  3BDC00            bne.w   loc_FFF1BF96  ; XREF OUT: 0xFFF1BF96:loc_FFF1BF96
  FFF1BEBD  F467              btst    #7, [r6].b
  FFF1BEBF  3BD700            bne.w   loc_FFF1BF96  ; XREF OUT: 0xFFF1BF96:loc_FFF1BF96
  FFF1BEC2  F466              btst    #6, [r6].b
  FFF1BEC4  3BD200            bne.w   loc_FFF1BF96  ; XREF OUT: 0xFFF1BF96:loc_FFF1BF96
  FFF1BEC7  FB42F7AA0000      mov.l   #byte_AAF7, r4  ; XREF OUT: 0x0000AAF7:byte_AAF7
  FFF1BECD  5845              movu.b  [r4], r5
  FFF1BECF  6105              cmp     #0, r5
  FFF1BED1  3BC500            bne.w   loc_FFF1BF96  ; XREF OUT: 0xFFF1BF96:loc_FFF1BF96
  FFF1BED4  B105              movu.b  8+var_4[sp], r5
  FFF1BED6  6105              cmp     #0, r5
  FFF1BED8  3BBE00            bne.w   loc_FFF1BF96  ; XREF OUT: 0xFFF1BF96:loc_FFF1BF96
  FFF1BEDB  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1BEE1  5845              movu.b  [r4], r5
  FFF1BEE3  6115              cmp     #1, r5
  FFF1BEE5  1E                bne.s   loc_FFF1BEEB  ; XREF OUT: 0xFFF1BEEB:loc_FFF1BEEB
  FFF1BEE6  6611              mov.l   #1, r1
  FFF1BEE8  389900            bra.w   loc_FFF1BF81  ; XREF OUT: 0xFFF1BF81:loc_FFF1BF81
loc_FFF1BEEB:
  ; XREF IN: 0xFFF1BEE5(Code_Near_Jump)
  FFF1BEEB  6105              cmp     #0, r5
  FFF1BEED  3B9900            bne.w   loc_FFF1BF86  ; XREF OUT: 0xFFF1BF86:loc_FFF1BF86
  FFF1BEF0  FB42F2AA0000      mov.l   #byte_AAF2, r4  ; XREF OUT: 0x0000AAF2:byte_AAF2
  FFF1BEF6  5845              movu.b  [r4], r5
  FFF1BEF8  6105              cmp     #0, r5
  FFF1BEFA  200E              beq.b   loc_FFF1BF08  ; XREF OUT: 0xFFF1BF08:loc_FFF1BF08
  FFF1BEFC  5805              movu.b  8+var_8[sp], r5
  FFF1BEFE  6105              cmp     #0, r5
  FFF1BF00  3B8600            bne.w   loc_FFF1BF86  ; XREF OUT: 0xFFF1BF86:loc_FFF1BF86
  FFF1BF03  6631              mov.l   #3, r1
  FFF1BF05  387C00            bra.w   loc_FFF1BF81  ; XREF OUT: 0xFFF1BF81:loc_FFF1BF81
loc_FFF1BF08:
  ; XREF IN: 0xFFF1BEFA(Code_Near_Jump)
  FFF1BF08  FB42F3AA0000      mov.l   #byte_AAF3, r4  ; XREF OUT: 0x0000AAF3:byte_AAF3
  FFF1BF0E  5845              movu.b  [r4], r5
  FFF1BF10  6105              cmp     #0, r5
  FFF1BF12  200C              beq.b   loc_FFF1BF1E  ; XREF OUT: 0xFFF1BF1E:loc_FFF1BF1E
  FFF1BF14  5805              movu.b  8+var_8[sp], r5
  FFF1BF16  6105              cmp     #0, r5
  FFF1BF18  216E              bne.b   loc_FFF1BF86  ; XREF OUT: 0xFFF1BF86:loc_FFF1BF86
  FFF1BF1A  6641              mov.l   #4, r1
  FFF1BF1C  2E65              bra.b   loc_FFF1BF81  ; XREF OUT: 0xFFF1BF81:loc_FFF1BF81
loc_FFF1BF1E:
  ; XREF IN: 0xFFF1BF12(Code_Near_Jump)
  FFF1BF1E  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1BF24  F55301            btst    #3, 1[r5].b
  FFF1BF27  15                beq.s   loc_FFF1BF2C  ; XREF OUT: 0xFFF1BF2C:loc_FFF1BF2C
  FFF1BF28  6661              mov.l   #6, r1
  FFF1BF2A  2E57              bra.b   loc_FFF1BF81  ; XREF OUT: 0xFFF1BF81:loc_FFF1BF81
loc_FFF1BF2C:
  ; XREF IN: 0xFFF1BF27(Code_Near_Jump)
  FFF1BF2C  FB42F4AA0000      mov.l   #byte_AAF4, r4  ; XREF OUT: 0x0000AAF4:byte_AAF4
  FFF1BF32  5845              movu.b  [r4], r5
  FFF1BF34  6105              cmp     #0, r5
  FFF1BF36  15                beq.s   loc_FFF1BF3B  ; XREF OUT: 0xFFF1BF3B:loc_FFF1BF3B
  FFF1BF37  6671              mov.l   #7, r1
  FFF1BF39  2E48              bra.b   loc_FFF1BF81  ; XREF OUT: 0xFFF1BF81:loc_FFF1BF81
loc_FFF1BF3B:
  ; XREF IN: 0xFFF1BF36(Code_Near_Jump)
  FFF1BF3B  FB42F5AA0000      mov.l   #byte_AAF5, r4  ; XREF OUT: 0x0000AAF5:byte_AAF5
  FFF1BF41  5845              movu.b  [r4], r5
  FFF1BF43  6105              cmp     #0, r5
  FFF1BF45  15                beq.s   loc_FFF1BF4A  ; XREF OUT: 0xFFF1BF4A:loc_FFF1BF4A
  FFF1BF46  66D1              mov.l   #0Dh, r1
  FFF1BF48  2E39              bra.b   loc_FFF1BF81  ; XREF OUT: 0xFFF1BF81:loc_FFF1BF81
loc_FFF1BF4A:
  ; XREF IN: 0xFFF1BF45(Code_Near_Jump)
  FFF1BF4A  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF1BF50  F451              btst    #1, [r5].b
  FFF1BF52  15                beq.s   loc_FFF1BF57  ; XREF OUT: 0xFFF1BF57:loc_FFF1BF57
  FFF1BF53  66C1              mov.l   #0Ch, r1
  FFF1BF55  2E2C              bra.b   loc_FFF1BF81  ; XREF OUT: 0xFFF1BF81:loc_FFF1BF81
loc_FFF1BF57:
  ; XREF IN: 0xFFF1BF52(Code_Near_Jump)
  FFF1BF57  F452              btst    #2, [r5].b
  FFF1BF59  15                beq.s   loc_FFF1BF5E  ; XREF OUT: 0xFFF1BF5E:loc_FFF1BF5E
  FFF1BF5A  66B1              mov.l   #0Bh, r1
  FFF1BF5C  2E25              bra.b   loc_FFF1BF81  ; XREF OUT: 0xFFF1BF81:loc_FFF1BF81
loc_FFF1BF5E:
  ; XREF IN: 0xFFF1BF59(Code_Near_Jump)
  FFF1BF5E  F453              btst    #3, [r5].b
  FFF1BF60  15                beq.s   loc_FFF1BF65  ; XREF OUT: 0xFFF1BF65:loc_FFF1BF65
  FFF1BF61  66A1              mov.l   #0Ah, r1
  FFF1BF63  2E1E              bra.b   loc_FFF1BF81  ; XREF OUT: 0xFFF1BF81:loc_FFF1BF81
loc_FFF1BF65:
  ; XREF IN: 0xFFF1BF60(Code_Near_Jump)
  FFF1BF65  FB42F6AA0000      mov.l   #byte_AAF6, r4  ; XREF OUT: 0x0000AAF6:byte_AAF6
  FFF1BF6B  5845              movu.b  [r4], r5
  FFF1BF6D  6105              cmp     #0, r5
  FFF1BF6F  15                beq.s   loc_FFF1BF74  ; XREF OUT: 0xFFF1BF74:loc_FFF1BF74
  FFF1BF70  6691              mov.l   #9, r1
  FFF1BF72  2E0F              bra.b   loc_FFF1BF81  ; XREF OUT: 0xFFF1BF81:loc_FFF1BF81
loc_FFF1BF74:
  ; XREF IN: 0xFFF1BF6F(Code_Near_Jump)
  FFF1BF74  FB4233C30000      mov.l   #byte_C333, r4  ; XREF OUT: 0x0000C333:byte_C333
  FFF1BF7A  5845              movu.b  [r4], r5
  FFF1BF7C  6105              cmp     #0, r5
  FFF1BF7E  10                beq.s   loc_FFF1BF86  ; XREF OUT: 0xFFF1BF86:loc_FFF1BF86
  FFF1BF7F  6621              mov.l   #2, r1
loc_FFF1BF81:
  ; XREF IN: 0xFFF1BEE8(Code_Near_Jump), 0xFFF1BF05(Code_Near_Jump), 0xFFF1BF1C(Code_Near_Jump), 0xFFF1BF2A(Code_Near_Jump), 0xFFF1BF39(Code_Near_Jump), 0xFFF1BF48(Code_Near_Jump), 0xFFF1BF55(Code_Near_Jump), 0xFFF1BF5C(Code_Near_Jump), ... (+2)
  FFF1BF81  39F401            bsr.w   sub_FFF1C175  ; XREF OUT: 0xFFF1C175:sub_FFF1C175
  FFF1BF84  2E12              bra.b   loc_FFF1BF96  ; XREF OUT: 0xFFF1BF96:loc_FFF1BF96
loc_FFF1BF86:
  ; XREF IN: 0xFFF1BEED(Code_Near_Jump), 0xFFF1BF00(Code_Near_Jump), 0xFFF1BF18(Code_Near_Jump), 0xFFF1BF7E(Code_Near_Jump)
  FFF1BF86  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF1BF8C  F84400            mov.b   #0, [r4]
loc_FFF1BF8F:
  ; XREF IN: 0xFFF1BF94(Code_Near_Jump)
  FFF1BF8F  5845              movu.b  [r4], r5
  FFF1BF91  755525            cmp     #25h, r5 ; '%'
  FFF1BF94  29FB              blt.b   loc_FFF1BF8F  ; XREF OUT: 0xFFF1BF8F:loc_FFF1BF8F
loc_FFF1BF96:
  ; XREF IN: 0xFFF1BEBA(Code_Near_Jump), 0xFFF1BEBF(Code_Near_Jump), 0xFFF1BEC4(Code_Near_Jump), 0xFFF1BED1(Code_Near_Jump), 0xFFF1BED8(Code_Near_Jump), 0xFFF1BF84(Code_Near_Jump)
  FFF1BF96  05102603          bsr.a   sub_FFF4E5A6  ; XREF OUT: 0xFFF4E5A6:sub_FFF4E5A6
  FFF1BF9A  052EBD03          bsr.a   sub_FFF57CC8  ; XREF OUT: 0xFFF57CC8:sub_FFF57CC8
  FFF1BF9E  05B7F400          bsr.a   sub_FFF2B455  ; XREF OUT: 0xFFF2B455:sub_FFF2B455
  FFF1BFA2  05838503          bsr.a   sub_FFF54525  ; XREF OUT: 0xFFF54525:sub_FFF54525
  FFF1BFA6  054B9D03          bsr.a   sub_FFF55CF1  ; XREF OUT: 0xFFF55CF1:sub_FFF55CF1
  FFF1BFAA  05978503          bsr.a   sub_FFF54541  ; XREF OUT: 0xFFF54541:sub_FFF54541
  FFF1BFAE  05724303          bsr.a   sub_FFF50320  ; XREF OUT: 0xFFF50320:sub_FFF50320
  FFF1BFB2  05653603          bsr.a   sub_FFF4F617  ; XREF OUT: 0xFFF4F617:sub_FFF4F617
  FFF1BFB6  05150704          bsr.a   sub_FFF5C6CB  ; XREF OUT: 0xFFF5C6CB:sub_FFF5C6CB
  FFF1BFBA  FB4233C30000      mov.l   #byte_C333, r4  ; XREF OUT: 0x0000C333:byte_C333
  FFF1BFC0  B441              movu.b  10h[r4], r1
  FFF1BFC2  0500DD03          bsr.a   sub_FFF59CC2  ; XREF OUT: 0xFFF59CC2:sub_FFF59CC2
  FFF1BFC6  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1BFCC  B254              movu.b  8[r5], r4
  FFF1BFCE  FB3214D60000      mov.l   #byte_D614, r3  ; XREF OUT: 0x0000D614:byte_D614
  FFF1BFD4  64F4              and     #0Fh, r4
  FFF1BFD6  C334              mov.b   r4, [r3]
  FFF1BFD8  F55707            btst    #7, 7[r5].b
  FFF1BFDB  FCDB52            scgeu.l r5
  FFF1BFDE  FB4215D60000      mov.l   #byte_D615, r4  ; XREF OUT: 0x0000D615:byte_D615
  FFF1BFE4  C345              mov.b   r5, [r4]
  FFF1BFE6  05A52503          bsr.a   sub_FFF4E58B  ; XREF OUT: 0xFFF4E58B:sub_FFF4E58B
  FFF1BFEA  F466              btst    #6, [r6].b
  FFF1BFEC  FCDB12            scgeu.l r1
  FFF1BFEF  05AF0002          bsr.a   sub_FFF3C09E  ; XREF OUT: 0xFFF3C09E:sub_FFF3C09E
  FFF1BFF3  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1BFF9  B959              movu.w  0Ah[r5], r1
  FFF1BFFB  6602              mov.l   #0, r2
  FFF1BFFD  053E0102          bsr.a   loc_FFF3C13B  ; XREF OUT: 0xFFF3C13B:loc_FFF3C13B
  FFF1C001  054AC700          bsr.a   sub_FFF2874B  ; XREF OUT: 0xFFF2874B:sub_FFF2874B
  FFF1C005  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1C00B  B959              movu.w  0Ah[r5], r1
  FFF1C00D  05ADC700          bsr.a   sub_FFF287BA  ; XREF OUT: 0xFFF287BA:sub_FFF287BA
  FFF1C011  F466              btst    #6, [r6].b
  FFF1C013  19                bne.s   loc_FFF1C01C  ; XREF OUT: 0xFFF1C01C:loc_FFF1C01C
  FFF1C014  057E0402          bsr.a   sub_FFF3C492  ; XREF OUT: 0xFFF3C492:sub_FFF3C492
  FFF1C018  0584AE01          bsr.a   sub_FFF36E9C  ; XREF OUT: 0xFFF36E9C:sub_FFF36E9C
loc_FFF1C01C:
  ; XREF IN: 0xFFF1C013(Code_Near_Jump)
  FFF1C01C  056874FE          bsr.a   sub_FFF03484  ; XREF OUT: 0xFFF03484:sub_FFF03484
  FFF1C020  F074              bset    #4, [r7].b
  FFF1C022  05C18F00          bsr.a   sub_FFF24FE3  ; XREF OUT: 0xFFF24FE3:sub_FFF24FE3
  FFF1C026  66A1              mov.l   #0Ah, r1
  FFF1C028  05DAD5FF          bsr.a   sub_FFF19602  ; XREF OUT: 0xFFF19602:sub_FFF19602
  FFF1C02C  056A8400          bsr.a   sub_FFF24496  ; XREF OUT: 0xFFF24496:sub_FFF24496
  FFF1C030  392C07            bsr.w   sub_FFF1C75C  ; XREF OUT: 0xFFF1C75C:sub_FFF1C75C
  FFF1C033  05AA70FE          bsr.a   sub_FFF030DD  ; XREF OUT: 0xFFF030DD:sub_FFF030DD
  FFF1C037  05148B01          bsr.a   sub_FFF34B4B  ; XREF OUT: 0xFFF34B4B:sub_FFF34B4B
  FFF1C03B  054233FF          bsr.a   sub_FFF0F37D  ; XREF OUT: 0xFFF0F37D:sub_FFF0F37D
  FFF1C03F  05A633FF          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF1C043  FB42F7AA0000      mov.l   #byte_AAF7, r4  ; XREF OUT: 0x0000AAF7:byte_AAF7
  FFF1C049  5845              movu.b  [r4], r5
  FFF1C04B  6105              cmp     #0, r5
  FFF1C04D  1F                bne.s   loc_FFF1C054  ; XREF OUT: 0xFFF1C054:loc_FFF1C054
  FFF1C04E  B105              movu.b  8+var_4[sp], r5
  FFF1C050  6105              cmp     #0, r5
  FFF1C052  2022              beq.b   loc_FFF1C074  ; XREF OUT: 0xFFF1C074:loc_FFF1C074
loc_FFF1C054:
  ; XREF IN: 0xFFF1C04D(Code_Near_Jump)
  FFF1C054  05889DFE          bsr.a   sub_FFF05DDC  ; XREF OUT: 0xFFF05DDC:sub_FFF05DDC
  FFF1C058  056DA7FE          bsr.a   sub_FFF067C5  ; XREF OUT: 0xFFF067C5:sub_FFF067C5
  FFF1C05C  6111              cmp     #1, r1
  FFF1C05E  1E                bne.s   loc_FFF1C064  ; XREF OUT: 0xFFF1C064:loc_FFF1C064
  FFF1C05F  F88406            mov.b   #6, [r8]
  FFF1C062  2E12              bra.b   loc_FFF1C074  ; XREF OUT: 0xFFF1C074:loc_FFF1C074
loc_FFF1C064:
  ; XREF IN: 0xFFF1C05E(Code_Near_Jump)
  FFF1C064  6101              cmp     #0, r1
  FFF1C066  1D                bne.s   loc_FFF1C06B  ; XREF OUT: 0xFFF1C06B:loc_FFF1C06B
  FFF1C067  F88407            mov.b   #7, [r8]
  FFF1C06A  0A                bra.s   loc_FFF1C074  ; XREF OUT: 0xFFF1C074:loc_FFF1C074
loc_FFF1C06B:
  ; XREF IN: 0xFFF1C066(Code_Near_Jump)
  FFF1C06B  FB42B9D50000      mov.l   #byte_D5B9, r4  ; XREF OUT: 0x0000D5B9:byte_D5B9
  FFF1C071  F84401            mov.b   #1, [r4]
loc_FFF1C074:
  ; XREF IN: 0xFFF1C052(Code_Near_Jump), 0xFFF1C062(Code_Near_Jump), 0xFFF1C06A(Code_Near_Jump)
  FFF1C074  6605              mov.l   #0, r5
  FFF1C076  FB4289AF0000      mov.l   #byte_AF89, r4  ; XREF OUT: 0x0000AF89:byte_AF89
  FFF1C07C  C345              mov.b   r5, [r4]
  FFF1C07E  FB42BAD50000      mov.l   #byte_D5BA, r4  ; XREF OUT: 0x0000D5BA:byte_D5BA
  FFF1C084  C345              mov.b   r5, [r4]
  FFF1C086  FB42F9AA0000      mov.l   #byte_AAF9, r4  ; XREF OUT: 0x0000AAF9:byte_AAF9
  FFF1C08C  C345              mov.b   r5, [r4]
  FFF1C08E  5885              movu.b  [r8], r5
  FFF1C090  6165              cmp     #6, r5
  FFF1C092  17                beq.s   loc_FFF1C099  ; XREF OUT: 0xFFF1C099:loc_FFF1C099
  FFF1C093  6175              cmp     #7, r5
  FFF1C095  14                beq.s   loc_FFF1C099  ; XREF OUT: 0xFFF1C099:loc_FFF1C099
  FFF1C096  F88400            mov.b   #0, [r8]
loc_FFF1C099:
  ; XREF IN: 0xFFF1C092(Code_Near_Jump), 0xFFF1C095(Code_Near_Jump)
  FFF1C099  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF1C09F  3CD800            mov.b   #0, 18h[r5]
  FFF1C0A2  3F6805            rtsd    #14h, r6-r8
