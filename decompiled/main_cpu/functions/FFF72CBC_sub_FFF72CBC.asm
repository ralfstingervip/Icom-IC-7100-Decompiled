; ============================================================================
; Function: sub_FFF72CBC
; Address:  0xFFF72CBC - 0xFFF72E49 (size=397 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF73679 (sub_FFF73641) [Code_Near_Call]
;   <- 0xFFF73978 (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF748A2 (sub_FFF74874) [Code_Near_Call]
;   <- 0xFFF750DB (sub_FFF74EB4) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF7271A (sub_FFF7271A) [Code_Near_Call]
;   -> 0xFFF773BB (sub_FFF773BB) [Code_Near_Call]
;   -> 0xFFF72823 (sub_FFF72823) [Code_Near_Call]
;   -> 0xFFF72BE0 (sub_FFF72BE0) [Code_Near_Call]
;   -> 0xFFF773D6 (sub_FFF773D6) [Code_Near_Call]
;   -> 0xFFF7254A (sub_FFF7254A) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
; ============================================================================

sub_FFF72CBC:
  ; XREF IN: 0xFFF73679(Code_Near_Call), 0xFFF73978(Code_Near_Call), 0xFFF748A2(Code_Near_Call), 0xFFF750DB(Code_Near_Call)
  FFF72CBC  6E6D              pushm   r6-r13
  FFF72CBE  7100E4            add     #-1Ch, sp, sp
  FFF72CC1  ED0E10            mov.l   1Ch+arg_0[sp], r14
  FFF72CC4  660D              mov.l   #0, r13
  FFF72CC6  A184              mov.l   r4, 1Ch+var_4[sp]
  FFF72CC8  EF3B              mov.l   r3, r11
  FFF72CCA  EF2A              mov.l   r2, r10
  FFF72CCC  A109              mov.l   r1, 1Ch+var_8[sp]
  FFF72CCE  E30D              mov.l   r13, 1Ch+var_1C[sp]
  FFF72CD0  EFD8              mov.l   r13, r8
  FFF72CD2  F8E2FFFFFF7F      mov.l   #7FFFFFFFh, [r14]
  FFF72CD8  6103              cmp     #0, r3
  FFF72CDA  2026              beq.b   loc_FFF72D00  ; XREF OUT: 0xFFF72D00:loc_FFF72D00
  FFF72CDC  EF03              mov.l   sp, r3
  FFF72CDE  71B2FF            add     #-1, r11, r2
  FFF72CE1  EFA1              mov.l   r10, r1
  FFF72CE3  3937FA            bsr.w   sub_FFF7271A  ; XREF OUT: 0xFFF7271A:sub_FFF7271A
  FFF72CE6  711800            add     #0, r1, r8
  FFF72CE9  16                beq.s   loc_FFF72CEF  ; XREF OUT: 0xFFF72CEF:loc_FFF72CEF
  FFF72CEA  EF81              mov.l   r8, r1
  FFF72CEC  3F6D0F            rtsd    #3Ch, r6-r13 ; '<'
loc_FFF72CEF:
  ; XREF IN: 0xFFF72CE9(Code_Near_Jump)
  FFF72CEF  EC05              mov.l   1Ch+var_1C[sp], r5
  FFF72CF1  FB1AFDB9          mov.l   #-4603h, r1
  FFF72CF5  7405FFFFFF7F      cmp     #7FFFFFFFh, r5
  FFF72CFB  3A4B01            beq.w   loc_FFF72E46  ; XREF OUT: 0xFFF72E46:loc_FFF72E46
  FFF72CFE  2E24              bra.b   loc_FFF72D22  ; XREF OUT: 0xFFF72D22:loc_FFF72D22
loc_FFF72D00:
  ; XREF IN: 0xFFF72CDA(Code_Near_Jump)
  FFF72D00  610A              cmp     #0, r10
  FFF72D02  2020              beq.b   loc_FFF72D22  ; XREF OUT: 0xFFF72D22:loc_FFF72D22
  FFF72D04  EDA504            mov.l   10h[r10], r5
  FFF72D07  7DF5              btst    #1Fh, r5
  FFF72D09  2119              bne.b   loc_FFF72D22  ; XREF OUT: 0xFFF72D22:loc_FFF72D22
  FFF72D0B  ED0E10            mov.l   1Ch+arg_0[sp], r14
  FFF72D0E  E305              mov.l   r5, 1Ch+var_1C[sp]
  FFF72D10  E3E5              mov.l   r5, [r14]
  FFF72D12  ED0E06            mov.l   1Ch+var_4[sp], r14
  FFF72D15  661D              mov.l   #1, r13
  FFF72D17  621B              add     #1, r11
  FFF72D19  EFD1              mov.l   r13, r1
  FFF72D1B  611E              cmp     #1, r14
  FFF72D1D  2A05              bgt.b   loc_FFF72D22  ; XREF OUT: 0xFFF72D22:loc_FFF72D22
  FFF72D1F  382701            bra.w   loc_FFF72E46  ; XREF OUT: 0xFFF72E46:loc_FFF72E46
loc_FFF72D22:
  ; XREF IN: 0xFFF72CFE(Code_Near_Jump), 0xFFF72D02(Code_Near_Jump), 0xFFF72D09(Code_Near_Jump), 0xFFF72D1D(Code_Near_Jump)
  FFF72D22  A909              mov.l   1Ch+var_8[sp], r1
  FFF72D24  3E0100            mov.l   #0, 1Ch+var_18[sp]
  FFF72D27  ED191E            mov.l   78h[r1], r9
  FFF72D2A  05914600          bsr.a   sub_FFF773BB  ; XREF OUT: 0xFFF773BB:sub_FFF773BB
  FFF72D2E  38F500            bra.w   loc_FFF72E23  ; XREF OUT: 0xFFF72E23:loc_FFF72E23
loc_FFF72D31:
  ; XREF IN: 0xFFF72E29(Code_Near_Jump)
  FFF72D31  ED9527            mov.l   9Ch[r9], r5
  FFF72D34  6105              cmp     #0, r5
  FFF72D36  2A0F              bgt.b   loc_FFF72D45  ; XREF OUT: 0xFFF72D45:loc_FFF72D45
  FFF72D38  A909              mov.l   1Ch+var_8[sp], r1
  FFF72D3A  39E9FA            bsr.w   sub_FFF72823  ; XREF OUT: 0xFFF72823:sub_FFF72823
  FFF72D3D  711800            add     #0, r1, r8
  FFF72D40  2805              bge.b   loc_FFF72D45  ; XREF OUT: 0xFFF72D45:loc_FFF72D45
  FFF72D42  38EA00            bra.w   loc_FFF72E2C  ; XREF OUT: 0xFFF72E2C:loc_FFF72E2C
loc_FFF72D45:
  ; XREF IN: 0xFFF72D36(Code_Near_Jump), 0xFFF72D40(Code_Near_Jump)
  FFF72D45  ED9527            mov.l   9Ch[r9], r5
  FFF72D48  6105              cmp     #0, r5
  FFF72D4A  2A09              bgt.b   loc_FFF72D53  ; XREF OUT: 0xFFF72D53:loc_FFF72D53
  FFF72D4C  FB8AEFB9          mov.l   #-4611h, r8
  FFF72D50  38DC00            bra.w   loc_FFF72E2C  ; XREF OUT: 0xFFF72E2C:loc_FFF72E2C
loc_FFF72D53:
  ; XREF IN: 0xFFF72D4A(Code_Near_Jump)
  FFF72D53  ED9328            mov.l   0A0h[r9], r3
  FFF72D56  7294A800          add     #0A8h, r9, r4
  FFF72D5A  FE634C            mov.l   [r3, r4], r12
  FFF72D5D  610D              cmp     #0, r13
  FFF72D5F  1F                bne.s   loc_FFF72D66  ; XREF OUT: 0xFFF72D66:loc_FFF72D66
  FFF72D60  ED0E10            mov.l   1Ch+arg_0[sp], r14
  FFF72D63  E3EC              mov.l   r12, [r14]
  FFF72D65  0A                bra.s   loc_FFF72D6F  ; XREF OUT: 0xFFF72D6F:loc_FFF72D6F
loc_FFF72D66:
  ; XREF IN: 0xFFF72D5F(Code_Near_Jump)
  FFF72D66  EC04              mov.l   1Ch+var_1C[sp], r4
  FFF72D68  6214              add     #1, r4
  FFF72D6A  474C              cmp     r4, r12
  FFF72D6C  3BC000            bne.w   loc_FFF72E2C  ; XREF OUT: 0xFFF72E2C:loc_FFF72E2C
loc_FFF72D6F:
  ; XREF IN: 0xFFF72D65(Code_Near_Jump)
  FFF72D6F  ED0F05            mov.l   1Ch+var_8[sp], r15
  FFF72D72  EDF514            mov.l   50h[r15], r5
  FFF72D75  6015              sub     #1, r5
  FFF72D77  E7F514            mov.l   r5, 50h[r15]
  FFF72D7A  E7F515            mov.l   r5, 54h[r15]
  FFF72D7D  ED9527            mov.l   9Ch[r9], r5
  FFF72D80  6015              sub     #1, r5
  FFF72D82  E79527            mov.l   r5, 9Ch[r9]
  FFF72D85  ED9528            mov.l   0A0h[r9], r5
  FFF72D88  6215              add     #1, r5
  FFF72D8A  E79528            mov.l   r5, 0A0h[r9]
  FFF72D8D  755510            cmp     #10h, r5
  FFF72D90  2906              blt.b   loc_FFF72D96  ; XREF OUT: 0xFFF72D96:loc_FFF72D96
  FFF72D92  F9962800          mov.l   #0, 0A0h[r9]
loc_FFF72D96:
  ; XREF IN: 0xFFF72D90(Code_Near_Jump)
  FFF72D96  ED951C            mov.l   70h[r9], r5
  FFF72D99  6135              cmp     #3, r5
  FFF72D9B  210F              bne.b   loc_FFF72DAA  ; XREF OUT: 0xFFF72DAA:loc_FFF72DAA
  FFF72D9D  5D950D            movu.w  1Ah[r9], r5
  FFF72DA0  7C75              btst    #7, r5
  FFF72DA2  10                beq.s   loc_FFF72DAA  ; XREF OUT: 0xFFF72DAA:loc_FFF72DAA
  FFF72DA3  64F5              and     #0Fh, r5
  FFF72DA5  EF57              mov.l   r5, r7
  FFF72DA7  6616              mov.l   #1, r6
  FFF72DA9  0A                bra.s   loc_FFF72DB3  ; XREF OUT: 0xFFF72DB3:loc_FFF72DB3
loc_FFF72DAA:
  ; XREF IN: 0xFFF72D9B(Code_Near_Jump), 0xFFF72DA2(Code_Near_Jump)
  FFF72DAA  6607              mov.l   #0, r7
  FFF72DAC  59960B            movu.b  0Bh[r9], r6
loc_FFF72DAF:
  ; XREF IN: 0xFFF72DCD(Code_Near_Jump)
  FFF72DAF  6106              cmp     #0, r6
  FFF72DB1  2B1E              ble.b   loc_FFF72DCF  ; XREF OUT: 0xFFF72DCF:loc_FFF72DCF
loc_FFF72DB3:
  ; XREF IN: 0xFFF72DA9(Code_Near_Jump)
  FFF72DB3  6016              sub     #1, r6
  FFF72DB5  7EA7              push.l  r7
  FFF72DB7  A981              mov.l   20h+var_8[sp], r1
  FFF72DB9  A80A              mov.l   20h+var_1C[sp], r2
  FFF72DBB  710408            add     #20h+var_18, sp, r4
  FFF72DBE  EFC3              mov.l   r12, r3
  FFF72DC0  3920FE            bsr.w   sub_FFF72BE0  ; XREF OUT: 0xFFF72BE0:sub_FFF72BE0
  FFF72DC3  6240              add     #4, sp
  FFF72DC5  EF18              mov.l   r1, r8
  FFF72DC7  6217              add     #1, r7
  FFF72DC9  6101              cmp     #0, r1
  FFF72DCB  2961              blt.b   loc_FFF72E2C  ; XREF OUT: 0xFFF72E2C:loc_FFF72E2C
  FFF72DCD  2EE2              bra.b   loc_FFF72DAF  ; XREF OUT: 0xFFF72DAF:loc_FFF72DAF
loc_FFF72DCF:
  ; XREF IN: 0xFFF72DB1(Code_Near_Jump)
  FFF72DCF  610A              cmp     #0, r10
  FFF72DD1  204C              beq.b   loc_FFF72E1D  ; XREF OUT: 0xFFF72E1D:loc_FFF72E1D
  FFF72DD3  EDA504            mov.l   10h[r10], r5
  FFF72DD6  7DF5              btst    #1Fh, r5
  FFF72DD8  201D              beq.b   loc_FFF72DF5  ; XREF OUT: 0xFFF72DF5:loc_FFF72DF5
  FFF72DDA  A909              mov.l   1Ch+var_8[sp], r1
  FFF72DDC  05FA4500          bsr.a   sub_FFF773D6  ; XREF OUT: 0xFFF773D6:sub_FFF773D6
  FFF72DE0  EFA1              mov.l   r10, r1
  FFF72DE2  EFC2              mov.l   r12, r2
  FFF72DE4  3966F7            bsr.w   sub_FFF7254A  ; XREF OUT: 0xFFF7254A:sub_FFF7254A
  FFF72DE7  EF18              mov.l   r1, r8
  FFF72DE9  A909              mov.l   1Ch+var_8[sp], r1
  FFF72DEB  05D04500          bsr.a   sub_FFF773BB  ; XREF OUT: 0xFFF773BB:sub_FFF773BB
  FFF72DEF  6108              cmp     #0, r8
  FFF72DF1  293B              blt.b   loc_FFF72E2C  ; XREF OUT: 0xFFF72E2C:loc_FFF72E2C
  FFF72DF3  2E2A              bra.b   loc_FFF72E1D  ; XREF OUT: 0xFFF72E1D:loc_FFF72E1D
loc_FFF72DF5:
  ; XREF IN: 0xFFF72DD8(Code_Near_Jump)
  FFF72DF5  EDA40B            mov.l   2Ch[r10], r4
  FFF72DF8  EDA50A            mov.l   28h[r10], r5
  FFF72DFB  4B45              add     r4, r5
  FFF72DFD  47B5              cmp     r11, r5
  FFF72DFF  1D                bne.s   loc_FFF72E04  ; XREF OUT: 0xFFF72E04:loc_FFF72E04
  FFF72E00  6144              cmp     #4, r4
  FFF72E02  230C              bltu.b  loc_FFF72E0E  ; XREF OUT: 0xFFF72E0E:loc_FFF72E0E
loc_FFF72E04:
  ; XREF IN: 0xFFF72DFF(Code_Near_Jump)
  FFF72E04  F9A60B00          mov.l   #0, 2Ch[r10]
  FFF72E08  E7AB0A            mov.l   r11, 28h[r10]
  FFF72E0B  EDA40B            mov.l   2Ch[r10], r4
loc_FFF72E0E:
  ; XREF IN: 0xFFF72E02(Code_Near_Jump)
  FFF72E0E  EDA30C            mov.l   30h[r10], r3
  FFF72E11  714501            add     #1, r4, r5
  FFF72E14  6C24              shll    #2, r4
  FFF72E16  4B43              add     r4, r3
  FFF72E18  E7A50B            mov.l   r5, 2Ch[r10]
  FFF72E1B  E33C              mov.l   r12, [r3]
loc_FFF72E1D:
  ; XREF IN: 0xFFF72DD1(Code_Near_Jump), 0xFFF72DF3(Code_Near_Jump)
  FFF72E1D  E30C              mov.l   r12, 1Ch+var_1C[sp]
  FFF72E1F  621B              add     #1, r11
  FFF72E21  621D              add     #1, r13
loc_FFF72E23:
  ; XREF IN: 0xFFF72D2E(Code_Near_Jump)
  FFF72E23  06850D06          cmp     1Ch+var_4[sp].l, r13
  FFF72E27  2805              bge.b   loc_FFF72E2C  ; XREF OUT: 0xFFF72E2C:loc_FFF72E2C
  FFF72E29  3808FF            bra.w   loc_FFF72D31  ; XREF OUT: 0xFFF72D31:loc_FFF72D31
loc_FFF72E2C:
  ; XREF IN: 0xFFF72D42(Code_Near_Jump), 0xFFF72D50(Code_Near_Jump), 0xFFF72D6C(Code_Near_Jump), 0xFFF72DCB(Code_Near_Jump), 0xFFF72DF1(Code_Near_Jump), 0xFFF72E27(Code_Near_Jump)
  FFF72E2C  A80D              mov.l   1Ch+var_18[sp], r5
  FFF72E2E  6105              cmp     #0, r5
  FFF72E30  11                beq.s   loc_FFF72E39  ; XREF OUT: 0xFFF72E39:loc_FFF72E39
  FFF72E31  710104            add     #1Ch+var_18, sp, r1
  FFF72E34  3932F2            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF72E37  EF18              mov.l   r1, r8
loc_FFF72E39:
  ; XREF IN: 0xFFF72E30(Code_Near_Jump)
  FFF72E39  A909              mov.l   1Ch+var_8[sp], r1
  FFF72E3B  059B4500          bsr.a   sub_FFF773D6  ; XREF OUT: 0xFFF773D6:sub_FFF773D6
  FFF72E3F  EFD1              mov.l   r13, r1
  FFF72E41  610D              cmp     #0, r13
  FFF72E43  1B                bne.s   loc_FFF72E46  ; XREF OUT: 0xFFF72E46:loc_FFF72E46
  FFF72E44  EF81              mov.l   r8, r1
loc_FFF72E46:
  ; XREF IN: 0xFFF72CFB(Code_Near_Jump), 0xFFF72D1F(Code_Near_Jump), 0xFFF72E43(Code_Near_Jump)
  FFF72E46  3F6D0F            rtsd    #3Ch, r6-r13
