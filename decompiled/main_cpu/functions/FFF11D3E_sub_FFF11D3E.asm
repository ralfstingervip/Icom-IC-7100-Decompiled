; ============================================================================
; Function: sub_FFF11D3E
; Address:  0xFFF11D3E - 0xFFF11E36 (size=248 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24F93 (sub_FFF24F65) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF3BEEE (sub_FFF3BEEE) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
;   -> 0xFFF44751 (sub_FFF44751) [Code_Near_Call]
;   -> 0xFFF11A6A (sub_FFF11A6A) [Code_Near_Call]
;   -> 0xFFF1236F (sub_FFF1236F) [Code_Near_Call]
;   -> 0xFFF1237D (sub_FFF1237D) [Code_Near_Call]
;   -> 0xFFF1232C (sub_FFF1232C) [Code_Near_Call]
;   -> 0xFFF11F21 (sub_FFF11F21) [Code_Near_Call]
;   -> 0xFFF1208F (sub_FFF1208F) [Code_Near_Call]
;   -> 0xFFF12159 (sub_FFF12159) [Code_Near_Call]
;   -> 0xFFF121E0 (sub_FFF121E0) [Code_Near_Call]
; ============================================================================

sub_FFF11D3E:
  ; XREF IN: 0xFFF24F93(Code_Near_Call)
  FFF11D3E  6E67              pushm   r6-r7
  FFF11D40  FB62362C0000      mov.l   #byte_2C36, r6  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11D46  6601              mov.l   #0, r1
  FFF11D48  F466              btst    #6, [r6].b
  FFF11D4A  210D              bne.b   loc_FFF11D57  ; XREF OUT: 0xFFF11D57:loc_FFF11D57
  FFF11D4C  FB72362C0000      mov.l   #byte_2C36, r7  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11D52  B0F5              movu.b  2[r7], r5
  FFF11D54  6125              cmp     #2, r5
  FFF11D56  1B                bne.s   loc_FFF11D59  ; XREF OUT: 0xFFF11D59:loc_FFF11D59
loc_FFF11D57:
  ; XREF IN: 0xFFF11D4A(Code_Near_Jump)
  FFF11D57  6611              mov.l   #1, r1
loc_FFF11D59:
  ; XREF IN: 0xFFF11D56(Code_Near_Jump)
  FFF11D59  0595A102          bsr.a   sub_FFF3BEEE  ; XREF OUT: 0xFFF3BEEE:sub_FFF3BEEE
  FFF11D5D  6101              cmp     #0, r1
  FFF11D5F  1F                bne.s   loc_FFF11D66  ; XREF OUT: 0xFFF11D66:loc_FFF11D66
  FFF11D60  39DBFC            bsr.w   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF11D63  3F6702            rtsd    #8, r6-r7
loc_FFF11D66:
  ; XREF IN: 0xFFF11D5F(Code_Near_Jump)
  FFF11D66  FB72362C0000      mov.l   #byte_2C36, r7  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11D6C  B275              movu.b  8[r7], r5
  FFF11D6E  6105              cmp     #0, r5
  FFF11D70  2017              beq.b   loc_FFF11D87  ; XREF OUT: 0xFFF11D87:loc_FFF11D87
  FFF11D72  FB4204370000      mov.l   #byte_3704, r4  ; XREF OUT: 0x00003704:byte_3704
  FFF11D78  B84D              movu.w  2[r4], r5
  FFF11D7A  755564            cmp     #64h, r5 ; 'd'
  FFF11D7D  2B0A              ble.b   loc_FFF11D87  ; XREF OUT: 0xFFF11D87:loc_FFF11D87
  FFF11D7F  F067              bset    #7, [r6].b
  FFF11D81  3C7800            mov.b   #0, 8[r7]
  FFF11D84  F16706            bset    #7, 6[r6].b
loc_FFF11D87:
  ; XREF IN: 0xFFF11D70(Code_Near_Jump), 0xFFF11D7D(Code_Near_Jump)
  FFF11D87  05CA2903          bsr.a   sub_FFF44751  ; XREF OUT: 0xFFF44751:sub_FFF44751
  FFF11D8B  6101              cmp     #0, r1
  FFF11D8D  2049              beq.b   loc_FFF11DD6  ; XREF OUT: 0xFFF11DD6:loc_FFF11DD6
  FFF11D8F  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF11D95  B245              movu.b  8[r4], r5
  FFF11D97  64F5              and     #0Fh, r5
  FFF11D99  6185              cmp     #8, r5
  FFF11D9B  2134              bne.b   loc_FFF11DCF  ; XREF OUT: 0xFFF11DCF:loc_FFF11DCF
  FFF11D9D  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF11DA3  F456              btst    #6, [r5].b
  FFF11DA5  FCDB52            scgeu.l r5
  FFF11DA8  715400            add     #0, r5, r4
  FFF11DAB  2113              bne.b   loc_FFF11DBE  ; XREF OUT: 0xFFF11DBE:loc_FFF11DBE
  FFF11DAD  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF11DB3  F450              btst    #0, [r5].b
  FFF11DB5  19                bne.s   loc_FFF11DBE  ; XREF OUT: 0xFFF11DBE:loc_FFF11DBE
  FFF11DB6  59758A            movu.b  8Ah[r7], r5
  FFF11DB9  6105              cmp     #0, r5
  FFF11DBB  1F                bne.s   loc_FFF11DC2  ; XREF OUT: 0xFFF11DC2:loc_FFF11DC2
  FFF11DBC  2E1A              bra.b   loc_FFF11DD6  ; XREF OUT: 0xFFF11DD6:loc_FFF11DD6
loc_FFF11DBE:
  ; XREF IN: 0xFFF11DAB(Code_Near_Jump), 0xFFF11DB5(Code_Near_Jump)
  FFF11DBE  F9748A01          mov.b   #1, 8Ah[r7]
loc_FFF11DC2:
  ; XREF IN: 0xFFF11DBB(Code_Near_Jump)
  FFF11DC2  6104              cmp     #0, r4
  FFF11DC4  2112              bne.b   loc_FFF11DD6  ; XREF OUT: 0xFFF11DD6:loc_FFF11DD6
  FFF11DC6  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF11DCC  F450              btst    #0, [r5].b
  FFF11DCE  18                bne.s   loc_FFF11DD6  ; XREF OUT: 0xFFF11DD6:loc_FFF11DD6
loc_FFF11DCF:
  ; XREF IN: 0xFFF11D9B(Code_Near_Jump)
  FFF11DCF  399BFC            bsr.w   sub_FFF11A6A  ; XREF OUT: 0xFFF11A6A:sub_FFF11A6A
  FFF11DD2  F9748A00          mov.b   #0, 8Ah[r7]
loc_FFF11DD6:
  ; XREF IN: 0xFFF11D8D(Code_Near_Jump), 0xFFF11DBC(Code_Near_Jump), 0xFFF11DC4(Code_Near_Jump), 0xFFF11DCE(Code_Near_Jump)
  FFF11DD6  F56706            btst    #7, 6[r6].b
  FFF11DD9  213E              bne.b   loc_FFF11E17  ; XREF OUT: 0xFFF11E17:loc_FFF11E17
  FFF11DDB  B0F5              movu.b  2[r7], r5
  FFF11DDD  6105              cmp     #0, r5
  FFF11DDF  2030              beq.b   loc_FFF11E0F  ; XREF OUT: 0xFFF11E0F:loc_FFF11E0F
  FFF11DE1  398E05            bsr.w   sub_FFF1236F  ; XREF OUT: 0xFFF1236F:sub_FFF1236F
  FFF11DE4  6101              cmp     #0, r1
  FFF11DE6  2123              bne.b   loc_FFF11E09  ; XREF OUT: 0xFFF11E09:loc_FFF11E09
  FFF11DE8  B8F3              movu.w  4[r7], r3
  FFF11DEA  6103              cmp     #0, r3
  FFF11DEC  2018              beq.b   loc_FFF11E04  ; XREF OUT: 0xFFF11E04:loc_FFF11E04
  FFF11DEE  FB4204370000      mov.l   #byte_3704, r4  ; XREF OUT: 0x00003704:byte_3704
  FFF11DF4  06C54301          cmp     2[r4].uw, r3
  FFF11DF8  2907              blt.b   loc_FFF11DFF  ; XREF OUT: 0xFFF11DFF:loc_FFF11DFF
  FFF11DFA  398305            bsr.w   sub_FFF1237D  ; XREF OUT: 0xFFF1237D:sub_FFF1237D
  FFF11DFD  2E1A              bra.b   loc_FFF11E17  ; XREF OUT: 0xFFF11E17:loc_FFF11E17
loc_FFF11DFF:
  ; XREF IN: 0xFFF11DF8(Code_Near_Jump)
  FFF11DFF  3D7200            mov.w   #0, 4[r7]
  FFF11E02  2E15              bra.b   loc_FFF11E17  ; XREF OUT: 0xFFF11E17:loc_FFF11E17
loc_FFF11E04:
  ; XREF IN: 0xFFF11DEC(Code_Near_Jump)
  FFF11E04  392805            bsr.w   sub_FFF1232C  ; XREF OUT: 0xFFF1232C:sub_FFF1232C
  FFF11E07  2E10              bra.b   loc_FFF11E17  ; XREF OUT: 0xFFF11E17:loc_FFF11E17
loc_FFF11E09:
  ; XREF IN: 0xFFF11DE6(Code_Near_Jump)
  FFF11E09  B0F5              movu.b  2[r7], r5
  FFF11E0B  6115              cmp     #1, r5
  FFF11E0D  1F                bne.s   loc_FFF11E14  ; XREF OUT: 0xFFF11E14:loc_FFF11E14
  FFF11E0E  09                bra.s   loc_FFF11E17  ; XREF OUT: 0xFFF11E17:loc_FFF11E17
loc_FFF11E0F:
  ; XREF IN: 0xFFF11DDF(Code_Near_Jump)
  FFF11E0F  5875              movu.b  [r7], r5
  FFF11E11  6105              cmp     #0, r5
  FFF11E13  14                beq.s   loc_FFF11E17  ; XREF OUT: 0xFFF11E17:loc_FFF11E17
loc_FFF11E14:
  ; XREF IN: 0xFFF11E0D(Code_Near_Jump)
  FFF11E14  F16706            bset    #7, 6[r6].b
loc_FFF11E17:
  ; XREF IN: 0xFFF11DD9(Code_Near_Jump), 0xFFF11DFD(Code_Near_Jump), 0xFFF11E02(Code_Near_Jump), 0xFFF11E07(Code_Near_Jump), 0xFFF11E0E(Code_Near_Jump), 0xFFF11E13(Code_Near_Jump)
  FFF11E17  F56706            btst    #7, 6[r6].b
  FFF11E1A  2010              beq.b   loc_FFF11E2A  ; XREF OUT: 0xFFF11E2A:loc_FFF11E2A
  FFF11E1C  F16F06            bclr    #7, 6[r6].b
  FFF11E1F  390201            bsr.w   sub_FFF11F21  ; XREF OUT: 0xFFF11F21:sub_FFF11F21
  FFF11E22  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF11E28  F054              bset    #4, [r5].b
loc_FFF11E2A:
  ; XREF IN: 0xFFF11E1A(Code_Near_Jump)
  FFF11E2A  396502            bsr.w   sub_FFF1208F  ; XREF OUT: 0xFFF1208F:sub_FFF1208F
  FFF11E2D  392C03            bsr.w   sub_FFF12159  ; XREF OUT: 0xFFF12159:sub_FFF12159
  FFF11E30  39B003            bsr.w   sub_FFF121E0  ; XREF OUT: 0xFFF121E0:sub_FFF121E0
  FFF11E33  3F6702            rtsd    #8, r6-r7
