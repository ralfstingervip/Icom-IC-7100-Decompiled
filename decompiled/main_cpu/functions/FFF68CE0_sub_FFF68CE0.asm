; ============================================================================
; Function: sub_FFF68CE0
; Address:  0xFFF68CE0 - 0xFFF68E05 (size=293 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF69E22 (sub_FFF69D19) [Code_Near_Call]
;   <- 0xFFF6A923 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5DF3C (sub_FFF5DF3C) [Code_Near_Call]
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF6B778 (sub_FFF6B778) [Code_Near_Call]
;   -> 0xFFF6B793 (sub_FFF6B793) [Code_Near_Call]
;   -> 0xFFF6B617 (sub_FFF6B617) [Code_Near_Call]
;   -> 0xFFF5DEBD (sub_FFF5DEBD) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
; ============================================================================

sub_FFF68CE0:
  ; XREF IN: 0xFFF69E22(Code_Near_Call), 0xFFF6A923(Code_Near_Call)
  FFF68CE0  6E68              pushm   r6-r8
  FFF68CE2  FB82581C0100      mov.l   #byte_11C58, r8  ; XREF OUT: 0x00011C58:byte_11C58
  FFF68CE8  5885              movu.b  [r8], r5
  FFF68CEA  6105              cmp     #0, r5
  FFF68CEC  3B1601            bne.w   loc_FFF68E02  ; XREF OUT: 0xFFF68E02:loc_FFF68E02
  FFF68CEF  FB6284220000      mov.l   #byte_2284, r6  ; XREF OUT: 0x00002284:byte_2284
  FFF68CF5  F56647            btst    #6, 47h[r6].b
  FFF68CF8  2020              beq.b   loc_FFF68D18  ; XREF OUT: 0xFFF68D18:loc_FFF68D18
  FFF68CFA  F56747            btst    #7, 47h[r6].b
  FFF68CFD  1E                bne.s   loc_FFF68D03  ; XREF OUT: 0xFFF68D03:loc_FFF68D03
  FFF68CFE  F16E47            bclr    #6, 47h[r6].b
  FFF68D01  2E17              bra.b   loc_FFF68D18  ; XREF OUT: 0xFFF68D18:loc_FFF68D18
loc_FFF68D03:
  ; XREF IN: 0xFFF68CFD(Code_Near_Jump)
  FFF68D03  05C642FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF68D07  6101              cmp     #0, r1
  FFF68D09  200F              beq.b   loc_FFF68D18  ; XREF OUT: 0xFFF68D18:loc_FFF68D18
  FFF68D0B  F16E47            bclr    #6, 47h[r6].b
  FFF68D0E  052E52FF          bsr.a   sub_FFF5DF3C  ; XREF OUT: 0xFFF5DF3C:sub_FFF5DF3C
  FFF68D12  F16F47            bclr    #7, 47h[r6].b
  FFF68D15  F8843B            mov.b   #3Bh, [r8] ; ';'
loc_FFF68D18:
  ; XREF IN: 0xFFF68CF8(Code_Near_Jump), 0xFFF68D01(Code_Near_Jump), 0xFFF68D09(Code_Near_Jump)
  FFF68D18  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF68D1E  B94D              movu.w  0Ah[r4], r5
  FFF68D20  755535            cmp     #35h, r5 ; '5'
  FFF68D23  3BDC00            bne.w   loc_FFF68DFF  ; XREF OUT: 0xFFF68DFF:loc_FFF68DFF
  FFF68D26  F56778            btst    #7, 78h[r6].b
  FFF68D29  3BD600            bne.w   loc_FFF68DFF  ; XREF OUT: 0xFFF68DFF:loc_FFF68DFF
  FFF68D2C  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF68D32  5845              movu.b  [r4], r5
  FFF68D34  6105              cmp     #0, r5
  FFF68D36  3BC900            bne.w   loc_FFF68DFF  ; XREF OUT: 0xFFF68DFF:loc_FFF68DFF
  FFF68D39  05F0A3FF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF68D3D  6161              cmp     #6, r1
  FFF68D3F  3AC000            beq.w   loc_FFF68DFF  ; XREF OUT: 0xFFF68DFF:loc_FFF68DFF
  FFF68D42  39362A            bsr.w   sub_FFF6B778  ; XREF OUT: 0xFFF6B778:sub_FFF6B778
  FFF68D45  6141              cmp     #4, r1
  FFF68D47  2905              blt.b   loc_FFF68D4C  ; XREF OUT: 0xFFF68D4C:loc_FFF68D4C
  FFF68D49  38B600            bra.w   loc_FFF68DFF  ; XREF OUT: 0xFFF68DFF:loc_FFF68DFF
loc_FFF68D4C:
  ; XREF IN: 0xFFF68D47(Code_Near_Jump)
  FFF68D4C  057D42FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF68D50  6101              cmp     #0, r1
  FFF68D52  3AAD00            beq.w   loc_FFF68DFF  ; XREF OUT: 0xFFF68DFF:loc_FFF68DFF
  FFF68D55  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF68D5B  EC45              mov.l   [r4], r5
  FFF68D5D  7547FF            mov.l   #-1, r7
  FFF68D60  6105              cmp     #0, r5
  FFF68D62  2A09              bgt.b   loc_FFF68D6B  ; XREF OUT: 0xFFF68D6B:loc_FFF68D6B
  FFF68D64  6611              mov.l   #1, r1
  FFF68D66  392D2A            bsr.w   sub_FFF6B793  ; XREF OUT: 0xFFF6B793:sub_FFF6B793
  FFF68D69  2E3E              bra.b   loc_FFF68DA7  ; XREF OUT: 0xFFF68DA7:loc_FFF68DA7
loc_FFF68D6B:
  ; XREF IN: 0xFFF68D62(Code_Near_Jump)
  FFF68D6B  F56678            btst    #6, 78h[r6].b
  FFF68D6E  FCDB52            scgeu.l r5
  FFF68D71  EF52              mov.l   r5, r2
  FFF68D73  6603              mov.l   #0, r3
loc_FFF68D75:
  ; XREF IN: 0xFFF68D9D(Code_Near_Jump), 0xFFF68DA5(Code_Near_Jump)
  FFF68D75  EF34              mov.l   r3, r4
  FFF68D77  FB5200230000      mov.l   #byte_2300, r5  ; XREF OUT: 0x00002300:byte_2300
  FFF68D7D  76149400          mul     #94h, r4
  FFF68D81  4B45              add     r4, r5
  FFF68D83  F55790            btst    #7, 90h[r5].b
  FFF68D86  1D                bne.s   loc_FFF68D8B  ; XREF OUT: 0xFFF68D8B:loc_FFF68D8B
  FFF68D87  EF37              mov.l   r3, r7
  FFF68D89  2E1E              bra.b   loc_FFF68DA7  ; XREF OUT: 0xFFF68DA7:loc_FFF68DA7
loc_FFF68D8B:
  ; XREF IN: 0xFFF68D86(Code_Near_Jump)
  FFF68D8B  5B22              movu.b  r2, r2
  FFF68D8D  6102              cmp     #0, r2
  FFF68D8F  14                beq.s   loc_FFF68D93  ; XREF OUT: 0xFFF68D93:loc_FFF68D93
  FFF68D90  6213              add     #1, r3
  FFF68D92  0B                bra.s   loc_FFF68D95  ; XREF OUT: 0xFFF68D95:loc_FFF68D95
loc_FFF68D93:
  ; XREF IN: 0xFFF68D8F(Code_Near_Jump)
  FFF68D93  6013              sub     #1, r3
loc_FFF68D95:
  ; XREF IN: 0xFFF68D92(Code_Near_Jump)
  FFF68D95  5B33              movu.b  r3, r3
  FFF68D97  7553FF            cmp     #-1, r3
  FFF68D9A  1D                bne.s   loc_FFF68D9F  ; XREF OUT: 0xFFF68D9F:loc_FFF68D9F
  FFF68D9B  6633              mov.l   #3, r3
  FFF68D9D  2ED8              bra.b   loc_FFF68D75  ; XREF OUT: 0xFFF68D75:loc_FFF68D75
loc_FFF68D9F:
  ; XREF IN: 0xFFF68D9A(Code_Near_Jump)
  FFF68D9F  6143              cmp     #4, r3
  FFF68DA1  2806              bge.b   loc_FFF68DA7  ; XREF OUT: 0xFFF68DA7:loc_FFF68DA7
  FFF68DA3  6103              cmp     #0, r3
  FFF68DA5  21D0              bne.b   loc_FFF68D75  ; XREF OUT: 0xFFF68D75:loc_FFF68D75
loc_FFF68DA7:
  ; XREF IN: 0xFFF68D69(Code_Near_Jump), 0xFFF68D89(Code_Near_Jump), 0xFFF68DA1(Code_Near_Jump)
  FFF68DA7  5B77              movu.b  r7, r7
  FFF68DA9  6147              cmp     #4, r7
  FFF68DAB  2850              bge.b   loc_FFF68DFB  ; XREF OUT: 0xFFF68DFB:loc_FFF68DFB
  FFF68DAD  B8ED              movu.w  6[r6], r5
  FFF68DAF  6C25              shll    #2, r5
  FFF68DB1  4B75              add     r7, r5
  FFF68DB3  5F56              movu.w  r5, r6
  FFF68DB5  396228            bsr.w   sub_FFF6B617  ; XREF OUT: 0xFFF6B617:sub_FFF6B617
  FFF68DB8  EF75              mov.l   r7, r5
  FFF68DBA  FB2200230000      mov.l   #byte_2300, r2  ; XREF OUT: 0x00002300:byte_2300
  FFF68DC0  76159400          mul     #94h, r5
  FFF68DC4  4B52              add     r5, r2
  FFF68DC6  4716              cmp     r1, r6
  FFF68DC8  2907              blt.b   loc_FFF68DCF  ; XREF OUT: 0xFFF68DCF:loc_FFF68DCF
  FFF68DCA  F12790            bset    #7, 90h[r2].b
  FFF68DCD  2E2E              bra.b   loc_FFF68DFB  ; XREF OUT: 0xFFF68DFB:loc_FFF68DFB
loc_FFF68DCF:
  ; XREF IN: 0xFFF68DC8(Code_Near_Jump)
  FFF68DCF  FB52A00F0007      mov.l   #7000FA0h, r5
  FFF68DD5  6C36              shll    #3, r6
  FFF68DD7  4B65              add     r6, r5
  FFF68DD9  EC53              mov.l   [r5], r3
  FFF68DDB  EF75              mov.l   r7, r5
  FFF68DDD  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF68DE3  751530            mul     #30h, r5 ; '0'
  FFF68DE6  FB1260130000      mov.l   #byte_1360, r1  ; XREF OUT: 0x00001360:byte_1360
  FFF68DEC  C74779            mov.b   r7, 79h[r4]
  FFF68DEF  4B51              add     r5, r1
  FFF68DF1  05CC50FF          bsr.a   sub_FFF5DEBD  ; XREF OUT: 0xFFF5DEBD:sub_FFF5DEBD
  FFF68DF5  F88417            mov.b   #17h, [r8]
  FFF68DF8  3F6803            rtsd    #0Ch, r6-r8
loc_FFF68DFB:
  ; XREF IN: 0xFFF68DAB(Code_Near_Jump), 0xFFF68DCD(Code_Near_Jump)
  FFF68DFB  05E041FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
loc_FFF68DFF:
  ; XREF IN: 0xFFF68D23(Code_Near_Jump), 0xFFF68D29(Code_Near_Jump), 0xFFF68D36(Code_Near_Jump), 0xFFF68D3F(Code_Near_Jump), 0xFFF68D49(Code_Near_Jump), 0xFFF68D52(Code_Near_Jump)
  FFF68DFF  3F6803            rtsd    #0Ch, r6-r8
loc_FFF68E02:
  ; XREF IN: 0xFFF68CEC(Code_Near_Jump)
  FFF68E02  3F6803            rtsd    #0Ch, r6-r8
