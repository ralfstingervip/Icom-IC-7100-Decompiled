; ============================================================================
; Function: sub_FFF738C0
; Address:  0xFFF738C0 - 0xFFF73AF6 (size=566 bytes, chunks=1)
; Callees (16):
;   -> 0xFFF77479 (sub_FFF77479) [Code_Near_Call]
;   -> 0xFFF77EE7 (sub_FFF77EE7) [Code_Near_Call]
;   -> 0xFFF736DD (sub_FFF736DD) [Code_Near_Call]
;   -> 0xFFF72CBC (sub_FFF72CBC) [Code_Near_Call]
;   -> 0xFFF7A5B1 (sub_FFF7A5B1) [Code_Near_Call]
;   -> 0xFFF72771 (sub_FFF72771) [Code_Near_Call]
;   -> 0xFFF7704D (sub_FFF7704D) [Code_Near_Call]
;   -> 0xFFF77924 (sub_FFF77924) [Code_Near_Call]
;   -> 0xFFF77385 (sub_FFF77385) [Code_Near_Call]
;   -> 0xFFF7A572 (sub_FFF7A572) [Code_Near_Call]
;   -> 0xFFF773A0 (sub_FFF773A0) [Code_Near_Call]
;   -> 0xFFF7736E (sub_FFF7736E) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
;   -> 0xFFF7302B (sub_FFF7302B) [Code_Near_Call]
;   -> 0xFFF725A8 (sub_FFF725A8) [Code_Near_Call]
;   -> 0xFFF774A0 (sub_FFF774A0) [Code_Near_Call]
; ============================================================================

sub_FFF738C0:
  ; XREF IN: 0xFFF87DE8(Data_Offset)
  FFF738C0  6E6D              pushm   r6-r13
  FFF738C2  7100DC            add     #-24h, sp, sp
  FFF738C5  ED1F0D            mov.l   34h[r1], r15
  FFF738C8  6608              mov.l   #0, r8
  FFF738CA  EDFB1E            mov.l   78h[r15], r11
  FFF738CD  E70801            mov.l   r8, 24h+var_20[sp]
  FFF738D0  5815              movu.b  [r1], r5
  FFF738D2  A184              mov.l   r4, 24h+var_C[sp]
  FFF738D4  EF3A              mov.l   r3, r10
  FFF738D6  EF2D              mov.l   r2, r13
  FFF738D8  EF17              mov.l   r1, r7
  FFF738DA  E70F07            mov.l   r15, 24h+var_8[sp]
  FFF738DD  6125              cmp     #2, r5
  FFF738DF  3A0D02            beq.w   loc_FFF73AEC  ; XREF OUT: 0xFFF73AEC:loc_FFF73AEC
  FFF738E2  5DF502            movu.w  4[r15], r5
  FFF738E5  7C05              btst    #0, r5
  FFF738E7  3B0502            bne.w   loc_FFF73AEC  ; XREF OUT: 0xFFF73AEC:loc_FFF73AEC
  FFF738EA  ED0E12            mov.l   24h+arg_0[sp], r14
  FFF738ED  6601              mov.l   #0, r1
  FFF738EF  610E              cmp     #0, r14
  FFF738F1  2A05              bgt.b   loc_FFF738F6  ; XREF OUT: 0xFFF738F6:loc_FFF738F6
  FFF738F3  380002            bra.w   loc_FFF73AF3  ; XREF OUT: 0xFFF73AF3:loc_FFF73AF3
loc_FFF738F6:
  ; XREF IN: 0xFFF738F1(Code_Near_Jump)
  FFF738F6  EF71              mov.l   r7, r1
  FFF738F8  05813B00          bsr.a   sub_FFF77479  ; XREF OUT: 0xFFF77479:sub_FFF77479
  FFF738FC  EF71              mov.l   r7, r1
  FFF738FE  05E94500          bsr.a   sub_FFF77EE7  ; XREF OUT: 0xFFF77EE7:sub_FFF77EE7
  FFF73902  A97B              mov.l   14h[r7], r3
  FFF73904  EDB222            mov.l   88h[r11], r2
  FFF73907  EDB51E            mov.l   78h[r11], r5
  FFF7390A  EF39              mov.l   r3, r9
  FFF7390C  FD6159            shar    r5, r9
  FFF7390F  712CFF            add     #-1, r2, r12
  FFF73912  A202              mov.l   r2, 24h+var_4[sp]
  FFF73914  533C              and     r3, r12
  FFF73916  47D9              cmp     r13, r9
  FFF73918  2205              bgeu.b  loc_FFF7391D  ; XREF OUT: 0xFFF7391D:loc_FFF7391D
  FFF7391A  38C501            bra.w   loc_FFF73ADF  ; XREF OUT: 0xFFF73ADF:loc_FFF73ADF
loc_FFF7391D:
  ; XREF IN: 0xFFF73918(Code_Near_Jump)
  FFF7391D  47D9              cmp     r13, r9
  FFF7391F  18                bne.s   loc_FFF73927  ; XREF OUT: 0xFFF73927:loc_FFF73927
  FFF73920  47CA              cmp     r12, r10
  FFF73922  2505              bleu.b  loc_FFF73927  ; XREF OUT: 0xFFF73927:loc_FFF73927
  FFF73924  38BB01            bra.w   loc_FFF73ADF  ; XREF OUT: 0xFFF73ADF:loc_FFF73ADF
loc_FFF73927:
  ; XREF IN: 0xFFF7391F(Code_Near_Jump), 0xFFF73922(Code_Near_Jump)
  FFF73927  AC8D              mov.l   24h+arg_4[sp], r5
  FFF73929  7CD5              btst    #0Dh, r5
  FFF7392B  2023              beq.b   loc_FFF7394E  ; XREF OUT: 0xFFF7394E:loc_FFF7394E
  FFF7392D  610A              cmp     #0, r10
  FFF7392F  211F              bne.b   loc_FFF7394E  ; XREF OUT: 0xFFF7394E:loc_FFF7394E
  FFF73931  ED0E12            mov.l   24h+arg_0[sp], r14
  FFF73934  06850E08          cmp     24h+var_4[sp].l, r14
  FFF73938  2916              blt.b   loc_FFF7394E  ; XREF OUT: 0xFFF7394E:loc_FFF7394E
  FFF7393A  6625              mov.l   #2, r5
  FFF7393C  7EA5              push.l  r5
  FFF7393E  A98B              mov.l   28h+var_C[sp], r3
  FFF73940  AC8C              mov.l   28h+arg_0[sp], r4
  FFF73942  EF71              mov.l   r7, r1
  FFF73944  EFD2              mov.l   r13, r2
  FFF73946  3997FD            bsr.w   sub_FFF736DD  ; XREF OUT: 0xFFF736DD:sub_FFF736DD
  FFF73949  6240              add     #4, sp
  FFF7394B  389101            bra.w   loc_FFF73ADC  ; XREF OUT: 0xFFF73ADC:loc_FFF73ADC
loc_FFF7394E:
  ; XREF IN: 0xFFF7392B(Code_Near_Jump), 0xFFF7392F(Code_Near_Jump), 0xFFF73938(Code_Near_Jump)
  FFF7394E  47D9              cmp     r13, r9
  FFF73950  245A              bgtu.b  loc_FFF739AA  ; XREF OUT: 0xFFF739AA:loc_FFF739AA
  FFF73952  EDB521            mov.l   84h[r11], r5
  FFF73955  6015              sub     #1, r5
  FFF73957  FC3353            tst     r5, r3
  FFF7395A  2150              bne.b   loc_FFF739AA  ; XREF OUT: 0xFFF739AA:loc_FFF739AA
  FFF7395C  A975              mov.l   10h[r7], r5
  FFF7395E  7DF5              btst    #1Fh, r5
  FFF73960  1D                bne.s   loc_FFF73965  ; XREF OUT: 0xFFF73965:loc_FFF73965
  FFF73961  6109              cmp     #0, r9
  FFF73963  2047              beq.b   loc_FFF739AA  ; XREF OUT: 0xFFF739AA:loc_FFF739AA
loc_FFF73965:
  ; XREF IN: 0xFFF73960(Code_Near_Jump)
  FFF73965  710504            add     #24h+var_20, sp, r5
  FFF73968  7EA5              push.l  r5
  FFF7396A  EDB520            mov.l   80h[r11], r5
  FFF7396D  EF93              mov.l   r9, r3
  FFF7396F  AA01              mov.l   28h+var_8[sp], r1
  FFF73971  FD6053            shlr    r5, r3
  FFF73974  6614              mov.l   #1, r4
  FFF73976  EF72              mov.l   r7, r2
  FFF73978  3944F3            bsr.w   sub_FFF72CBC  ; XREF OUT: 0xFFF72CBC:sub_FFF72CBC
  FFF7397B  6240              add     #4, sp
  FFF7397D  EF16              mov.l   r1, r6
  FFF7397F  71711C            add     #1Ch, r7, r1
  FFF73982  052F6C00          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF73986  E5770708          mov.l   1Ch[r7], 20h[r7]
  FFF7398A  B87D              movu.w  2[r7], r5
  FFF7398C  6565              or      #6, r5
  FFF7398E  907D              mov.w   r5, 2[r7]
  FFF73990  6106              cmp     #0, r6
  FFF73992  2805              bge.b   loc_FFF73997  ; XREF OUT: 0xFFF73997:loc_FFF73997
  FFF73994  384F01            bra.w   loc_FFF73AE3  ; XREF OUT: 0xFFF73AE3:loc_FFF73AE3
loc_FFF73997:
  ; XREF IN: 0xFFF73992(Code_Near_Jump)
  FFF73997  A80C              mov.l   24h+var_20[sp], r4
  FFF73999  EDB520            mov.l   80h[r11], r5
  FFF7399C  6024              sub     #2, r4
  FFF7399E  EDB224            mov.l   90h[r11], r2
  FFF739A1  FD6254            shll    r5, r4
  FFF739A4  4B42              add     r4, r2
  FFF739A6  E302              mov.l   r2, 24h+var_24[sp]
  FFF739A8  2E1F              bra.b   loc_FFF739C7  ; XREF OUT: 0xFFF739C7:loc_FFF739C7
loc_FFF739AA:
  ; XREF IN: 0xFFF73950(Code_Near_Jump), 0xFFF7395A(Code_Near_Jump), 0xFFF73963(Code_Near_Jump)
  FFF739AA  EF03              mov.l   sp, r3
  FFF739AC  EF71              mov.l   r7, r1
  FFF739AE  EFD2              mov.l   r13, r2
  FFF739B0  39C1ED            bsr.w   sub_FFF72771  ; XREF OUT: 0xFFF72771:sub_FFF72771
  FFF739B3  6101              cmp     #0, r1
  FFF739B5  2805              bge.b   loc_FFF739BA  ; XREF OUT: 0xFFF739BA:loc_FFF739BA
  FFF739B7  382501            bra.w   loc_FFF73ADC  ; XREF OUT: 0xFFF73ADC:loc_FFF73ADC
loc_FFF739BA:
  ; XREF IN: 0xFFF739B5(Code_Near_Jump)
  FFF739BA  EC02              mov.l   24h+var_24[sp], r2
  FFF739BC  7502FF            cmp     #-1, r2
  FFF739BF  18                bne.s   loc_FFF739C7  ; XREF OUT: 0xFFF739C7:loc_FFF739C7
  FFF739C0  FB6AFDB9          mov.l   #-4603h, r6
  FFF739C4  381F01            bra.w   loc_FFF73AE3  ; XREF OUT: 0xFFF73AE3:loc_FFF73AE3
loc_FFF739C7:
  ; XREF IN: 0xFFF739A8(Code_Near_Jump), 0xFFF739BF(Code_Near_Jump)
  FFF739C7  3E0200            mov.l   #0, 24h+var_1C[sp]
  FFF739CA  EDB422            mov.l   88h[r11], r4
  FFF739CD  610A              cmp     #0, r10
  FFF739CF  2137              bne.b   loc_FFF73A06  ; XREF OUT: 0xFFF73A06:loc_FFF73A06
  FFF739D1  ED0E12            mov.l   24h+arg_0[sp], r14
  FFF739D4  06850E08          cmp     24h+var_4[sp].l, r14
  FFF739D8  280C              bge.b   loc_FFF739E4  ; XREF OUT: 0xFFF739E4:loc_FFF739E4
  FFF739DA  47D9              cmp     r13, r9
  FFF739DC  242A              bgtu.b  loc_FFF73A06  ; XREF OUT: 0xFFF73A06:loc_FFF73A06
  FFF739DE  AC85              mov.l   24h+arg_0[sp], r5
  FFF739E0  47C5              cmp     r12, r5
  FFF739E2  2324              bltu.b  loc_FFF73A06  ; XREF OUT: 0xFFF73A06:loc_FFF73A06
loc_FFF739E4:
  ; XREF IN: 0xFFF739D8(Code_Near_Jump)
  FFF739E4  710508            add     #24h+var_1C, sp, r5
  FFF739E7  7EA5              push.l  r5
  FFF739E9  AA01              mov.l   28h+var_8[sp], r1
  FFF739EB  6663              mov.l   #6, r3
  FFF739ED  05603600          bsr.a   sub_FFF7704D  ; XREF OUT: 0xFFF7704D:sub_FFF7704D
  FFF739F1  6240              add     #4, sp
  FFF739F3  6101              cmp     #0, r1
  FFF739F5  12                beq.s   loc_FFF739FF  ; XREF OUT: 0xFFF739FF:loc_FFF739FF
  FFF739F6  EF16              mov.l   r1, r6
  FFF739F8  7601F3B9          cmp     #-460Dh, r1
  FFF739FC  3BA700            bne.w   loc_FFF73AA3  ; XREF OUT: 0xFFF73AA3:loc_FFF73AA3
loc_FFF739FF:
  ; XREF IN: 0xFFF739F5(Code_Near_Jump)
  FFF739FF  ED0804            mov.l   24h+var_14[sp], r8
  FFF73A02  EF86              mov.l   r8, r6
  FFF73A04  2E19              bra.b   loc_FFF73A1D  ; XREF OUT: 0xFFF73A1D:loc_FFF73A1D
loc_FFF73A06:
  ; XREF IN: 0xFFF739CF(Code_Near_Jump), 0xFFF739DC(Code_Near_Jump), 0xFFF739E2(Code_Near_Jump)
  FFF73A06  710508            add     #24h+var_1C, sp, r5
  FFF73A09  7EA5              push.l  r5
  FFF73A0B  AA01              mov.l   28h+var_8[sp], r1
  FFF73A0D  6623              mov.l   #2, r3
  FFF73A0F  05153F00          bsr.a   sub_FFF77924  ; XREF OUT: 0xFFF77924:sub_FFF77924
  FFF73A13  6240              add     #4, sp
  FFF73A15  711600            add     #0, r1, r6
  FFF73A18  2805              bge.b   loc_FFF73A1D  ; XREF OUT: 0xFFF73A1D:loc_FFF73A1D
  FFF73A1A  388900            bra.w   loc_FFF73AA3  ; XREF OUT: 0xFFF73AA3:loc_FFF73AA3
loc_FFF73A1D:
  ; XREF IN: 0xFFF73A04(Code_Near_Jump), 0xFFF73A18(Code_Near_Jump)
  FFF73A1D  06A1050608        min     24h+var_4[sp].l, r6
  FFF73A22  43A6              sub     r10, r6
  FFF73A24  6106              cmp     #0, r6
  FFF73A26  2A06              bgt.b   loc_FFF73A2C  ; XREF OUT: 0xFFF73A2C:loc_FFF73A2C
  FFF73A28  6606              mov.l   #0, r6
  FFF73A2A  2E64              bra.b   loc_FFF73A8E  ; XREF OUT: 0xFFF73A8E:loc_FFF73A8E
loc_FFF73A2C:
  ; XREF IN: 0xFFF73A26(Code_Near_Jump)
  FFF73A2C  710108            add     #24h+var_1C, sp, r1
  FFF73A2F  05563900          bsr.a   sub_FFF77385  ; XREF OUT: 0xFFF77385:sub_FFF77385
  FFF73A33  AC83              mov.l   24h+arg_0[sp], r3
  FFF73A35  A889              mov.l   24h+var_18[sp], r1
  FFF73A37  A982              mov.l   24h+var_C[sp], r2
  FFF73A39  FC1763            min     r6, r3
  FFF73A3C  4BA1              add     r10, r1
  FFF73A3E  05346B00          bsr.a   sub_FFF7A572  ; XREF OUT: 0xFFF7A572:sub_FFF7A572
  FFF73A42  711600            add     #0, r1, r6
  FFF73A45  2911              blt.b   loc_FFF73A56  ; XREF OUT: 0xFFF73A56:loc_FFF73A56
  FFF73A47  4768              cmp     r6, r8
  FFF73A49  2B0D              ble.b   loc_FFF73A56  ; XREF OUT: 0xFFF73A56:loc_FFF73A56
  FFF73A4B  A889              mov.l   24h+var_18[sp], r1
  FFF73A4D  FF0368            sub     r6, r8, r3
  FFF73A50  4B61              add     r6, r1
  FFF73A52  6602              mov.l   #0, r2
  FFF73A54  7F88              sstr.b
loc_FFF73A56:
  ; XREF IN: 0xFFF73A45(Code_Near_Jump), 0xFFF73A49(Code_Near_Jump)
  FFF73A56  710108            add     #24h+var_1C, sp, r1
  FFF73A59  FB2A0004          mov.l   #400h, r2
  FFF73A5D  05433900          bsr.a   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
  FFF73A61  71711C            add     #1Ch, r7, r1
  FFF73A64  054D6B00          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF73A68  E5770708          mov.l   1Ch[r7], 20h[r7]
  FFF73A6C  B87D              movu.w  2[r7], r5
  FFF73A6E  65E5              or      #0Eh, r5
  FFF73A70  907D              mov.w   r5, 2[r7]
  FFF73A72  6106              cmp     #0, r6
  FFF73A74  292F              blt.b   loc_FFF73AA3  ; XREF OUT: 0xFFF73AA3:loc_FFF73AA3
  FFF73A76  4B6A              add     r6, r10
  FFF73A78  47D9              cmp     r13, r9
  FFF73A7A  2114              bne.b   loc_FFF73A8E  ; XREF OUT: 0xFFF73A8E:loc_FFF73A8E
  FFF73A7C  47CA              cmp     r12, r10
  FFF73A7E  2510              bleu.b  loc_FFF73A8E  ; XREF OUT: 0xFFF73A8E:loc_FFF73A8E
  FFF73A80  ED0F07            mov.l   24h+var_8[sp], r15
  FFF73A83  59F446            movu.b  46h[r15], r4
  FFF73A86  FD6249            shll    r4, r9
  FFF73A89  4BA9              add     r10, r9
  FFF73A8B  E77905            mov.l   r9, 14h[r7]
loc_FFF73A8E:
  ; XREF IN: 0xFFF73A2A(Code_Near_Jump), 0xFFF73A7A(Code_Near_Jump), 0xFFF73A7E(Code_Near_Jump)
  FFF73A8E  710108            add     #24h+var_1C, sp, r1
  FFF73A91  6602              mov.l   #0, r2
  FFF73A93  05DB3800          bsr.a   sub_FFF7736E  ; XREF OUT: 0xFFF7736E:sub_FFF7736E
  FFF73A97  710108            add     #24h+var_1C, sp, r1
  FFF73A9A  39CCE5            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF73A9D  6101              cmp     #0, r1
  FFF73A9F  293D              blt.b   loc_FFF73ADC  ; XREF OUT: 0xFFF73ADC:loc_FFF73ADC
  FFF73AA1  2E42              bra.b   loc_FFF73AE3  ; XREF OUT: 0xFFF73AE3:loc_FFF73AE3
loc_FFF73AA3:
  ; XREF IN: 0xFFF739FC(Code_Near_Jump), 0xFFF73A1A(Code_Near_Jump), 0xFFF73A74(Code_Near_Jump)
  FFF73AA3  47D9              cmp     r13, r9
  FFF73AA5  2127              bne.b   loc_FFF73ACC  ; XREF OUT: 0xFFF73ACC:loc_FFF73ACC
  FFF73AA7  EDB521            mov.l   84h[r11], r5
  FFF73AAA  6015              sub     #1, r5
  FFF73AAC  06A10C7505        tst     14h[r7].l, r5
  FFF73AB1  211B              bne.b   loc_FFF73ACC  ; XREF OUT: 0xFFF73ACC:loc_FFF73ACC
  FFF73AB3  EDB520            mov.l   80h[r11], r5
  FFF73AB6  EF94              mov.l   r9, r4
  FFF73AB8  A80A              mov.l   24h+var_20[sp], r2
  FFF73ABA  FD6054            shlr    r5, r4
  FFF73ABD  6613              mov.l   #1, r3
  FFF73ABF  EF71              mov.l   r7, r1
  FFF73AC1  396AF5            bsr.w   sub_FFF7302B  ; XREF OUT: 0xFFF7302B:sub_FFF7302B
  FFF73AC4  6109              cmp     #0, r9
  FFF73AC6  1E                bne.s   loc_FFF73ACC  ; XREF OUT: 0xFFF73ACC:loc_FFF73ACC
  FFF73AC7  EF71              mov.l   r7, r1
  FFF73AC9  39DFEA            bsr.w   sub_FFF725A8  ; XREF OUT: 0xFFF725A8:sub_FFF725A8
loc_FFF73ACC:
  ; XREF IN: 0xFFF73AA5(Code_Near_Jump), 0xFFF73AB1(Code_Near_Jump), 0xFFF73AC6(Code_Near_Jump)
  FFF73ACC  710108            add     #24h+var_1C, sp, r1
  FFF73ACF  6612              mov.l   #1, r2
  FFF73AD1  059D3800          bsr.a   sub_FFF7736E  ; XREF OUT: 0xFFF7736E:sub_FFF7736E
  FFF73AD5  710108            add     #24h+var_1C, sp, r1
  FFF73AD8  398EE5            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF73ADB  08                bra.s   loc_FFF73AE3  ; XREF OUT: 0xFFF73AE3:loc_FFF73AE3
loc_FFF73ADC:
  ; XREF IN: 0xFFF7394B(Code_Near_Jump), 0xFFF739B7(Code_Near_Jump), 0xFFF73A9F(Code_Near_Jump)
  FFF73ADC  EF16              mov.l   r1, r6
  FFF73ADE  0D                bra.s   loc_FFF73AE3  ; XREF OUT: 0xFFF73AE3:loc_FFF73AE3
loc_FFF73ADF:
  ; XREF IN: 0xFFF7391A(Code_Near_Jump), 0xFFF73924(Code_Near_Jump)
  FFF73ADF  FB6AF0B9          mov.l   #-4610h, r6
loc_FFF73AE3:
  ; XREF IN: 0xFFF73994(Code_Near_Jump), 0xFFF739C4(Code_Near_Jump), 0xFFF73AA1(Code_Near_Jump), 0xFFF73ADB(Code_Near_Jump), 0xFFF73ADE(Code_Near_Jump)
  FFF73AE3  EF71              mov.l   r7, r1
  FFF73AE5  05BB3900          bsr.a   sub_FFF774A0  ; XREF OUT: 0xFFF774A0:sub_FFF774A0
  FFF73AE9  EF61              mov.l   r6, r1
  FFF73AEB  08                bra.s   loc_FFF73AF3  ; XREF OUT: 0xFFF73AF3:loc_FFF73AF3
loc_FFF73AEC:
  ; XREF IN: 0xFFF738DF(Code_Near_Jump), 0xFFF738E7(Code_Near_Jump)
  FFF73AEC  FB1AF9B9          mov.l   #-4607h, r1
  FFF73AF0  3F6D11            rtsd    #44h, r6-r13 ; 'D'
loc_FFF73AF3:
  ; XREF IN: 0xFFF738F3(Code_Near_Jump), 0xFFF73AEB(Code_Near_Jump)
  FFF73AF3  3F6D11            rtsd    #44h, r6-r13
