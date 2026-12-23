; ============================================================================
; Function: sub_FFF0439E
; Address:  0xFFF0439E - 0xFFF044FE (size=352 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF04359 (sub_FFF04359) [Code_Near_Call]
;   -> 0xFFF35692 (sub_FFF35692) [Code_Near_Call]
;   -> 0xFFF047E9 (sub_FFF047E9) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Call]
; ============================================================================

sub_FFF0439E:
  ; XREF IN: 0xFFF7CFF8(Data_Offset)
  FFF0439E  6E6C              pushm   r6-r12
  FFF043A0  6609              mov.l   #0, r9
  FFF043A2  5B1A              movu.b  r1, r10
  FFF043A4  EF9B              mov.l   r9, r11
  FFF043A6  610A              cmp     #0, r10
  FFF043A8  2123              bne.b   loc_FFF043CB  ; XREF OUT: 0xFFF043CB:loc_FFF043CB
  FFF043AA  6601              mov.l   #0, r1
  FFF043AC  FBC2202C0000      mov.l   #byte_2C20, r12  ; XREF OUT: 0x00002C20:byte_2C20
  FFF043B2  C7C109            mov.b   r1, 9[r12]
  FFF043B5  39A4FF            bsr.w   sub_FFF04359  ; XREF OUT: 0xFFF04359:sub_FFF04359
  FFF043B8  FB72202C0000      mov.l   #byte_2C20, r7  ; XREF OUT: 0x00002C20:byte_2C20
  FFF043BE  C017              mov.b   [r1], [r7]
  FFF043C0  6611              mov.l   #1, r1
  FFF043C2  3997FF            bsr.w   sub_FFF04359  ; XREF OUT: 0xFFF04359:sub_FFF04359
  FFF043C5  C41701            mov.b   [r1], 1[r7]
  FFF043C8  388400            bra.w   loc_FFF0444C  ; XREF OUT: 0xFFF0444C:loc_FFF0444C
loc_FFF043CB:
  ; XREF IN: 0xFFF043A8(Code_Near_Jump)
  FFF043CB  FBC2202C0000      mov.l   #byte_2C20, r12  ; XREF OUT: 0x00002C20:byte_2C20
  FFF043D1  59C409            movu.b  9[r12], r4
  FFF043D4  FB72202C0000      mov.l   #byte_2C20, r7  ; XREF OUT: 0x00002C20:byte_2C20
  FFF043DA  6414              and     #1, r4
  FFF043DC  FF2874            add     r7, r4, r8
  FFF043DF  5886              movu.b  [r8], r6
  FFF043E1  05B11203          bsr.a   sub_FFF35692  ; XREF OUT: 0xFFF35692:sub_FFF35692
  FFF043E5  5DC503            movu.w  6[r12], r5
  FFF043E8  4751              cmp     r5, r1
  FFF043EA  2B0E              ble.b   loc_FFF043F8  ; XREF OUT: 0xFFF043F8:loc_FFF043F8
  FFF043EC  C7C603            mov.b   r6, 3[r12]
  FFF043EF  D7C103            mov.w   r1, 6[r12]
  FFF043F2  F9C40800          mov.b   #0, 8[r12]
  FFF043F6  2E13              bra.b   loc_FFF04409  ; XREF OUT: 0xFFF04409:loc_FFF04409
loc_FFF043F8:
  ; XREF IN: 0xFFF043EA(Code_Near_Jump)
  FFF043F8  4751              cmp     r5, r1
  FFF043FA  280F              bge.b   loc_FFF04409  ; XREF OUT: 0xFFF04409:loc_FFF04409
  FFF043FC  59C508            movu.b  8[r12], r5
  FFF043FF  6105              cmp     #0, r5
  FFF04401  18                bne.s   loc_FFF04409  ; XREF OUT: 0xFFF04409:loc_FFF04409
  FFF04402  C7C604            mov.b   r6, 4[r12]
  FFF04405  F9C40801          mov.b   #1, 8[r12]
loc_FFF04409:
  ; XREF IN: 0xFFF043F6(Code_Near_Jump), 0xFFF043FA(Code_Near_Jump), 0xFFF04401(Code_Near_Jump)
  FFF04409  59C302            movu.b  2[r12], r3
  FFF0440C  4736              cmp     r3, r6
  FFF0440E  2818              bge.b   loc_FFF04426  ; XREF OUT: 0xFFF04426:loc_FFF04426
  FFF04410  6216              add     #1, r6
  FFF04412  5F64              movu.w  r6, r4
  FFF04414  FC1743            min     r4, r3
  FFF04417  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0441D  C383              mov.b   r3, [r8]
  FFF0441F  3D450A            mov.w   #0Ah, 0Ah[r4]
  FFF04422  6619              mov.l   #1, r9
  FFF04424  2E1D              bra.b   loc_FFF04441  ; XREF OUT: 0xFFF04441:loc_FFF04441
loc_FFF04426:
  ; XREF IN: 0xFFF0440E(Code_Near_Jump)
  FFF04426  59C508            movu.b  8[r12], r5
  FFF04429  6105              cmp     #0, r5
  FFF0442B  1C                bne.s   loc_FFF0442F  ; XREF OUT: 0xFFF0442F:loc_FFF0442F
  FFF0442C  C7C604            mov.b   r6, 4[r12]
loc_FFF0442F:
  ; XREF IN: 0xFFF0442B(Code_Near_Jump)
  FFF0442F  59C503            movu.b  3[r12], r5
  FFF04432  49C504            add     4[r12], r5
  FFF04435  6815              shlr    #1, r5
  FFF04437  C385              mov.b   r5, [r8]
  FFF04439  59C509            movu.b  9[r12], r5
  FFF0443C  6135              cmp     #3, r5
  FFF0443E  19                bne.s   loc_FFF04447  ; XREF OUT: 0xFFF04447:loc_FFF04447
  FFF0443F  661B              mov.l   #1, r11
loc_FFF04441:
  ; XREF IN: 0xFFF04424(Code_Near_Jump)
  FFF04441  6109              cmp     #0, r9
  FFF04443  2151              bne.b   loc_FFF04494  ; XREF OUT: 0xFFF04494:loc_FFF04494
  FFF04445  2E6E              bra.b   loc_FFF044B3  ; XREF OUT: 0xFFF044B3:loc_FFF044B3
loc_FFF04447:
  ; XREF IN: 0xFFF0443E(Code_Near_Jump)
  FFF04447  6215              add     #1, r5
  FFF04449  C7C509            mov.b   r5, 9[r12]
loc_FFF0444C:
  ; XREF IN: 0xFFF043C8(Code_Near_Jump)
  FFF0444C  59C409            movu.b  9[r12], r4
  FFF0444F  621A              add     #1, r10
  FFF04451  EF45              mov.l   r4, r5
  FFF04453  6415              and     #1, r5
  FFF04455  FF2275            add     r7, r5, r2
  FFF04458  5825              movu.b  [r2], r5
  FFF0445A  7153F0            add     #-10h, r5, r3
  FFF0445D  6124              cmp     #2, r4
  FFF0445F  2805              bge.b   loc_FFF04464  ; XREF OUT: 0xFFF04464:loc_FFF04464
  FFF04461  7153C0            add     #-40h, r5, r3
loc_FFF04464:
  ; XREF IN: 0xFFF0445F(Code_Near_Jump)
  FFF04464  FD744300          max     #0, r3
  FFF04468  6124              cmp     #2, r4
  FFF0446A  2806              bge.b   loc_FFF04470  ; XREF OUT: 0xFFF04470:loc_FFF04470
  FFF0446C  715440            add     #40h, r5, r4 ; '@'
  FFF0446F  0C                bra.s   loc_FFF04473  ; XREF OUT: 0xFFF04473:loc_FFF04473
loc_FFF04470:
  ; XREF IN: 0xFFF0446A(Code_Near_Jump)
  FFF04470  715410            add     #10h, r5, r4
loc_FFF04473:
  ; XREF IN: 0xFFF0446F(Code_Near_Jump)
  FFF04473  FD7854FF00        min     #0FFh, r4
  FFF04478  C7C402            mov.b   r4, 2[r12]
  FFF0447B  6605              mov.l   #0, r5
  FFF0447D  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF04483  D7C503            mov.w   r5, 6[r12]
  FFF04486  C7C508            mov.b   r5, 8[r12]
  FFF04489  C74A07            mov.b   r10, 7[r4]
  FFF0448C  3D4564            mov.w   #64h, 0Ah[r4] ; 'd'
  FFF0448F  C323              mov.b   r3, [r2]
  FFF04491  C7C303            mov.b   r3, 3[r12]
loc_FFF04494:
  ; XREF IN: 0xFFF04443(Code_Near_Jump)
  FFF04494  5876              movu.b  [r7], r6
  FFF04496  6601              mov.l   #0, r1
  FFF04498  39C1FE            bsr.w   sub_FFF04359  ; XREF OUT: 0xFFF04359:sub_FFF04359
  FFF0449B  C316              mov.b   r6, [r1]
  FFF0449D  B07E              movu.b  1[r7], r6
  FFF0449F  6611              mov.l   #1, r1
  FFF044A1  39B8FE            bsr.w   sub_FFF04359  ; XREF OUT: 0xFFF04359:sub_FFF04359
  FFF044A4  C316              mov.b   r6, [r1]
  FFF044A6  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF044AC  F057              bset    #7, [r5].b
  FFF044AE  F054              bset    #4, [r5].b
  FFF044B0  393903            bsr.w   sub_FFF047E9  ; XREF OUT: 0xFFF047E9:sub_FFF047E9
loc_FFF044B3:
  ; XREF IN: 0xFFF04445(Code_Near_Jump)
  FFF044B3  610B              cmp     #0, r11
  FFF044B5  2046              beq.b   loc_FFF044FB  ; XREF OUT: 0xFFF044FB:loc_FFF044FB
  FFF044B7  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF044BD  B8C5              movu.w  4[r4], r5
  FFF044BF  6621              mov.l   #2, r1
  FFF044C1  5DC203            movu.w  6[r12], r2
  FFF044C4  75555A            cmp     #5Ah, r5 ; 'Z'
  FFF044C7  290A              blt.b   loc_FFF044D1  ; XREF OUT: 0xFFF044D1:loc_FFF044D1
  FFF044C9  75555F            cmp     #5Fh, r5 ; '_'
  FFF044CC  2A05              bgt.b   loc_FFF044D1  ; XREF OUT: 0xFFF044D1:loc_FFF044D1
  FFF044CE  6615              mov.l   #1, r5
  FFF044D0  0B                bra.s   loc_FFF044D3  ; XREF OUT: 0xFFF044D3:loc_FFF044D3
loc_FFF044D1:
  ; XREF IN: 0xFFF044C7(Code_Near_Jump), 0xFFF044CC(Code_Near_Jump)
  FFF044D1  6625              mov.l   #2, r5
loc_FFF044D3:
  ; XREF IN: 0xFFF044D0(Code_Near_Jump)
  FFF044D3  EF54              mov.l   r5, r4
  FFF044D5  FB3221D50000      mov.l   #byte_D521, r3  ; XREF OUT: 0x0000D521:byte_D521
  FFF044DB  6334              mul     #3, r4
  FFF044DD  FED435            movu.w  [r4, r3], r5
  FFF044E0  4752              cmp     r5, r2
  FFF044E2  2B16              ble.b   loc_FFF044F8  ; XREF OUT: 0xFFF044F8:loc_FFF044F8
  FFF044E4  5876              movu.b  [r7], r6
  FFF044E6  6601              mov.l   #0, r1
  FFF044E8  3971FE            bsr.w   sub_FFF04359  ; XREF OUT: 0xFFF04359:sub_FFF04359
  FFF044EB  C316              mov.b   r6, [r1]
  FFF044ED  B07E              movu.b  1[r7], r6
  FFF044EF  6611              mov.l   #1, r1
  FFF044F1  3968FE            bsr.w   sub_FFF04359  ; XREF OUT: 0xFFF04359:sub_FFF04359
  FFF044F4  C316              mov.b   r6, [r1]
  FFF044F6  6611              mov.l   #1, r1
loc_FFF044F8:
  ; XREF IN: 0xFFF044E2(Code_Near_Jump)
  FFF044F8  390403            bsr.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
loc_FFF044FB:
  ; XREF IN: 0xFFF044B5(Code_Near_Jump)
  FFF044FB  3F6C07            rtsd    #1Ch, r6-r12
