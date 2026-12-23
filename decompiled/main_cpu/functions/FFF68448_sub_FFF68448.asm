; ============================================================================
; Function: sub_FFF68448
; Address:  0xFFF68448 - 0xFFF6846E (size=466 bytes, chunks=3)
; Callers (1):
;   <- 0xFFF64E1D (sub_FFF64DFE) [Code_Near_Call]
; Callees (13):
;   -> 0xFFF645EF (sub_FFF645EF) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
;   -> 0xFFF64601 (sub_FFF64601) [Code_Near_Call]
;   -> 0xFFF13E8C (sub_FFF13E8C) [Code_Near_Call]
;   -> 0xFFF13E95 (sub_FFF13E95) [Code_Near_Call]
;   -> 0xFFF67752 (sub_FFF67752) [Code_Near_Call]
;   -> 0xFFF685EB (sub_FFF685EB) [Code_Near_Call]
;   -> 0xFFF67AF3 (sub_FFF67AF3) [Code_Near_Call]
;   -> 0xFFF680B6 (sub_FFF680B6) [Code_Near_Call]
;   -> 0xFFF6822C (sub_FFF6822C) [Code_Near_Call]
;   -> 0xFFF4F996 (sub_FFF4F996) [Code_Near_Call]
;   -> 0xFFF4FAB6 (sub_FFF4FAB6) [Code_Near_Call]
;   -> 0xFFF28801 (sub_FFF28801) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF68448..0xFFF6846E ---
sub_FFF68448:
  ; XREF IN: 0xFFF64E1D(Code_Near_Call)
  FFF68448  7EA6              push.l  r6
  FFF6844A  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF68450  5845              movu.b  [r4], r5
  FFF68452  6145              cmp     #4, r5
  FFF68454  16                beq.s   loc_FFF6845A  ; XREF OUT: 0xFFF6845A:loc_FFF6845A
  FFF68455  6616              mov.l   #1, r6
  FFF68457  6135              cmp     #3, r5
  FFF68459  1B                bne.s   loc_FFF6845C  ; XREF OUT: 0xFFF6845C:loc_FFF6845C
loc_FFF6845A:
  ; XREF IN: 0xFFF68454(Code_Near_Jump)
  FFF6845A  6606              mov.l   #0, r6
loc_FFF6845C:
  ; XREF IN: 0xFFF68459(Code_Near_Jump)
  FFF6845C  3997F6            bsr.w   sub_FFF67AF3  ; XREF OUT: 0xFFF67AF3:sub_FFF67AF3
  FFF6845F  EF61              mov.l   r6, r1
  FFF68461  3955FC            bsr.w   sub_FFF680B6  ; XREF OUT: 0xFFF680B6:sub_FFF680B6
  FFF68464  39C8FD            bsr.w   sub_FFF6822C  ; XREF OUT: 0xFFF6822C:sub_FFF6822C
  FFF68467  EF61              mov.l   r6, r1
  FFF68469  7EB6              pop     r6
  FFF6846B  3887FE            bra.w   loc_FFF682F2  ; XREF OUT: 0xFFF682F2:loc_FFF682F2
; --- Chunk 0xFFF682F2..0xFFF68448 ---
loc_FFF682F2:
  ; XREF IN: 0xFFF6846B(Code_Near_Jump)
  FFF682F2  6E69              pushm   r6-r9
  FFF682F4  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF682FA  EF17              mov.l   r1, r7
  FFF682FC  F56018            btst    #0, 18h[r6].b
  FFF682FF  2034              beq.b   loc_FFF68333  ; XREF OUT: 0xFFF68333:loc_FFF68333
  FFF68301  FB42EC1D0000      mov.l   #byte_1DEC, r4  ; XREF OUT: 0x00001DEC:byte_1DEC
  FFF68307  5845              movu.b  [r4], r5
  FFF68309  6115              cmp     #1, r5
  FFF6830B  11                beq.s   loc_FFF68314  ; XREF OUT: 0xFFF68314:loc_FFF68314
  FFF6830C  05E3C2FF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF68310  6101              cmp     #0, r1
  FFF68312  2A21              bgt.b   loc_FFF68333  ; XREF OUT: 0xFFF68333:loc_FFF68333
loc_FFF68314:
  ; XREF IN: 0xFFF6830B(Code_Near_Jump)
  FFF68314  F16818            bclr    #0, 18h[r6].b
  FFF68317  F56118            btst    #1, 18h[r6].b
  FFF6831A  2119              bne.b   loc_FFF68333  ; XREF OUT: 0xFFF68333:loc_FFF68333
  FFF6831C  FB427C1E0000      mov.l   #byte_1E7C, r4  ; XREF OUT: 0x00001E7C:byte_1E7C
  FFF68322  EC41              mov.l   [r4], r1
  FFF68324  FB22EC1D0000      mov.l   #byte_1DEC, r2  ; XREF OUT: 0x00001DEC:byte_1DEC
  FFF6832A  754390            mov.l   #-70h, r3
  FFF6832D  7F8F              smovf
  FFF6832F  05D95AFE          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF68333:
  ; XREF IN: 0xFFF682FF(Code_Near_Jump), 0xFFF68312(Code_Near_Jump), 0xFFF6831A(Code_Near_Jump)
  FFF68333  F56118            btst    #1, 18h[r6].b
  FFF68336  204A              beq.b   loc_FFF68380  ; XREF OUT: 0xFFF68380:loc_FFF68380
  FFF68338  F56018            btst    #0, 18h[r6].b
  FFF6833B  2145              bne.b   loc_FFF68380  ; XREF OUT: 0xFFF68380:loc_FFF68380
  FFF6833D  05B2C2FF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF68341  6101              cmp     #0, r1
  FFF68343  2A3D              bgt.b   loc_FFF68380  ; XREF OUT: 0xFFF68380:loc_FFF68380
  FFF68345  F16918            bclr    #1, 18h[r6].b
  FFF68348  FB12EC1D0000      mov.l   #byte_1DEC, r1  ; XREF OUT: 0x00001DEC:byte_1DEC
  FFF6834E  754390            mov.l   #-70h, r3
  FFF68351  6602              mov.l   #0, r2
  FFF68353  7F88              sstr.b
  FFF68355  5B77              movu.b  r7, r7
  FFF68357  6107              cmp     #0, r7
  FFF68359  2014              beq.b   loc_FFF6836D  ; XREF OUT: 0xFFF6836D:loc_FFF6836D
  FFF6835B  FB427C1E0000      mov.l   #byte_1E7C, r4  ; XREF OUT: 0x00001E7C:byte_1E7C
  FFF68361  EC45              mov.l   [r4], r5
  FFF68363  F85401            mov.b   #1, [r5]
  FFF68366  EC45              mov.l   [r4], r5
  FFF68368  3C5100            mov.b   #0, 1[r5]
  FFF6836B  2E15              bra.b   loc_FFF68380  ; XREF OUT: 0xFFF68380:loc_FFF68380
loc_FFF6836D:
  ; XREF IN: 0xFFF68359(Code_Near_Jump)
  FFF6836D  F16018            bset    #0, 18h[r6].b
  FFF68370  FB22EC1D0000      mov.l   #byte_1DEC, r2  ; XREF OUT: 0x00001DEC:byte_1DEC
  FFF68376  FB12E21B0100      mov.l   #byte_11BE2, r1  ; XREF OUT: 0x00011BE2:byte_11BE2
  FFF6837C  0585C2FF          bsr.a   sub_FFF64601  ; XREF OUT: 0xFFF64601:sub_FFF64601
loc_FFF68380:
  ; XREF IN: 0xFFF68336(Code_Near_Jump), 0xFFF6833B(Code_Near_Jump), 0xFFF68343(Code_Near_Jump), 0xFFF6836B(Code_Near_Jump)
  FFF68380  FB42171C0100      mov.l   #byte_11C17, r4  ; XREF OUT: 0x00011C17:byte_11C17
  FFF68386  5845              movu.b  [r4], r5
  FFF68388  6105              cmp     #0, r5
  FFF6838A  3AB900            beq.w   loc_FFF68443  ; XREF OUT: 0xFFF68443:loc_FFF68443
  FFF6838D  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF68393  B04D              movu.b  1[r4], r5
  FFF68395  6115              cmp     #1, r5
  FFF68397  3BAC00            bne.w   loc_FFF68443  ; XREF OUT: 0xFFF68443:loc_FFF68443
  FFF6839A  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF683A0  F457              btst    #7, [r5].b
  FFF683A2  3AA100            beq.w   loc_FFF68443  ; XREF OUT: 0xFFF68443:loc_FFF68443
  FFF683A5  F456              btst    #6, [r5].b
  FFF683A7  3B9C00            bne.w   loc_FFF68443  ; XREF OUT: 0xFFF68443:loc_FFF68443
  FFF683AA  F56418            btst    #4, 18h[r6].b
  FFF683AD  3B9600            bne.w   loc_FFF68443  ; XREF OUT: 0xFFF68443:loc_FFF68443
  FFF683B0  05DCBAFA          bsr.a   sub_FFF13E8C  ; XREF OUT: 0xFFF13E8C:sub_FFF13E8C
  FFF683B4  EF17              mov.l   r1, r7
  FFF683B6  05DFBAFA          bsr.a   sub_FFF13E95  ; XREF OUT: 0xFFF13E95:sub_FFF13E95
  FFF683BA  FB92941B0000      mov.l   #byte_1B94, r9  ; XREF OUT: 0x00001B94:byte_1B94
  FFF683C0  EF18              mov.l   r1, r8
  FFF683C2  459705            cmp     5[r9], r7
  FFF683C5  2054              beq.b   loc_FFF68419  ; XREF OUT: 0xFFF68419:loc_FFF68419
loc_FFF683C7:
  ; XREF IN: 0xFFF683F2(Code_Near_Jump)
  FFF683C7  5D9401            movu.w  2[r9], r4
  FFF683CA  06C494            cmp     [r9].uw, r4
  FFF683CD  204C              beq.b   loc_FFF68419  ; XREF OUT: 0xFFF68419:loc_FFF68419
  FFF683CF  FB52941B0000      mov.l   #byte_1B94, r5  ; XREF OUT: 0x00001B94:byte_1B94
  FFF683D5  B85E              movu.w  2[r5], r6
  FFF683D7  FB12961B0000      mov.l   #byte_1B96, r1  ; XREF OUT: 0x00001B96:byte_1B96
  FFF683DD  6632              mov.l   #3, r2
  FFF683DF  3973F3            bsr.w   sub_FFF67752  ; XREF OUT: 0xFFF67752:sub_FFF67752
  FFF683E2  EF65              mov.l   r6, r5
  FFF683E4  FB42AC1B0000      mov.l   #byte_1BAC, r4  ; XREF OUT: 0x00001BAC:byte_1BAC
  FFF683EA  7615C000          mul     #0C0h, r5
  FFF683EE  4B54              add     r5, r4
  FFF683F0  4447              cmp     [r4], r7
  FFF683F2  21D5              bne.b   loc_FFF683C7  ; XREF OUT: 0xFFF683C7:loc_FFF683C7
  FFF683F4  714204            add     #4, r4, r2
  FFF683F7  FB12D81A0000      mov.l   #byte_1AD8, r1  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF683FD  39EE01            bsr.w   sub_FFF685EB  ; XREF OUT: 0xFFF685EB:sub_FFF685EB
  FFF68400  599511            movu.b  11h[r9], r5
  FFF68403  C79705            mov.b   r7, 5[r9]
  FFF68406  6105              cmp     #0, r5
  FFF68408  1D                bne.s   loc_FFF6840D  ; XREF OUT: 0xFFF6840D:loc_FFF6840D
  FFF68409  F9960500          mov.l   #0, 14h[r9]
loc_FFF6840D:
  ; XREF IN: 0xFFF68408(Code_Near_Jump)
  FFF6840D  6605              mov.l   #0, r5
  FFF6840F  C79511            mov.b   r5, 11h[r9]
  FFF68412  D79509            mov.w   r5, 12h[r9]
  FFF68415  05F359FE          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF68419:
  ; XREF IN: 0xFFF683C5(Code_Near_Jump), 0xFFF683CD(Code_Near_Jump)
  FFF68419  5D9309            movu.w  12h[r9], r3
  FFF6841C  4738              cmp     r3, r8
  FFF6841E  2025              beq.b   loc_FFF68443  ; XREF OUT: 0xFFF68443:loc_FFF68443
  FFF68420  FF0438            sub     r3, r8, r4
  FFF68423  4738              cmp     r3, r8
  FFF68425  2A0C              bgt.b   loc_FFF68431  ; XREF OUT: 0xFFF68431:loc_FFF68431
  FFF68427  FB5E000001        mov.l   #byte_10000, r5  ; XREF OUT: 0x00010000:byte_10000
  FFF6842C  FF0435            sub     r3, r5, r4
  FFF6842F  4B84              add     r8, r4
loc_FFF68431:
  ; XREF IN: 0xFFF68425(Code_Near_Jump)
  FFF68431  ED9305            mov.l   14h[r9], r3
  FFF68434  D79809            mov.w   r8, 12h[r9]
  FFF68437  4B43              add     r4, r3
  FFF68439  E79305            mov.l   r3, 14h[r9]
  FFF6843C  6104              cmp     #0, r4
  FFF6843E  15                beq.s   loc_FFF68443  ; XREF OUT: 0xFFF68443:loc_FFF68443
  FFF6843F  05C959FE          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF68443:
  ; XREF IN: 0xFFF6838A(Code_Near_Jump), 0xFFF68397(Code_Near_Jump), 0xFFF683A2(Code_Near_Jump), 0xFFF683A7(Code_Near_Jump), 0xFFF683AD(Code_Near_Jump), 0xFFF6841E(Code_Near_Jump), 0xFFF6843E(Code_Near_Jump)
  FFF68443  6F69              popm    r6-r9
  FFF68445  380902            bra.w   loc_FFF6864E  ; XREF OUT: 0xFFF6864E:loc_FFF6864E
; --- Chunk 0xFFF6864E..0xFFF686A4 ---
loc_FFF6864E:
  ; XREF IN: 0xFFF68445(Code_Near_Jump)
  FFF6864E  7EA6              push.l  r6
  FFF68650  6040              sub     #4, sp
  FFF68652  FB62D91A0100      mov.l   #byte_11AD9, r6  ; XREF OUT: 0x00011AD9:byte_11AD9
  FFF68658  5865              movu.b  [r6], r5
  FFF6865A  7555FF            cmp     #-1, r5
  FFF6865D  2144              bne.b   loc_FFF686A1  ; XREF OUT: 0xFFF686A1:loc_FFF686A1
  FFF6865F  053773FE          bsr.a   sub_FFF4F996  ; XREF OUT: 0xFFF4F996:sub_FFF4F996
  FFF68663  E301              mov.l   r1, 4+var_4[sp]
  FFF68665  5805              movu.b  4+var_4[sp], r5
  FFF68667  6105              cmp     #0, r5
  FFF68669  2038              beq.b   loc_FFF686A1  ; XREF OUT: 0xFFF686A1:loc_FFF686A1
  FFF6866B  6125              cmp     #2, r5
  FFF6866D  212A              bne.b   loc_FFF68697  ; XREF OUT: 0xFFF68697:loc_FFF68697
  FFF6866F  EC02              mov.l   4+var_4[sp], r2
  FFF68671  EF61              mov.l   r6, r1
  FFF68673  054374FE          bsr.a   sub_FFF4FAB6  ; XREF OUT: 0xFFF4FAB6:sub_FFF4FAB6
  FFF68677  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6867D  B94D              movu.w  0Ah[r4], r5
  FFF6867F  755536            cmp     #36h, r5 ; '6'
  FFF68682  211F              bne.b   loc_FFF686A1  ; XREF OUT: 0xFFF686A1:loc_FFF686A1
  FFF68684  6602              mov.l   #0, r2
  FFF68686  EF21              mov.l   r2, r1
  FFF68688  057901FC          bsr.a   sub_FFF28801  ; XREF OUT: 0xFFF28801:sub_FFF28801
  FFF6868C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF68692  F054              bset    #4, [r5].b
  FFF68694  3F6602            rtsd    #8, r6-r6
loc_FFF68697:
  ; XREF IN: 0xFFF6866D(Code_Near_Jump)
  FFF68697  EF61              mov.l   r6, r1
  FFF68699  754310            mov.l   #10h, r3
  FFF6869C  754220            mov.l   #20h, r2 ; ' '
  FFF6869F  7F88              sstr.b
loc_FFF686A1:
  ; XREF IN: 0xFFF6865D(Code_Near_Jump), 0xFFF68669(Code_Near_Jump), 0xFFF68682(Code_Near_Jump)
  FFF686A1  3F6602            rtsd    #8, r6-r6
