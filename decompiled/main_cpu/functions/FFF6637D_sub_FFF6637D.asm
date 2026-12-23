; ============================================================================
; Function: sub_FFF6637D
; Address:  0xFFF6637D - 0xFFF665AA (size=557 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64E15 (sub_FFF64DFE) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF6631E (sub_FFF6631E) [Code_Near_Call]
;   -> 0xFFF659B1 (sub_FFF659B1) [Code_Near_Call]
;   -> 0xFFF68CB4 (sub_FFF68CB4) [Code_Near_Call]
;   -> 0xFFF3C35B (sub_FFF3C35B) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF662DF (sub_FFF662DF) [Code_Near_Call]
;   -> 0xFFF1391E (sub_FFF1391E) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF66250 (sub_FFF66250) [Code_Near_Call]
; ============================================================================

sub_FFF6637D:
  ; XREF IN: 0xFFF64E15(Code_Near_Call)
  FFF6637D  6E68              pushm   r6-r8
  FFF6637F  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF66385  5A342F01          movu.b  12Fh[r3], r4
  FFF66389  FB62D51A0100      mov.l   #byte_11AD5, r6  ; XREF OUT: 0x00011AD5:byte_11AD5
  FFF6638F  5865              movu.b  [r6], r5
  FFF66391  6114              cmp     #1, r4
  FFF66393  3B0E02            bne.w   loc_FFF665A1  ; XREF OUT: 0xFFF665A1:loc_FFF665A1
  FFF66396  FB32E6DA0000      mov.l   #byte_DAE6, r3  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF6639C  5834              movu.b  [r3], r4
  FFF6639E  6104              cmp     #0, r4
  FFF663A0  3B0102            bne.w   loc_FFF665A1  ; XREF OUT: 0xFFF665A1:loc_FFF665A1
  FFF663A3  FB32D41A0100      mov.l   #byte_11AD4, r3  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF663A9  5834              movu.b  [r3], r4
  FFF663AB  6104              cmp     #0, r4
  FFF663AD  3B8900            bne.w   loc_FFF66436  ; XREF OUT: 0xFFF66436:loc_FFF66436
  FFF663B0  6125              cmp     #2, r5
  FFF663B2  3A8400            beq.w   loc_FFF66436  ; XREF OUT: 0xFFF66436:loc_FFF66436
  FFF663B5  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF663BB  F454              btst    #4, [r5].b
  FFF663BD  2079              beq.b   loc_FFF66436  ; XREF OUT: 0xFFF66436:loc_FFF66436
  FFF663BF  395FFF            bsr.w   sub_FFF6631E  ; XREF OUT: 0xFFF6631E:sub_FFF6631E
  FFF663C2  6111              cmp     #1, r1
  FFF663C4  2172              bne.b   loc_FFF66436  ; XREF OUT: 0xFFF66436:loc_FFF66436
  FFF663C6  FB421E1C0100      mov.l   #byte_11C1E, r4  ; XREF OUT: 0x00011C1E:byte_11C1E
  FFF663CC  5845              movu.b  [r4], r5
  FFF663CE  6105              cmp     #0, r5
  FFF663D0  2166              bne.b   loc_FFF66436  ; XREF OUT: 0xFFF66436:loc_FFF66436
  FFF663D2  6611              mov.l   #1, r1
  FFF663D4  05DDF5FF          bsr.a   sub_FFF659B1  ; XREF OUT: 0xFFF659B1:sub_FFF659B1
  FFF663D8  6101              cmp     #0, r1
  FFF663DA  215C              bne.b   loc_FFF66436  ; XREF OUT: 0xFFF66436:loc_FFF66436
  FFF663DC  6651              mov.l   #5, r1
  FFF663DE  05D3F5FF          bsr.a   sub_FFF659B1  ; XREF OUT: 0xFFF659B1:sub_FFF659B1
  FFF663E2  6101              cmp     #0, r1
  FFF663E4  2152              bne.b   loc_FFF66436  ; XREF OUT: 0xFFF66436:loc_FFF66436
  FFF663E6  6691              mov.l   #9, r1
  FFF663E8  05C9F5FF          bsr.a   sub_FFF659B1  ; XREF OUT: 0xFFF659B1:sub_FFF659B1
  FFF663EC  6101              cmp     #0, r1
  FFF663EE  2148              bne.b   loc_FFF66436  ; XREF OUT: 0xFFF66436:loc_FFF66436
  FFF663F0  05C42800          bsr.a   sub_FFF68CB4  ; XREF OUT: 0xFFF68CB4:sub_FFF68CB4
  FFF663F4  6101              cmp     #0, r1
  FFF663F6  2140              bne.b   loc_FFF66436  ; XREF OUT: 0xFFF66436:loc_FFF66436
  FFF663F8  754172            mov.l   #72h, r1 ; 'r'
  FFF663FB  05605FFD          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF663FF  6101              cmp     #0, r1
  FFF66401  2135              bne.b   loc_FFF66436  ; XREF OUT: 0xFFF66436:loc_FFF66436
  FFF66403  754173            mov.l   #73h, r1 ; 's'
  FFF66406  05555FFD          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF6640A  6101              cmp     #0, r1
  FFF6640C  212A              bne.b   loc_FFF66436  ; XREF OUT: 0xFFF66436:loc_FFF66436
  FFF6640E  FB3277DA0000      mov.l   #byte_DA77, r3  ; XREF OUT: 0x0000DA77:byte_DA77
  FFF66414  FB5208370000      mov.l   #byte_3708, r5  ; XREF OUT: 0x00003708:byte_3708
  FFF6641A  FB22311C0100      mov.l   #byte_11C31, r2  ; XREF OUT: 0x00011C31:byte_11C31
  FFF66420  F83464            mov.b   #64h, [r3] ; 'd'
  FFF66423  3D5300            mov.w   #0, 6[r5]
  FFF66426  F82401            mov.b   #1, [r2]
  FFF66429  FB22361C0100      mov.l   #byte_11C36, r2  ; XREF OUT: 0x00011C36:byte_11C36
  FFF6642F  F824FF            mov.b   #-1, [r2]
  FFF66432  F86402            mov.b   #2, [r6]
  FFF66435  0F                bra.s   loc_FFF6643C  ; XREF OUT: 0xFFF6643C:loc_FFF6643C
loc_FFF66436:
  ; XREF IN: 0xFFF663AD(Code_Near_Jump), 0xFFF663B2(Code_Near_Jump), 0xFFF663BD(Code_Near_Jump), 0xFFF663C4(Code_Near_Jump), 0xFFF663D0(Code_Near_Jump), 0xFFF663DA(Code_Near_Jump), 0xFFF663E4(Code_Near_Jump), 0xFFF663EE(Code_Near_Jump), ... (+3)
  FFF66436  5865              movu.b  [r6], r5
  FFF66438  6125              cmp     #2, r5
  FFF6643A  2132              bne.b   loc_FFF6646C  ; XREF OUT: 0xFFF6646C:loc_FFF6646C
loc_FFF6643C:
  ; XREF IN: 0xFFF66435(Code_Near_Jump)
  FFF6643C  66E1              mov.l   #0Eh, r1
  FFF6643E  05824F00          bsr.a   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF66442  6101              cmp     #0, r1
  FFF66444  2128              bne.b   loc_FFF6646C  ; XREF OUT: 0xFFF6646C:loc_FFF6646C
  FFF66446  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF6644C  FB3208210000      mov.l   #byte_2108, r3  ; XREF OUT: 0x00002108:byte_2108
  FFF66452  E043              mov.l   [r4], [r3]
  FFF66454  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF6645A  B245              movu.b  8[r4], r5
  FFF6645C  FB42371C0100      mov.l   #byte_11C37, r4  ; XREF OUT: 0x00011C37:byte_11C37
  FFF66462  64F5              and     #0Fh, r5
  FFF66464  C345              mov.b   r5, [r4]
  FFF66466  3979FE            bsr.w   sub_FFF662DF  ; XREF OUT: 0xFFF662DF:sub_FFF662DF
  FFF66469  F86401            mov.b   #1, [r6]
loc_FFF6646C:
  ; XREF IN: 0xFFF6643A(Code_Near_Jump), 0xFFF66444(Code_Near_Jump)
  FFF6646C  5865              movu.b  [r6], r5
  FFF6646E  6105              cmp     #0, r5
  FFF66470  3A3701            beq.w   loc_FFF665A7  ; XREF OUT: 0xFFF665A7:loc_FFF665A7
  FFF66473  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF66479  F454              btst    #4, [r5].b
  FFF6647B  2052              beq.b   loc_FFF664CD  ; XREF OUT: 0xFFF664CD:loc_FFF664CD
  FFF6647D  FB22311C0100      mov.l   #byte_11C31, r2  ; XREF OUT: 0x00011C31:byte_11C31
  FFF66483  5825              movu.b  [r2], r5
  FFF66485  6105              cmp     #0, r5
  FFF66487  18                bne.s   loc_FFF6648F  ; XREF OUT: 0xFFF6648F:loc_FFF6648F
  FFF66488  3996FE            bsr.w   sub_FFF6631E  ; XREF OUT: 0xFFF6631E:sub_FFF6631E
  FFF6648B  6111              cmp     #1, r1
  FFF6648D  2140              bne.b   loc_FFF664CD  ; XREF OUT: 0xFFF664CD:loc_FFF664CD
loc_FFF6648F:
  ; XREF IN: 0xFFF66487(Code_Near_Jump)
  FFF6648F  FB3277DA0000      mov.l   #byte_DA77, r3  ; XREF OUT: 0x0000DA77:byte_DA77
  FFF66495  F83464            mov.b   #64h, [r3] ; 'd'
  FFF66498  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF6649E  FB3208210000      mov.l   #byte_2108, r3  ; XREF OUT: 0x00002108:byte_2108
  FFF664A4  E043              mov.l   [r4], [r3]
  FFF664A6  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF664AC  B245              movu.b  8[r4], r5
  FFF664AE  FB42371C0100      mov.l   #byte_11C37, r4  ; XREF OUT: 0x00011C37:byte_11C37
  FFF664B4  64F5              and     #0Fh, r5
  FFF664B6  C345              mov.b   r5, [r4]
  FFF664B8  FB5208370000      mov.l   #byte_3708, r5  ; XREF OUT: 0x00003708:byte_3708
  FFF664BE  FB22311C0100      mov.l   #byte_11C31, r2  ; XREF OUT: 0x00011C31:byte_11C31
  FFF664C4  3D5300            mov.w   #0, 6[r5]
  FFF664C7  F82401            mov.b   #1, [r2]
  FFF664CA  3F6803            rtsd    #0Ch, r6-r8
loc_FFF664CD:
  ; XREF IN: 0xFFF6647B(Code_Near_Jump), 0xFFF6648D(Code_Near_Jump)
  FFF664CD  0551D4FA          bsr.a   sub_FFF1391E  ; XREF OUT: 0xFFF1391E:sub_FFF1391E
  FFF664D1  EF16              mov.l   r1, r6
  FFF664D3  050309FD          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF664D7  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF664DD  FB3208210000      mov.l   #byte_2108, r3  ; XREF OUT: 0x00002108:byte_2108
  FFF664E3  EC45              mov.l   [r4], r5
  FFF664E5  EC34              mov.l   [r3], r4
  FFF664E7  6608              mov.l   #0, r8
  FFF664E9  EF17              mov.l   r1, r7
  FFF664EB  FF0354            sub     r5, r4, r3
  FFF664EE  4754              cmp     r5, r4
  FFF664F0  2505              bleu.b  loc_FFF664F5  ; XREF OUT: 0xFFF664F5:loc_FFF664F5
  FFF664F2  EF34              mov.l   r3, r4
  FFF664F4  0C                bra.s   loc_FFF664F8  ; XREF OUT: 0xFFF664F8:loc_FFF664F8
loc_FFF664F5:
  ; XREF IN: 0xFFF664F0(Code_Near_Jump)
  FFF664F5  FC0734            neg     r3, r4
loc_FFF664F8:
  ; XREF IN: 0xFFF664F4(Code_Near_Jump)
  FFF664F8  FB22361C0100      mov.l   #byte_11C36, r2  ; XREF OUT: 0x00011C36:byte_11C36
  FFF664FE  5825              movu.b  [r2], r5
  FFF66500  7555FF            cmp     #-1, r5
  FFF66503  2010              beq.b   loc_FFF66513  ; XREF OUT: 0xFFF66513:loc_FFF66513
  FFF66505  6105              cmp     #0, r5
  FFF66507  14                beq.s   loc_FFF6650B  ; XREF OUT: 0xFFF6650B:loc_FFF6650B
  FFF66508  6107              cmp     #0, r7
  FFF6650A  11                beq.s   loc_FFF66513  ; XREF OUT: 0xFFF66513:loc_FFF66513
loc_FFF6650B:
  ; XREF IN: 0xFFF66507(Code_Near_Jump)
  FFF6650B  6106              cmp     #0, r6
  FFF6650D  16                beq.s   loc_FFF66513  ; XREF OUT: 0xFFF66513:loc_FFF66513
  FFF6650E  6107              cmp     #0, r7
  FFF66510  1B                bne.s   loc_FFF66513  ; XREF OUT: 0xFFF66513:loc_FFF66513
  FFF66511  6618              mov.l   #1, r8
loc_FFF66513:
  ; XREF IN: 0xFFF66503(Code_Near_Jump), 0xFFF6650A(Code_Near_Jump), 0xFFF6650D(Code_Near_Jump), 0xFFF66510(Code_Near_Jump)
  FFF66513  C327              mov.b   r7, [r2]
  FFF66515  FB22311C0100      mov.l   #byte_11C31, r2  ; XREF OUT: 0x00011C31:byte_11C31
  FFF6651B  F82400            mov.b   #0, [r2]
  FFF6651E  76048813          cmp     #1388h, r4
  FFF66522  2307              bltu.b  loc_FFF66529  ; XREF OUT: 0xFFF66529:loc_FFF66529
  FFF66524  6107              cmp     #0, r7
  FFF66526  3A7E00            beq.w   loc_FFF665A4  ; XREF OUT: 0xFFF665A4:loc_FFF665A4
loc_FFF66529:
  ; XREF IN: 0xFFF66522(Code_Near_Jump)
  FFF66529  FB62EAD50000      mov.l   #byte_D5EA, r6  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF6652F  FB42371C0100      mov.l   #byte_11C37, r4  ; XREF OUT: 0x00011C37:byte_11C37
  FFF66535  B265              movu.b  8[r6], r5
  FFF66537  5841              movu.b  [r4], r1
  FFF66539  64F5              and     #0Fh, r5
  FFF6653B  4751              cmp     r5, r1
  FFF6653D  2019              beq.b   loc_FFF66556  ; XREF OUT: 0xFFF66556:loc_FFF66556
  FFF6653F  053A7FFA          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF66543  6111              cmp     #1, r1
  FFF66545  210D              bne.b   loc_FFF66552  ; XREF OUT: 0xFFF66552:loc_FFF66552
  FFF66547  B261              movu.b  8[r6], r1
  FFF66549  64F1              and     #0Fh, r1
  FFF6654B  052E7FFA          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF6654F  6111              cmp     #1, r1
  FFF66551  15                beq.s   loc_FFF66556  ; XREF OUT: 0xFFF66556:loc_FFF66556
loc_FFF66552:
  ; XREF IN: 0xFFF66545(Code_Near_Jump)
  FFF66552  6107              cmp     #0, r7
  FFF66554  2050              beq.b   loc_FFF665A4  ; XREF OUT: 0xFFF665A4:loc_FFF665A4
loc_FFF66556:
  ; XREF IN: 0xFFF6653D(Code_Near_Jump), 0xFFF66551(Code_Near_Jump)
  FFF66556  6108              cmp     #0, r8
  FFF66558  203D              beq.b   loc_FFF66595  ; XREF OUT: 0xFFF66595:loc_FFF66595
  FFF6655A  B261              movu.b  8[r6], r1
  FFF6655C  64F1              and     #0Fh, r1
  FFF6655E  051B7FFA          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF66562  6131              cmp     #3, r1
  FFF66564  2A25              bgt.b   loc_FFF66589  ; XREF OUT: 0xFFF66589:loc_FFF66589
  FFF66566  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF6656C  F456              btst    #6, [r5].b
  FFF6656E  12                beq.s   loc_FFF66578  ; XREF OUT: 0xFFF66578:loc_FFF66578
  FFF6656F  FB5208370000      mov.l   #byte_3708, r5  ; XREF OUT: 0x00003708:byte_3708
  FFF66575  3D5300            mov.w   #0, 6[r5]
loc_FFF66578:
  ; XREF IN: 0xFFF6656E(Code_Near_Jump)
  FFF66578  FB4208370000      mov.l   #byte_3708, r4  ; XREF OUT: 0x00003708:byte_3708
  FFF6657E  B8CD              movu.w  6[r4], r5
  FFF66580  76057017          cmp     #1770h, r5
  FFF66584  2305              bltu.b  loc_FFF66589  ; XREF OUT: 0xFFF66589:loc_FFF66589
  FFF66586  39CAFC            bsr.w   sub_FFF66250  ; XREF OUT: 0xFFF66250:sub_FFF66250
loc_FFF66589:
  ; XREF IN: 0xFFF66564(Code_Near_Jump), 0xFFF66584(Code_Near_Jump)
  FFF66589  FB3277DA0000      mov.l   #byte_DA77, r3  ; XREF OUT: 0x0000DA77:byte_DA77
  FFF6658F  F83464            mov.b   #64h, [r3] ; 'd'
  FFF66592  3F6803            rtsd    #0Ch, r6-r8
loc_FFF66595:
  ; XREF IN: 0xFFF66558(Code_Near_Jump)
  FFF66595  FB3277DA0000      mov.l   #byte_DA77, r3  ; XREF OUT: 0x0000DA77:byte_DA77
  FFF6659B  5835              movu.b  [r3], r5
  FFF6659D  6105              cmp     #0, r5
  FFF6659F  15                beq.s   loc_FFF665A4  ; XREF OUT: 0xFFF665A4:loc_FFF665A4
  FFF665A0  0F                bra.s   loc_FFF665A7  ; XREF OUT: 0xFFF665A7:loc_FFF665A7
loc_FFF665A1:
  ; XREF IN: 0xFFF66393(Code_Near_Jump), 0xFFF663A0(Code_Near_Jump)
  FFF665A1  6105              cmp     #0, r5
  FFF665A3  14                beq.s   loc_FFF665A7  ; XREF OUT: 0xFFF665A7:loc_FFF665A7
loc_FFF665A4:
  ; XREF IN: 0xFFF66526(Code_Near_Jump), 0xFFF66554(Code_Near_Jump), 0xFFF6659F(Code_Near_Jump)
  FFF665A4  39ACFC            bsr.w   sub_FFF66250  ; XREF OUT: 0xFFF66250:sub_FFF66250
loc_FFF665A7:
  ; XREF IN: 0xFFF66470(Code_Near_Jump), 0xFFF665A0(Code_Near_Jump), 0xFFF665A3(Code_Near_Jump)
  FFF665A7  3F6803            rtsd    #0Ch, r6-r8
