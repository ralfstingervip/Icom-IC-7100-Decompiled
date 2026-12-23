; ============================================================================
; Function: sub_FFF0911D
; Address:  0xFFF0911D - 0xFFF09993 (size=2166 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF099D2 (sub_FFF09993) [Code_Near_Call]
; Callees (29):
;   -> 0xFFF29B8A (sub_FFF29B8A) [Code_Near_Call]
;   -> 0xFFF0735C (sub_FFF0735C) [Code_Near_Call]
;   -> 0xFFF073EA (sub_FFF073EA) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF2C8C0 (sub_FFF2C8C0) [Code_Near_Call]
;   -> 0xFFF3C334 (sub_FFF3C334) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
;   -> 0xFFF3C35B (sub_FFF3C35B) [Code_Near_Call]
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF3BAA5 (sub_FFF3BAA5) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF316AD (sub_FFF316AD) [Code_Near_Call]
;   -> 0xFFF3BE02 (sub_FFF3BE02) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF55069 (sub_FFF55069) [Code_Near_Call]
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF1A995 (sub_FFF1A995) [Code_Near_Call]
;   -> 0xFFF082E7 (sub_FFF082E7) [Code_Near_Call]
;   -> 0xFFF1B4E3 (sub_FFF1B4E3) [Code_Near_Call]
;   -> 0xFFF2CBE2 (sub_FFF2CBE2) [Code_Near_Call]
;   -> 0xFFF1AAED (sub_FFF1AAED) [Code_Near_Call]
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Call]
;   -> 0xFFF4A2BD (sub_FFF4A2BD) [Code_Near_Call]
;   -> 0xFFF4FED7 (sub_FFF4FED7) [Code_Near_Call]
;   -> 0xFFF2BE08 (sub_FFF2BE08) [Code_Near_Call]
; ============================================================================

sub_FFF0911D:
  ; XREF IN: 0xFFF099D2(Code_Near_Call)
  FFF0911D  6E6A              pushm   r6-r10
  FFF0911F  7100B8            add     #-48h, sp, sp
  FFF09122  5F38              movu.w  r3, r8
  FFF09124  A282              mov.l   r2, 48h+var_20[sp]
  FFF09126  FB621C1DF8FF      mov.l   #unk_FFF81D1C, r6  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF0912C  FDC589            shll    #5, r8, r9
  FFF0912F  6022              sub     #2, r2
  FFF09131  A209              mov.l   r1, 48h+var_24[sp]
  FFF09133  4B69              add     r6, r9
  FFF09135  FB72C8890000      mov.l   #byte_89C8, r7  ; XREF OUT: 0x000089C8:byte_89C8
  FFF0913B  5B2F              movu.b  r2, r15
  FFF0913D  5B11              movu.b  r1, r1
  FFF0913F  A28B              mov.l   r3, 48h+var_1C[sp]
  FFF09141  D70816            mov.w   r8, 48h+var_1C[sp]
  FFF09144  E7090C            mov.l   r9, 48h+var_18[sp]
  FFF09147  F9043401          mov.b   #1, 48h+var_14[sp]
  FFF0914B  A387              mov.l   r7, 48h+var_10[sp]
  FFF0914D  C70F28            mov.b   r15, 48h+var_20[sp]
  FFF09150  6101              cmp     #0, r1
  FFF09152  2037              beq.b   loc_FFF09189  ; XREF OUT: 0xFFF09189:loc_FFF09189
  FFF09154  6111              cmp     #1, r1
  FFF09156  3A8600            beq.w   loc_FFF091DC  ; XREF OUT: 0xFFF091DC:loc_FFF091DC
  FFF09159  6121              cmp     #2, r1
  FFF0915B  3A9C04            beq.w   loc_FFF095F7  ; XREF OUT: 0xFFF095F7:loc_FFF095F7
  FFF0915E  6131              cmp     #3, r1
  FFF09160  3ADA04            beq.w   loc_FFF0963A  ; XREF OUT: 0xFFF0963A:loc_FFF0963A
  FFF09163  6161              cmp     #6, r1
  FFF09165  3A4E05            beq.w   loc_FFF096B3  ; XREF OUT: 0xFFF096B3:loc_FFF096B3
  FFF09168  6181              cmp     #8, r1
  FFF0916A  3A8C05            beq.w   loc_FFF096F6  ; XREF OUT: 0xFFF096F6:loc_FFF096F6
  FFF0916D  6191              cmp     #9, r1
  FFF0916F  3AF305            beq.w   loc_FFF09762  ; XREF OUT: 0xFFF09762:loc_FFF09762
  FFF09172  61A1              cmp     #0Ah, r1
  FFF09174  3A5106            beq.w   loc_FFF097C5  ; XREF OUT: 0xFFF097C5:loc_FFF097C5
  FFF09177  61B1              cmp     #0Bh, r1
  FFF09179  3A9C06            beq.w   loc_FFF09815  ; XREF OUT: 0xFFF09815:loc_FFF09815
  FFF0917C  61C1              cmp     #0Ch, r1
  FFF0917E  3A1507            beq.w   loc_FFF09893  ; XREF OUT: 0xFFF09893:loc_FFF09893
  FFF09181  61E1              cmp     #0Eh, r1
  FFF09183  3A7907            beq.w   loc_FFF098FC  ; XREF OUT: 0xFFF098FC:loc_FFF098FC
  FFF09186  38E107            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09189:
  ; XREF IN: 0xFFF09152(Code_Near_Jump)
  FFF09189  611F              cmp     #1, r15
  FFF0918B  2B05              ble.b   loc_FFF09190  ; XREF OUT: 0xFFF09190:loc_FFF09190
  FFF0918D  38DA07            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09190:
  ; XREF IN: 0xFFF0918B(Code_Near_Jump)
  FFF09190  FB3235C30000      mov.l   #byte_C335, r3  ; XREF OUT: 0x0000C335:byte_C335
  FFF09196  5935B8            movu.b  0B8h[r3], r5
  FFF09199  6115              cmp     #1, r5
  FFF0919B  10                beq.s   loc_FFF091A3  ; XREF OUT: 0xFFF091A3:loc_FFF091A3
  FFF0919C  5935B9            movu.b  0B9h[r3], r5
  FFF0919F  6115              cmp     #1, r5
  FFF091A1  210E              bne.b   loc_FFF091AF  ; XREF OUT: 0xFFF091AF:loc_FFF091AF
loc_FFF091A3:
  ; XREF IN: 0xFFF0919B(Code_Near_Jump)
  FFF091A3  7558C0            cmp     #-40h, r8
  FFF091A6  3AC107            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF091A9  7558C1            cmp     #-3Fh, r8
  FFF091AC  3ABB07            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF091AF:
  ; XREF IN: 0xFFF091A1(Code_Near_Jump)
  FFF091AF  5935FB            movu.b  0FBh[r3], r5
  FFF091B2  6115              cmp     #1, r5
  FFF091B4  211A              bne.b   loc_FFF091CE  ; XREF OUT: 0xFFF091CE:loc_FFF091CE
  FFF091B6  7558DB            cmp     #-25h, r8
  FFF091B9  3AAE07            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF091BC  7558D7            cmp     #-29h, r8
  FFF091BF  3AA807            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF091C2  7558D8            cmp     #-28h, r8
  FFF091C5  3AA207            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF091C8  7558D9            cmp     #-27h, r8
  FFF091CB  3A9C07            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF091CE:
  ; XREF IN: 0xFFF091B4(Code_Near_Jump)
  FFF091CE  05BC0902          bsr.a   sub_FFF29B8A  ; XREF OUT: 0xFFF29B8A:sub_FFF29B8A
  FFF091D2  6101              cmp     #0, r1
  FFF091D4  18                bne.s   loc_FFF091DC  ; XREF OUT: 0xFFF091DC:loc_FFF091DC
  FFF091D5  76080001          cmp     #100h, r8
  FFF091D9  3A8E07            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF091DC:
  ; XREF IN: 0xFFF09156(Code_Near_Jump), 0xFFF091D4(Code_Near_Jump)
  FFF091DC  590F28            movu.b  48h+var_20[sp], r15
  FFF091DF  612F              cmp     #2, r15
  FFF091E1  2B05              ble.b   loc_FFF091E6  ; XREF OUT: 0xFFF091E6:loc_FFF091E6
  FFF091E3  388407            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF091E6:
  ; XREF IN: 0xFFF091E1(Code_Near_Jump)
  FFF091E6  EF01              mov.l   sp, r1
  FFF091E8  EFF3              mov.l   r15, r3
  FFF091EA  EF72              mov.l   r7, r2
  FFF091EC  3970E1            bsr.w   sub_FFF0735C  ; XREF OUT: 0xFFF0735C:sub_FFF0735C
  FFF091EF  EF01              mov.l   sp, r1
  FFF091F1  710F04            add     #48h+var_44, sp, r15
  FFF091F4  39F6E1            bsr.w   sub_FFF073EA  ; XREF OUT: 0xFFF073EA:sub_FFF073EA
  FFF091F7  B105              movu.b  48h+var_44[sp], r5
  FFF091F9  6105              cmp     #0, r5
  FFF091FB  3B6C07            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF091FE  FB22DFE90000      mov.l   #byte_E9DF, r2  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF09204  5825              movu.b  [r2], r5
  FFF09206  590A05            movu.b  48h+var_43[sp], r10
  FFF09209  6105              cmp     #0, r5
  FFF0920B  1A                bne.s   loc_FFF09215  ; XREF OUT: 0xFFF09215:loc_FFF09215
  FFF0920C  755865            cmp     #65h, r8 ; 'e'
  FFF0920F  1E                bne.s   loc_FFF09215  ; XREF OUT: 0xFFF09215:loc_FFF09215
  FFF09210  612A              cmp     #2, r10
  FFF09212  3A5507            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09215:
  ; XREF IN: 0xFFF0920B(Code_Near_Jump), 0xFFF0920F(Code_Near_Jump)
  FFF09215  05C84401          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF09219  6151              cmp     #5, r1
  FFF0921B  212E              bne.b   loc_FFF09249  ; XREF OUT: 0xFFF09249:loc_FFF09249
  FFF0921D  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF09223  F457              btst    #7, [r5].b
  FFF09225  2024              beq.b   loc_FFF09249  ; XREF OUT: 0xFFF09249:loc_FFF09249
  FFF09227  75588E            cmp     #-72h, r8
  FFF0922A  210E              bne.b   loc_FFF09238  ; XREF OUT: 0xFFF09238:loc_FFF09238
  FFF0922C  FB3235C30000      mov.l   #byte_C335, r3  ; XREF OUT: 0x0000C335:byte_C335
  FFF09232  453A10            cmp     10h[r3], r10
  FFF09235  3B3207            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09238:
  ; XREF IN: 0xFFF0922A(Code_Near_Jump)
  FFF09238  75588D            cmp     #-73h, r8
  FFF0923B  210E              bne.b   loc_FFF09249  ; XREF OUT: 0xFFF09249:loc_FFF09249
  FFF0923D  FB3235C30000      mov.l   #byte_C335, r3  ; XREF OUT: 0x0000C335:byte_C335
  FFF09243  453A0F            cmp     0Fh[r3], r10
  FFF09246  3B2107            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09249:
  ; XREF IN: 0xFFF0921B(Code_Near_Jump), 0xFFF09225(Code_Near_Jump), 0xFFF0923B(Code_Near_Jump)
  FFF09249  05773602          bsr.a   sub_FFF2C8C0  ; XREF OUT: 0xFFF2C8C0:sub_FFF2C8C0
  FFF0924D  6141              cmp     #4, r1
  FFF0924F  2805              bge.b   loc_FFF09254  ; XREF OUT: 0xFFF09254:loc_FFF09254
  FFF09251  388A00            bra.w   loc_FFF092DB  ; XREF OUT: 0xFFF092DB:loc_FFF092DB
loc_FFF09254:
  ; XREF IN: 0xFFF0924F(Code_Near_Jump)
  FFF09254  611A              cmp     #1, r10
  FFF09256  1F                bne.s   loc_FFF0925D  ; XREF OUT: 0xFFF0925D:loc_FFF0925D
  FFF09257  755892            cmp     #-6Eh, r8
  FFF0925A  3A0D07            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0925D:
  ; XREF IN: 0xFFF09256(Code_Near_Jump)
  FFF0925D  611A              cmp     #1, r10
  FFF0925F  2113              bne.b   loc_FFF09272  ; XREF OUT: 0xFFF09272:loc_FFF09272
  FFF09261  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF09267  5845              movu.b  [r4], r5
  FFF09269  6105              cmp     #0, r5
  FFF0926B  1F                bne.s   loc_FFF09272  ; XREF OUT: 0xFFF09272:loc_FFF09272
  FFF0926C  75589E            cmp     #-62h, r8
  FFF0926F  3AF806            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09272:
  ; XREF IN: 0xFFF0925F(Code_Near_Jump), 0xFFF0926B(Code_Near_Jump)
  FFF09272  611A              cmp     #1, r10
  FFF09274  2113              bne.b   loc_FFF09287  ; XREF OUT: 0xFFF09287:loc_FFF09287
  FFF09276  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF0927C  B04D              movu.b  1[r4], r5
  FFF0927E  6105              cmp     #0, r5
  FFF09280  1F                bne.s   loc_FFF09287  ; XREF OUT: 0xFFF09287:loc_FFF09287
  FFF09281  75589F            cmp     #-61h, r8
  FFF09284  3AE306            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09287:
  ; XREF IN: 0xFFF09274(Code_Near_Jump), 0xFFF09280(Code_Near_Jump)
  FFF09287  611A              cmp     #1, r10
  FFF09289  2113              bne.b   loc_FFF0929C  ; XREF OUT: 0xFFF0929C:loc_FFF0929C
  FFF0928B  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF09291  B0C5              movu.b  2[r4], r5
  FFF09293  6105              cmp     #0, r5
  FFF09295  1F                bne.s   loc_FFF0929C  ; XREF OUT: 0xFFF0929C:loc_FFF0929C
  FFF09296  7558A0            cmp     #-60h, r8
  FFF09299  3ACE06            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0929C:
  ; XREF IN: 0xFFF09289(Code_Near_Jump), 0xFFF09295(Code_Near_Jump)
  FFF0929C  611A              cmp     #1, r10
  FFF0929E  2113              bne.b   loc_FFF092B1  ; XREF OUT: 0xFFF092B1:loc_FFF092B1
  FFF092A0  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF092A6  B0CD              movu.b  3[r4], r5
  FFF092A8  6105              cmp     #0, r5
  FFF092AA  1F                bne.s   loc_FFF092B1  ; XREF OUT: 0xFFF092B1:loc_FFF092B1
  FFF092AB  7558A1            cmp     #-5Fh, r8
  FFF092AE  3AB906            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF092B1:
  ; XREF IN: 0xFFF0929E(Code_Near_Jump), 0xFFF092AA(Code_Near_Jump)
  FFF092B1  611A              cmp     #1, r10
  FFF092B3  2113              bne.b   loc_FFF092C6  ; XREF OUT: 0xFFF092C6:loc_FFF092C6
  FFF092B5  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF092BB  B145              movu.b  4[r4], r5
  FFF092BD  6105              cmp     #0, r5
  FFF092BF  1F                bne.s   loc_FFF092C6  ; XREF OUT: 0xFFF092C6:loc_FFF092C6
  FFF092C0  7558A2            cmp     #-5Eh, r8
  FFF092C3  3AA406            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF092C6:
  ; XREF IN: 0xFFF092B3(Code_Near_Jump), 0xFFF092BF(Code_Near_Jump)
  FFF092C6  611A              cmp     #1, r10
  FFF092C8  2113              bne.b   loc_FFF092DB  ; XREF OUT: 0xFFF092DB:loc_FFF092DB
  FFF092CA  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF092D0  B14D              movu.b  5[r4], r5
  FFF092D2  6105              cmp     #0, r5
  FFF092D4  1F                bne.s   loc_FFF092DB  ; XREF OUT: 0xFFF092DB:loc_FFF092DB
  FFF092D5  7558A3            cmp     #-5Dh, r8
  FFF092D8  3A8F06            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF092DB:
  ; XREF IN: 0xFFF09251(Code_Near_Jump), 0xFFF092C8(Code_Near_Jump), 0xFFF092D4(Code_Near_Jump)
  FFF092DB  05E53502          bsr.a   sub_FFF2C8C0  ; XREF OUT: 0xFFF2C8C0:sub_FFF2C8C0
  FFF092DF  6111              cmp     #1, r1
  FFF092E1  3B8100            bne.w   loc_FFF09362  ; XREF OUT: 0xFFF09362:loc_FFF09362
  FFF092E4  610A              cmp     #0, r10
  FFF092E6  2113              bne.b   loc_FFF092F9  ; XREF OUT: 0xFFF092F9:loc_FFF092F9
  FFF092E8  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF092EE  5845              movu.b  [r4], r5
  FFF092F0  6115              cmp     #1, r5
  FFF092F2  1F                bne.s   loc_FFF092F9  ; XREF OUT: 0xFFF092F9:loc_FFF092F9
  FFF092F3  75589E            cmp     #-62h, r8
  FFF092F6  3A7106            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF092F9:
  ; XREF IN: 0xFFF092E6(Code_Near_Jump), 0xFFF092F2(Code_Near_Jump)
  FFF092F9  610A              cmp     #0, r10
  FFF092FB  2113              bne.b   loc_FFF0930E  ; XREF OUT: 0xFFF0930E:loc_FFF0930E
  FFF092FD  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF09303  B04D              movu.b  1[r4], r5
  FFF09305  6115              cmp     #1, r5
  FFF09307  1F                bne.s   loc_FFF0930E  ; XREF OUT: 0xFFF0930E:loc_FFF0930E
  FFF09308  75589F            cmp     #-61h, r8
  FFF0930B  3A5C06            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0930E:
  ; XREF IN: 0xFFF092FB(Code_Near_Jump), 0xFFF09307(Code_Near_Jump)
  FFF0930E  610A              cmp     #0, r10
  FFF09310  2113              bne.b   loc_FFF09323  ; XREF OUT: 0xFFF09323:loc_FFF09323
  FFF09312  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF09318  B0C5              movu.b  2[r4], r5
  FFF0931A  6115              cmp     #1, r5
  FFF0931C  1F                bne.s   loc_FFF09323  ; XREF OUT: 0xFFF09323:loc_FFF09323
  FFF0931D  7558A0            cmp     #-60h, r8
  FFF09320  3A4706            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09323:
  ; XREF IN: 0xFFF09310(Code_Near_Jump), 0xFFF0931C(Code_Near_Jump)
  FFF09323  610A              cmp     #0, r10
  FFF09325  2113              bne.b   loc_FFF09338  ; XREF OUT: 0xFFF09338:loc_FFF09338
  FFF09327  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF0932D  B0CD              movu.b  3[r4], r5
  FFF0932F  6115              cmp     #1, r5
  FFF09331  1F                bne.s   loc_FFF09338  ; XREF OUT: 0xFFF09338:loc_FFF09338
  FFF09332  7558A1            cmp     #-5Fh, r8
  FFF09335  3A3206            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09338:
  ; XREF IN: 0xFFF09325(Code_Near_Jump), 0xFFF09331(Code_Near_Jump)
  FFF09338  610A              cmp     #0, r10
  FFF0933A  2113              bne.b   loc_FFF0934D  ; XREF OUT: 0xFFF0934D:loc_FFF0934D
  FFF0933C  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF09342  B145              movu.b  4[r4], r5
  FFF09344  6115              cmp     #1, r5
  FFF09346  1F                bne.s   loc_FFF0934D  ; XREF OUT: 0xFFF0934D:loc_FFF0934D
  FFF09347  7558A2            cmp     #-5Eh, r8
  FFF0934A  3A1D06            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0934D:
  ; XREF IN: 0xFFF0933A(Code_Near_Jump), 0xFFF09346(Code_Near_Jump)
  FFF0934D  610A              cmp     #0, r10
  FFF0934F  2113              bne.b   loc_FFF09362  ; XREF OUT: 0xFFF09362:loc_FFF09362
  FFF09351  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF09357  B14D              movu.b  5[r4], r5
  FFF09359  6115              cmp     #1, r5
  FFF0935B  1F                bne.s   loc_FFF09362  ; XREF OUT: 0xFFF09362:loc_FFF09362
  FFF0935C  7558A3            cmp     #-5Dh, r8
  FFF0935F  3A0806            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09362:
  ; XREF IN: 0xFFF092E1(Code_Near_Jump), 0xFFF0934F(Code_Near_Jump), 0xFFF0935B(Code_Near_Jump)
  FFF09362  FB22DFE90000      mov.l   #byte_E9DF, r2  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF09368  5824              movu.b  [r2], r4
  FFF0936A  599510            movu.b  10h[r9], r5
  FFF0936D  6104              cmp     #0, r4
  FFF0936F  1E                bne.s   loc_FFF09375  ; XREF OUT: 0xFFF09375:loc_FFF09375
  FFF09370  755864            cmp     #64h, r8 ; 'd'
  FFF09373  2013              beq.b   loc_FFF09386  ; XREF OUT: 0xFFF09386:loc_FFF09386
loc_FFF09375:
  ; XREF IN: 0xFFF0936F(Code_Near_Jump)
  FFF09375  76080101          cmp     #101h, r8
  FFF09379  210F              bne.b   loc_FFF09388  ; XREF OUT: 0xFFF09388:loc_FFF09388
  FFF0937B  FB3235C30000      mov.l   #byte_C335, r3  ; XREF OUT: 0x0000C335:byte_C335
  FFF09381  B03C              movu.b  1[r3], r4
  FFF09383  6104              cmp     #0, r4
  FFF09385  1B                bne.s   loc_FFF09388  ; XREF OUT: 0xFFF09388:loc_FFF09388
loc_FFF09386:
  ; XREF IN: 0xFFF09373(Code_Near_Jump)
  FFF09386  6615              mov.l   #1, r5
loc_FFF09388:
  ; XREF IN: 0xFFF09379(Code_Near_Jump), 0xFFF09385(Code_Near_Jump)
  FFF09388  459A0C            cmp     0Ch[r9], r10
  FFF0938B  2805              bge.b   loc_FFF09390  ; XREF OUT: 0xFFF09390:loc_FFF09390
  FFF0938D  38DA05            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09390:
  ; XREF IN: 0xFFF0938B(Code_Near_Jump)
  FFF09390  475A              cmp     r5, r10
  FFF09392  2B05              ble.b   loc_FFF09397  ; XREF OUT: 0xFFF09397:loc_FFF09397
  FFF09394  38D305            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09397:
  ; XREF IN: 0xFFF09392(Code_Near_Jump)
  FFF09397  EC95              mov.l   [r9], r5
  FFF09399  5856              movu.b  [r5], r6
  FFF0939B  76080101          cmp     #101h, r8
  FFF0939F  2119              bne.b   loc_FFF093B8  ; XREF OUT: 0xFFF093B8:loc_FFF093B8
  FFF093A1  FB3235C30000      mov.l   #byte_C335, r3  ; XREF OUT: 0x0000C335:byte_C335
  FFF093A7  B03C              movu.b  1[r3], r4
  FFF093A9  6104              cmp     #0, r4
  FFF093AB  210D              bne.b   loc_FFF093B8  ; XREF OUT: 0xFFF093B8:loc_FFF093B8
  FFF093AD  5934DB            movu.b  0DBh[r3], r4
  FFF093B0  6124              cmp     #2, r4
  FFF093B2  1E                bne.s   loc_FFF093B8  ; XREF OUT: 0xFFF093B8:loc_FFF093B8
  FFF093B3  611A              cmp     #1, r10
  FFF093B5  1B                bne.s   loc_FFF093B8  ; XREF OUT: 0xFFF093B8:loc_FFF093B8
  FFF093B6  662A              mov.l   #2, r10
loc_FFF093B8:
  ; XREF IN: 0xFFF0939F(Code_Near_Jump), 0xFFF093AB(Code_Near_Jump), 0xFFF093B2(Code_Near_Jump), 0xFFF093B5(Code_Near_Jump)
  FFF093B8  C35A              mov.b   r10, [r5]
  FFF093BA  F9043400          mov.b   #0, 48h+var_14[sp]
  FFF093BE  7558DA            cmp     #-26h, r8
  FFF093C1  2121              bne.b   loc_FFF093E2  ; XREF OUT: 0xFFF093E2:loc_FFF093E2
  FFF093C3  611A              cmp     #1, r10
  FFF093C5  3BA205            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF093C8  75416A            mov.l   #6Ah, r1 ; 'j'
  FFF093CB  05692F03          bsr.a   sub_FFF3C334  ; XREF OUT: 0xFFF3C334:sub_FFF3C334
  FFF093CF  6101              cmp     #0, r1
  FFF093D1  3A9605            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF093D4  057A7C00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF093D8  75416A            mov.l   #6Ah, r1 ; 'j'
  FFF093DB  05252F03          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF093DF  388805            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF093E2:
  ; XREF IN: 0xFFF093C1(Code_Near_Jump)
  FFF093E2  7558BE            cmp     #-42h, r8
  FFF093E5  2032              beq.b   loc_FFF09417  ; XREF OUT: 0xFFF09417:loc_FFF09417
  FFF093E7  7558BF            cmp     #-41h, r8
  FFF093EA  202D              beq.b   loc_FFF09417  ; XREF OUT: 0xFFF09417:loc_FFF09417
  FFF093EC  755891            cmp     #-6Fh, r8
  FFF093EF  2047              beq.b   loc_FFF09436  ; XREF OUT: 0xFFF09436:loc_FFF09436
  FFF093F1  7558A7            cmp     #-59h, r8
  FFF093F4  3A8600            beq.w   loc_FFF0947A  ; XREF OUT: 0xFFF0947A:loc_FFF0947A
  FFF093F7  755896            cmp     #-6Ah, r8
  FFF093FA  3AAB00            beq.w   loc_FFF094A5  ; XREF OUT: 0xFFF094A5:loc_FFF094A5
  FFF093FD  755897            cmp     #-69h, r8
  FFF09400  3ADB00            beq.w   loc_FFF094DB  ; XREF OUT: 0xFFF094DB:loc_FFF094DB
  FFF09403  755879            cmp     #79h, r8 ; 'y'
  FFF09406  3AF300            beq.w   loc_FFF094F9  ; XREF OUT: 0xFFF094F9:loc_FFF094F9
  FFF09409  75587A            cmp     #7Ah, r8 ; 'z'
  FFF0940C  3A1401            beq.w   loc_FFF09520  ; XREF OUT: 0xFFF09520:loc_FFF09520
  FFF0940F  6158              cmp     #5, r8
  FFF09411  3A9A01            beq.w   loc_FFF095AB  ; XREF OUT: 0xFFF095AB:loc_FFF095AB
  FFF09414  385305            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09417:
  ; XREF IN: 0xFFF093E5(Code_Near_Jump), 0xFFF093EA(Code_Near_Jump)
  FFF09417  611A              cmp     #1, r10
  FFF09419  3B4E05            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF0941C  75413F            mov.l   #3Fh, r1 ; '?'
  FFF0941F  05152F03          bsr.a   sub_FFF3C334  ; XREF OUT: 0xFFF3C334:sub_FFF3C334
  FFF09423  6101              cmp     #0, r1
  FFF09425  3A4205            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09428  05267C00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF0942C  75413F            mov.l   #3Fh, r1 ; '?'
  FFF0942F  05D12E03          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF09433  383405            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09436:
  ; XREF IN: 0xFFF093EF(Code_Near_Jump)
  FFF09436  47A6              cmp     r10, r6
  FFF09438  3A2F05            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF0943B  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF09441  B92D              movu.w  0Ah[r2], r5
  FFF09443  755526            cmp     #26h, r5 ; '&'
  FFF09446  210F              bne.b   loc_FFF09455  ; XREF OUT: 0xFFF09455:loc_FFF09455
  FFF09448  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF0944E  5C35              movu.w  [r3], r5
  FFF09450  755591            cmp     #-6Fh, r5
  FFF09453  2019              beq.b   loc_FFF0946C  ; XREF OUT: 0xFFF0946C:loc_FFF0946C
loc_FFF09455:
  ; XREF IN: 0xFFF09446(Code_Near_Jump)
  FFF09455  75415D            mov.l   #5Dh, r1 ; ']'
  FFF09458  05032F03          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF0945C  6101              cmp     #0, r1
  FFF0945E  210E              bne.b   loc_FFF0946C  ; XREF OUT: 0xFFF0946C:loc_FFF0946C
  FFF09460  75415E            mov.l   #5Eh, r1 ; '^'
  FFF09463  05F82E03          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF09467  6101              cmp     #0, r1
  FFF09469  3AFE04            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0946C:
  ; XREF IN: 0xFFF09453(Code_Near_Jump), 0xFFF0945E(Code_Near_Jump)
  FFF0946C  05E27B00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF09470  754158            mov.l   #58h, r1 ; 'X'
  FFF09473  058D2E03          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF09477  38F004            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0947A:
  ; XREF IN: 0xFFF093F4(Code_Near_Jump)
  FFF0947A  75416D            mov.l   #6Dh, r1 ; 'm'
  FFF0947D  05DE2E03          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF09481  6101              cmp     #0, r1
  FFF09483  3AE404            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09486  05C87B00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF0948A  75416D            mov.l   #6Dh, r1 ; 'm'
  FFF0948D  05732E03          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF09491  FB3235C30000      mov.l   #byte_C335, r3  ; XREF OUT: 0x0000C335:byte_C335
  FFF09497  593175            movu.b  75h[r3], r1
  FFF0949A  05E12302          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
  FFF0949E  05072603          bsr.a   sub_FFF3BAA5  ; XREF OUT: 0xFFF3BAA5:sub_FFF3BAA5
  FFF094A2  38C504            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF094A5:
  ; XREF IN: 0xFFF093FA(Code_Near_Jump)
  FFF094A5  47A6              cmp     r10, r6
  FFF094A7  3AC004            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF094AA  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF094B0  B92D              movu.w  0Ah[r2], r5
  FFF094B2  7555B4            cmp     #-4Ch, r5
  FFF094B5  201B              beq.b   loc_FFF094D0  ; XREF OUT: 0xFFF094D0:loc_FFF094D0
  FFF094B7  7555B5            cmp     #-4Bh, r5
  FFF094BA  2016              beq.b   loc_FFF094D0  ; XREF OUT: 0xFFF094D0:loc_FFF094D0
  FFF094BC  7555B8            cmp     #-48h, r5
  FFF094BF  2011              beq.b   loc_FFF094D0  ; XREF OUT: 0xFFF094D0:loc_FFF094D0
  FFF094C1  7555B9            cmp     #-47h, r5
  FFF094C4  200C              beq.b   loc_FFF094D0  ; XREF OUT: 0xFFF094D0:loc_FFF094D0
  FFF094C6  7555C8            cmp     #-38h, r5
  FFF094C9  17                beq.s   loc_FFF094D0  ; XREF OUT: 0xFFF094D0:loc_FFF094D0
  FFF094CA  7555C9            cmp     #-37h, r5
  FFF094CD  3B9A04            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF094D0:
  ; XREF IN: 0xFFF094B5(Code_Near_Jump), 0xFFF094BA(Code_Near_Jump), 0xFFF094BF(Code_Near_Jump), 0xFFF094C4(Code_Near_Jump), 0xFFF094C9(Code_Near_Jump)
  FFF094D0  057E7B00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF094D4  059B2A03          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF094D8  388F04            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF094DB:
  ; XREF IN: 0xFFF09400(Code_Near_Jump)
  FFF094DB  47A6              cmp     r10, r6
  FFF094DD  3A8A04            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF094E0  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF094E6  B92D              movu.w  0Ah[r2], r5
  FFF094E8  7555CA            cmp     #-36h, r5
  FFF094EB  3B7C04            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF094EE  05607B00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF094F2  057D2A03          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF094F6  387104            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF094F9:
  ; XREF IN: 0xFFF09406(Code_Near_Jump)
  FFF094F9  47A6              cmp     r10, r6
  FFF094FB  3A6C04            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF094FE  FB3235C30000      mov.l   #byte_C335, r3  ; XREF OUT: 0x0000C335:byte_C335
  FFF09504  B03D              movu.b  1[r3], r5
  FFF09506  6115              cmp     #1, r5
  FFF09508  3B5F04            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF0950B  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF09511  B92D              movu.w  0Ah[r2], r5
  FFF09513  75555A            cmp     #5Ah, r5 ; 'Z'
  FFF09516  3B5104            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09519  05948102          bsr.a   sub_FFF316AD  ; XREF OUT: 0xFFF316AD:sub_FFF316AD
  FFF0951D  384A04            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09520:
  ; XREF IN: 0xFFF0940C(Code_Near_Jump)
  FFF09520  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF09526  B929              movu.w  0Ah[r2], r1
  FFF09528  755126            cmp     #26h, r1 ; '&'
  FFF0952B  211E              bne.b   loc_FFF09549  ; XREF OUT: 0xFFF09549:loc_FFF09549
  FFF0952D  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF09533  5C35              movu.w  [r3], r5
  FFF09535  755579            cmp     #79h, r5 ; 'y'
  FFF09538  2111              bne.b   loc_FFF09549  ; XREF OUT: 0xFFF09549:loc_FFF09549
  FFF0953A  610A              cmp     #0, r10
  FFF0953C  210D              bne.b   loc_FFF09549  ; XREF OUT: 0xFFF09549:loc_FFF09549
  FFF0953E  05107B00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF09542  052D2A03          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF09546  382104            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09549:
  ; XREF IN: 0xFFF0952B(Code_Near_Jump), 0xFFF09538(Code_Near_Jump), 0xFFF0953C(Code_Near_Jump)
  FFF09549  05B92803          bsr.a   sub_FFF3BE02  ; XREF OUT: 0xFFF3BE02:sub_FFF3BE02
  FFF0954D  6101              cmp     #0, r1
  FFF0954F  2011              beq.b   loc_FFF09560  ; XREF OUT: 0xFFF09560:loc_FFF09560
  FFF09551  47A6              cmp     r10, r6
  FFF09553  200D              beq.b   loc_FFF09560  ; XREF OUT: 0xFFF09560:loc_FFF09560
  FFF09555  05F97A00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF09559  05162A03          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF0955D  380A04            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09560:
  ; XREF IN: 0xFFF0954F(Code_Near_Jump), 0xFFF09553(Code_Near_Jump)
  FFF09560  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF09566  B92B              movu.w  0Ah[r2], r3
  FFF09568  75535F            cmp     #5Fh, r3 ; '_'
  FFF0956B  210E              bne.b   loc_FFF09579  ; XREF OUT: 0xFFF09579:loc_FFF09579
  FFF0956D  47A6              cmp     r10, r6
  FFF0956F  12                beq.s   loc_FFF09579  ; XREF OUT: 0xFFF09579:loc_FFF09579
  FFF09570  6601              mov.l   #0, r1
  FFF09572  053B2302          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF09576  38F103            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09579:
  ; XREF IN: 0xFFF0956B(Code_Near_Jump), 0xFFF0956F(Code_Near_Jump)
  FFF09579  75537B            cmp     #7Bh, r3 ; '{'
  FFF0957C  16                beq.s   loc_FFF09582  ; XREF OUT: 0xFFF09582:loc_FFF09582
  FFF0957D  75537E            cmp     #7Eh, r3 ; '~'
  FFF09580  210C              bne.b   loc_FFF0958C  ; XREF OUT: 0xFFF0958C:loc_FFF0958C
loc_FFF09582:
  ; XREF IN: 0xFFF0957C(Code_Near_Jump)
  FFF09582  47A6              cmp     r10, r6
  FFF09584  10                beq.s   loc_FFF0958C  ; XREF OUT: 0xFFF0958C:loc_FFF0958C
  FFF09585  05E4BA04          bsr.a   sub_FFF55069  ; XREF OUT: 0xFFF55069:sub_FFF55069
  FFF09589  38DE03            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0958C:
  ; XREF IN: 0xFFF09580(Code_Near_Jump), 0xFFF09584(Code_Near_Jump)
  FFF0958C  75535A            cmp     #5Ah, r3 ; 'Z'
  FFF0958F  3BD803            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09592  47A6              cmp     r10, r6
  FFF09594  3AD303            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09597  FB3235C30000      mov.l   #byte_C335, r3  ; XREF OUT: 0x0000C335:byte_C335
  FFF0959D  5835              movu.b  [r3], r5
  FFF0959F  6105              cmp     #0, r5
  FFF095A1  3AC603            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF095A4  05098102          bsr.a   sub_FFF316AD  ; XREF OUT: 0xFFF316AD:sub_FFF316AD
  FFF095A8  38BF03            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF095AB:
  ; XREF IN: 0xFFF09411(Code_Near_Jump)
  FFF095AB  6126              cmp     #2, r6
  FFF095AD  2906              blt.b   loc_FFF095B3  ; XREF OUT: 0xFFF095B3:loc_FFF095B3
  FFF095AF  611A              cmp     #1, r10
  FFF095B1  2B10              ble.b   loc_FFF095C1  ; XREF OUT: 0xFFF095C1:loc_FFF095C1
loc_FFF095B3:
  ; XREF IN: 0xFFF095AD(Code_Near_Jump)
  FFF095B3  6116              cmp     #1, r6
  FFF095B5  2B05              ble.b   loc_FFF095BA  ; XREF OUT: 0xFFF095BA:loc_FFF095BA
  FFF095B7  38B003            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF095BA:
  ; XREF IN: 0xFFF095B5(Code_Near_Jump)
  FFF095BA  612A              cmp     #2, r10
  FFF095BC  2805              bge.b   loc_FFF095C1  ; XREF OUT: 0xFFF095C1:loc_FFF095C1
  FFF095BE  38A903            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF095C1:
  ; XREF IN: 0xFFF095B1(Code_Near_Jump), 0xFFF095BC(Code_Near_Jump)
  FFF095C1  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF095C7  B92C              movu.w  0Ah[r2], r4
  FFF095C9  755441            cmp     #41h, r4 ; 'A'
  FFF095CC  1A                bne.s   loc_FFF095D6  ; XREF OUT: 0xFFF095D6:loc_FFF095D6
  FFF095CD  6601              mov.l   #0, r1
  FFF095CF  05DE2202          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF095D3  389403            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF095D6:
  ; XREF IN: 0xFFF095CC(Code_Near_Jump)
  FFF095D6  611A              cmp     #1, r10
  FFF095D8  2B05              ble.b   loc_FFF095DD  ; XREF OUT: 0xFFF095DD:loc_FFF095DD
  FFF095DA  388D03            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF095DD:
  ; XREF IN: 0xFFF095D8(Code_Near_Jump)
  FFF095DD  75416C            mov.l   #6Ch, r1 ; 'l'
  FFF095E0  057B2D03          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF095E4  6101              cmp     #0, r1
  FFF095E6  3A8103            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF095E9  05657A00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF095ED  754141            mov.l   #41h, r1 ; 'A'
  FFF095F0  05102D03          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF095F4  387303            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF095F7:
  ; XREF IN: 0xFFF0915B(Code_Near_Jump)
  FFF095F7  612F              cmp     #2, r15
  FFF095F9  2B05              ble.b   loc_FFF095FE  ; XREF OUT: 0xFFF095FE:loc_FFF095FE
  FFF095FB  386C03            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF095FE:
  ; XREF IN: 0xFFF095F9(Code_Near_Jump)
  FFF095FE  710108            add     #48h+var_40, sp, r1
  FFF09601  EFF3              mov.l   r15, r3
  FFF09603  EF72              mov.l   r7, r2
  FFF09605  3957DD            bsr.w   sub_FFF0735C  ; XREF OUT: 0xFFF0735C:sub_FFF0735C
  FFF09608  710108            add     #48h+var_40, sp, r1
  FFF0960B  6622              mov.l   #2, r2
  FFF0960D  05C61401          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF09611  6101              cmp     #0, r1
  FFF09613  3A5403            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09616  710108            add     #48h+var_40, sp, r1
  FFF09619  05521301          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF0961D  06C59106          cmp     0Ch[r9].uw, r1
  FFF09621  2805              bge.b   loc_FFF09626  ; XREF OUT: 0xFFF09626:loc_FFF09626
  FFF09623  384403            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09626:
  ; XREF IN: 0xFFF09621(Code_Near_Jump)
  FFF09626  06C59108          cmp     10h[r9].uw, r1
  FFF0962A  2B05              ble.b   loc_FFF0962F  ; XREF OUT: 0xFFF0962F:loc_FFF0962F
  FFF0962C  383B03            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0962F:
  ; XREF IN: 0xFFF0962A(Code_Near_Jump)
  FFF0962F  EC95              mov.l   [r9], r5
  FFF09631  F9043400          mov.b   #0, 48h+var_14[sp]
  FFF09635  D351              mov.w   r1, [r5]
  FFF09637  383003            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0963A:
  ; XREF IN: 0xFFF09160(Code_Near_Jump)
  FFF0963A  EFF2              mov.l   r15, r2
  FFF0963C  613F              cmp     #3, r15
  FFF0963E  3B2903            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09641  EF71              mov.l   r7, r1
  FFF09643  05901401          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF09647  6101              cmp     #0, r1
  FFF09649  3A1E03            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF0964C  5871              movu.b  [r7], r1
  FFF0964E  755114            cmp     #14h, r1
  FFF09651  2B05              ble.b   loc_FFF09656  ; XREF OUT: 0xFFF09656:loc_FFF09656
  FFF09653  381403            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09656:
  ; XREF IN: 0xFFF09651(Code_Near_Jump)
  FFF09656  B07D              movu.b  1[r7], r5
  FFF09658  755559            cmp     #59h, r5 ; 'Y'
  FFF0965B  2B05              ble.b   loc_FFF09660  ; XREF OUT: 0xFFF09660:loc_FFF09660
  FFF0965D  380A03            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09660:
  ; XREF IN: 0xFFF0965B(Code_Near_Jump)
  FFF09660  B0F5              movu.b  2[r7], r5
  FFF09662  6115              cmp     #1, r5
  FFF09664  2B05              ble.b   loc_FFF09669  ; XREF OUT: 0xFFF09669:loc_FFF09669
  FFF09666  380103            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09669:
  ; XREF IN: 0xFFF09664(Code_Near_Jump)
  FFF09669  05EF1201          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF0966D  EF16              mov.l   r1, r6
  FFF0966F  B079              movu.b  1[r7], r1
  FFF09671  05E71201          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF09675  EF65              mov.l   r6, r5
  FFF09677  75153C            mul     #3Ch, r5 ; '<'
  FFF0967A  FF2351            add     r5, r1, r3
  FFF0967D  B0F5              movu.b  2[r7], r5
  FFF0967F  6105              cmp     #0, r5
  FFF09681  15                beq.s   loc_FFF09686  ; XREF OUT: 0xFFF09686:loc_FFF09686
  FFF09682  DF33              mov.w   r3, r3
  FFF09684  7E13              neg     r3
loc_FFF09686:
  ; XREF IN: 0xFFF09681(Code_Near_Jump)
  FFF09686  5D9506            movu.w  0Ch[r9], r5
  FFF09689  DF33              mov.w   r3, r3
  FFF0968B  DF55              mov.w   r5, r5
  FFF0968D  6355              mul     #5, r5
  FFF0968F  4735              cmp     r3, r5
  FFF09691  2B05              ble.b   loc_FFF09696  ; XREF OUT: 0xFFF09696:loc_FFF09696
  FFF09693  38D402            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09696:
  ; XREF IN: 0xFFF09691(Code_Near_Jump)
  FFF09696  5D9508            movu.w  10h[r9], r5
  FFF09699  DF55              mov.w   r5, r5
  FFF0969B  6355              mul     #5, r5
  FFF0969D  4753              cmp     r5, r3
  FFF0969F  2B05              ble.b   loc_FFF096A4  ; XREF OUT: 0xFFF096A4:loc_FFF096A4
  FFF096A1  38C602            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF096A4:
  ; XREF IN: 0xFFF0969F(Code_Near_Jump)
  FFF096A4  FD748305          div     #5, r3
  FFF096A8  EC94              mov.l   [r9], r4
  FFF096AA  F9043400          mov.b   #0, 48h+var_14[sp]
  FFF096AE  D343              mov.w   r3, [r4]
  FFF096B0  38B702            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF096B3:
  ; XREF IN: 0xFFF09165(Code_Near_Jump)
  FFF096B3  611F              cmp     #1, r15
  FFF096B5  3BB202            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF096B8  5873              movu.b  [r7], r3
  FFF096BA  6218              add     #1, r8
  FFF096BC  6C58              shll    #5, r8
  FFF096BE  FDA432            shar    #4, r3, r2
  FFF096C1  64F3              and     #0Fh, r3
  FFF096C3  4B86              add     r8, r6
  FFF096C5  45930C            cmp     0Ch[r9], r3
  FFF096C8  2805              bge.b   loc_FFF096CD  ; XREF OUT: 0xFFF096CD:loc_FFF096CD
  FFF096CA  389D02            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF096CD:
  ; XREF IN: 0xFFF096C8(Code_Near_Jump)
  FFF096CD  459310            cmp     10h[r9], r3
  FFF096D0  2B05              ble.b   loc_FFF096D5  ; XREF OUT: 0xFFF096D5:loc_FFF096D5
  FFF096D2  389502            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF096D5:
  ; XREF IN: 0xFFF096D0(Code_Near_Jump)
  FFF096D5  5B22              movu.b  r2, r2
  FFF096D7  45620C            cmp     0Ch[r6], r2
  FFF096DA  2805              bge.b   loc_FFF096DF  ; XREF OUT: 0xFFF096DF:loc_FFF096DF
  FFF096DC  388B02            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF096DF:
  ; XREF IN: 0xFFF096DA(Code_Near_Jump)
  FFF096DF  456210            cmp     10h[r6], r2
  FFF096E2  2B05              ble.b   loc_FFF096E7  ; XREF OUT: 0xFFF096E7:loc_FFF096E7
  FFF096E4  388302            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF096E7:
  ; XREF IN: 0xFFF096E2(Code_Near_Jump)
  FFF096E7  EC95              mov.l   [r9], r5
  FFF096E9  F9043400          mov.b   #0, 48h+var_14[sp]
  FFF096ED  C353              mov.b   r3, [r5]
  FFF096EF  EC65              mov.l   [r6], r5
  FFF096F1  C352              mov.b   r2, [r5]
  FFF096F3  387402            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF096F6:
  ; XREF IN: 0xFFF0916A(Code_Near_Jump)
  FFF096F6  EFF2              mov.l   r15, r2
  FFF096F8  612F              cmp     #2, r15
  FFF096FA  3B6D02            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF096FD  EF71              mov.l   r7, r1
  FFF096FF  05D41301          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF09703  6101              cmp     #0, r1
  FFF09705  3A6202            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09708  6218              add     #1, r8
  FFF0970A  5871              movu.b  [r7], r1
  FFF0970C  6C58              shll    #5, r8
  FFF0970E  4B86              add     r8, r6
  FFF09710  05481201          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF09714  A38E              mov.l   r6, 48h+var_C[sp]
  FFF09716  EF16              mov.l   r1, r6
  FFF09718  C70140            mov.b   r1, 48h+var_8[sp]
  FFF0971B  B079              movu.b  1[r7], r1
  FFF0971D  053B1201          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF09721  C70144            mov.b   r1, 48h+var_4[sp]
  FFF09724  45960C            cmp     0Ch[r9], r6
  FFF09727  2805              bge.b   loc_FFF0972C  ; XREF OUT: 0xFFF0972C:loc_FFF0972C
  FFF09729  383E02            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0972C:
  ; XREF IN: 0xFFF09727(Code_Near_Jump)
  FFF0972C  590340            movu.b  48h+var_8[sp], r3
  FFF0972F  ED0F0C            mov.l   48h+var_18[sp], r15
  FFF09732  45F310            cmp     10h[r15], r3
  FFF09735  2B05              ble.b   loc_FFF0973A  ; XREF OUT: 0xFFF0973A:loc_FFF0973A
  FFF09737  383002            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0973A:
  ; XREF IN: 0xFFF09735(Code_Near_Jump)
  FFF0973A  590144            movu.b  48h+var_4[sp], r1
  FFF0973D  AB8A              mov.l   48h+var_C[sp], r2
  FFF0973F  45210C            cmp     0Ch[r2], r1
  FFF09742  2805              bge.b   loc_FFF09747  ; XREF OUT: 0xFFF09747:loc_FFF09747
  FFF09744  382302            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09747:
  ; XREF IN: 0xFFF09742(Code_Near_Jump)
  FFF09747  452110            cmp     10h[r2], r1
  FFF0974A  2B05              ble.b   loc_FFF0974F  ; XREF OUT: 0xFFF0974F:loc_FFF0974F
  FFF0974C  381B02            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF0974F:
  ; XREF IN: 0xFFF0974A(Code_Near_Jump)
  FFF0974F  4713              cmp     r1, r3
  FFF09751  2905              blt.b   loc_FFF09756  ; XREF OUT: 0xFFF09756:loc_FFF09756
  FFF09753  381402            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09756:
  ; XREF IN: 0xFFF09751(Code_Near_Jump)
  FFF09756  ECF5              mov.l   [r15], r5
  FFF09758  C10540            mov.b   48h+var_8[sp], [r5]
  FFF0975B  EC25              mov.l   [r2], r5
  FFF0975D  C351              mov.b   r1, [r5]
  FFF0975F  380502            bra.w   loc_FFF09964  ; XREF OUT: 0xFFF09964:loc_FFF09964
loc_FFF09762:
  ; XREF IN: 0xFFF0916F(Code_Near_Jump)
  FFF09762  590528            movu.b  48h+var_20[sp], r5
  FFF09765  6135              cmp     #3, r5
  FFF09767  3B0002            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF0976A  AB82              mov.l   48h+var_10[sp], r2
  FFF0976C  71010C            add     #48h+var_3C, sp, r1
  FFF0976F  6633              mov.l   #3, r3
  FFF09771  7F8F              smovf
  FFF09773  71010C            add     #48h+var_3C, sp, r1
  FFF09776  6632              mov.l   #3, r2
  FFF09778  055B1301          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF0977C  6101              cmp     #0, r1
  FFF0977E  3AE901            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09781  3C8000            mov.b   #0, 48h+var_38[sp]
  FFF09784  C5000C11          mov.b   48h+var_3C[sp], 48h+var_37[sp]
  FFF09788  C5000D12          mov.b   48h+var_3B[sp], 48h+var_36[sp]
  FFF0978C  C5000E13          mov.b   48h+var_3A[sp], 48h+var_35[sp]
  FFF09790  710110            add     #48h+var_38, sp, r1
  FFF09793  05021201          bsr.a   sub_FFF1A995  ; XREF OUT: 0xFFF1A995:sub_FFF1A995
  FFF09797  EF15              mov.l   r1, r5
  FFF09799  FD74950A          divu    #0Ah, r5
  FFF0979D  63A5              mul     #0Ah, r5
  FFF0979F  EF14              mov.l   r1, r4
  FFF097A1  4351              sub     r5, r1
  FFF097A3  3BC401            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF097A6  FD74940A          divu    #0Ah, r4
  FFF097AA  755450            cmp     #50h, r4 ; 'P'
  FFF097AD  2205              bgeu.b  loc_FFF097B2  ; XREF OUT: 0xFFF097B2:loc_FFF097B2
  FFF097AF  38B801            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF097B2:
  ; XREF IN: 0xFFF097AD(Code_Near_Jump)
  FFF097B2  77045FEA00        cmp     #0EA5Fh, r4
  FFF097B7  2505              bleu.b  loc_FFF097BC  ; XREF OUT: 0xFFF097BC:loc_FFF097BC
  FFF097B9  38AE01            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF097BC:
  ; XREF IN: 0xFFF097B7(Code_Near_Jump)
  FFF097BC  AB03              mov.l   48h+var_18[sp], r3
  FFF097BE  EC35              mov.l   [r3], r5
  FFF097C0  D354              mov.w   r4, [r5]
  FFF097C2  38A201            bra.w   loc_FFF09964  ; XREF OUT: 0xFFF09964:loc_FFF09964
loc_FFF097C5:
  ; XREF IN: 0xFFF09174(Code_Near_Jump)
  FFF097C5  590528            movu.b  48h+var_20[sp], r5
  FFF097C8  6115              cmp     #1, r5
  FFF097CA  3B9D01            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF097CD  AB85              mov.l   48h+var_10[sp], r5
  FFF097CF  5851              movu.b  [r5], r1
  FFF097D1  3916EB            bsr.w   sub_FFF082E7  ; XREF OUT: 0xFFF082E7:sub_FFF082E7
  FFF097D4  7551FF            cmp     #-1, r1
  FFF097D7  3A9001            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF097DA  AB06              mov.l   48h+var_18[sp], r6
  FFF097DC  FB321AAF0000      mov.l   #byte_AF1A, r3  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF097E2  F53002            btst    #0, 2[r3].b
  FFF097E5  FCDB42            scgeu.l r4
  FFF097E8  B465              movu.b  10h[r6], r5
  FFF097EA  6104              cmp     #0, r4
  FFF097EC  17                beq.s   loc_FFF097F3  ; XREF OUT: 0xFFF097F3:loc_FFF097F3
  FFF097ED  F53703            btst    #7, 3[r3].b
  FFF097F0  13                beq.s   loc_FFF097F3  ; XREF OUT: 0xFFF097F3:loc_FFF097F3
  FFF097F1  6615              mov.l   #1, r5
loc_FFF097F3:
  ; XREF IN: 0xFFF097EC(Code_Near_Jump), 0xFFF097F0(Code_Near_Jump)
  FFF097F3  45610C            cmp     0Ch[r6], r1
  FFF097F6  2805              bge.b   loc_FFF097FB  ; XREF OUT: 0xFFF097FB:loc_FFF097FB
  FFF097F8  386F01            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF097FB:
  ; XREF IN: 0xFFF097F6(Code_Near_Jump)
  FFF097FB  4751              cmp     r5, r1
  FFF097FD  2B05              ble.b   loc_FFF09802  ; XREF OUT: 0xFFF09802:loc_FFF09802
  FFF097FF  386801            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF09802:
  ; XREF IN: 0xFFF097FD(Code_Near_Jump)
  FFF09802  6104              cmp     #0, r4
  FFF09804  12                beq.s   loc_FFF0980E  ; XREF OUT: 0xFFF0980E:loc_FFF0980E
  FFF09805  F53703            btst    #7, 3[r3].b
  FFF09808  16                beq.s   loc_FFF0980E  ; XREF OUT: 0xFFF0980E:loc_FFF0980E
  FFF09809  6111              cmp     #1, r1
  FFF0980B  1B                bne.s   loc_FFF0980E  ; XREF OUT: 0xFFF0980E:loc_FFF0980E
  FFF0980C  6621              mov.l   #2, r1
loc_FFF0980E:
  ; XREF IN: 0xFFF09804(Code_Near_Jump), 0xFFF09808(Code_Near_Jump), 0xFFF0980B(Code_Near_Jump)
  FFF0980E  EC65              mov.l   [r6], r5
  FFF09810  C351              mov.b   r1, [r5]
  FFF09812  385201            bra.w   loc_FFF09964  ; XREF OUT: 0xFFF09964:loc_FFF09964
loc_FFF09815:
  ; XREF IN: 0xFFF09179(Code_Near_Jump)
  FFF09815  590228            movu.b  48h+var_20[sp], r2
  FFF09818  6142              cmp     #4, r2
  FFF0981A  3B4D01            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF0981D  AB87              mov.l   48h+var_10[sp], r7
  FFF0981F  EF71              mov.l   r7, r1
  FFF09821  05B21201          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF09825  6101              cmp     #0, r1
  FFF09827  3A4001            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF0982A  EF71              mov.l   r7, r1
  FFF0982C  053F1101          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF09830  EF15              mov.l   r1, r5
  FFF09832  FD748564          div     #64h, r5 ; 'd'
  FFF09836  751564            mul     #64h, r5 ; 'd'
  FFF09839  FF0451            sub     r5, r1, r4
  FFF0983C  FF0541            sub     r4, r1, r5
  FFF0983F  EF16              mov.l   r1, r6
  FFF09841  7605D007          cmp     #7D0h, r5
  FFF09845  3B2201            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09848  8504              mov.b   r4, 48h+var_34[sp]
  FFF0984A  B0F1              movu.b  2[r7], r1
  FFF0984C  050C1101          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF09850  8509              mov.b   r1, 48h+var_33[sp]
  FFF09852  B0F9              movu.b  3[r7], r1
  FFF09854  05041101          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF09858  8581              mov.b   r1, 48h+var_32[sp]
  FFF0985A  B50A              movu.b  48h+var_33[sp], r2
  FFF0985C  EF13              mov.l   r1, r3
  FFF0985E  EF61              mov.l   r6, r1
  FFF09860  05831C01          bsr.a   sub_FFF1B4E3  ; XREF OUT: 0xFFF1B4E3:sub_FFF1B4E3
  FFF09864  5B11              movu.b  r1, r1
  FFF09866  6101              cmp     #0, r1
  FFF09868  3AFF00            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF0986B  710214            add     #48h+var_34, sp, r2
  FFF0986E  75417B            mov.l   #7Bh, r1 ; '{'
  FFF09871  05713302          bsr.a   sub_FFF2CBE2  ; XREF OUT: 0xFFF2CBE2:sub_FFF2CBE2
  FFF09875  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0987B  B94D              movu.w  0Ah[r4], r5
  FFF0987D  755526            cmp     #26h, r5 ; '&'
  FFF09880  3BE400            bne.w   loc_FFF09964  ; XREF OUT: 0xFFF09964:loc_FFF09964
  FFF09883  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF09889  5C45              movu.w  [r4], r5
  FFF0988B  75557B            cmp     #7Bh, r5 ; '{'
  FFF0988E  2068              beq.b   loc_FFF098F6  ; XREF OUT: 0xFFF098F6:loc_FFF098F6
  FFF09890  38D400            bra.w   loc_FFF09964  ; XREF OUT: 0xFFF09964:loc_FFF09964
loc_FFF09893:
  ; XREF IN: 0xFFF0917E(Code_Near_Jump)
  FFF09893  590528            movu.b  48h+var_20[sp], r5
  FFF09896  6125              cmp     #2, r5
  FFF09898  3BCF00            bne.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF0989B  AB86              mov.l   48h+var_10[sp], r6
  FFF0989D  6622              mov.l   #2, r2
  FFF0989F  EF61              mov.l   r6, r1
  FFF098A1  05321201          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF098A5  6101              cmp     #0, r1
  FFF098A7  3AC000            beq.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF098AA  5861              movu.b  [r6], r1
  FFF098AC  755123            cmp     #23h, r1 ; '#'
  FFF098AF  2B05              ble.b   loc_FFF098B4  ; XREF OUT: 0xFFF098B4:loc_FFF098B4
  FFF098B1  38B600            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF098B4:
  ; XREF IN: 0xFFF098AF(Code_Near_Jump)
  FFF098B4  B06D              movu.b  1[r6], r5
  FFF098B6  755559            cmp     #59h, r5 ; 'Y'
  FFF098B9  2B05              ble.b   loc_FFF098BE  ; XREF OUT: 0xFFF098BE:loc_FFF098BE
  FFF098BB  38AC00            bra.w   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
loc_FFF098BE:
  ; XREF IN: 0xFFF098B9(Code_Near_Jump)
  FFF098BE  059A1001          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF098C2  C70120            mov.b   r1, 48h+var_28[sp]
  FFF098C5  B069              movu.b  1[r6], r1
  FFF098C7  05911001          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF098CB  C70121            mov.b   r1, 48h+var_27[sp]
  FFF098CE  F9042200          mov.b   #0, 48h+var_26[sp]
  FFF098D2  71021C            add     #48h+var_2C, sp, r2
  FFF098D5  75417E            mov.l   #7Eh, r1 ; '~'
  FFF098D8  050A3302          bsr.a   sub_FFF2CBE2  ; XREF OUT: 0xFFF2CBE2:sub_FFF2CBE2
  FFF098DC  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF098E2  B94D              movu.w  0Ah[r4], r5
  FFF098E4  755526            cmp     #26h, r5 ; '&'
  FFF098E7  217D              bne.b   loc_FFF09964  ; XREF OUT: 0xFFF09964:loc_FFF09964
  FFF098E9  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF098EF  5C45              movu.w  [r4], r5
  FFF098F1  75557E            cmp     #7Eh, r5 ; '~'
  FFF098F4  2170              bne.b   loc_FFF09964  ; XREF OUT: 0xFFF09964:loc_FFF09964
loc_FFF098F6:
  ; XREF IN: 0xFFF0988E(Code_Near_Jump)
  FFF098F6  05792603          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF098FA  2E6A              bra.b   loc_FFF09964  ; XREF OUT: 0xFFF09964:loc_FFF09964
loc_FFF098FC:
  ; XREF IN: 0xFFF09183(Code_Near_Jump)
  FFF098FC  590528            movu.b  48h+var_20[sp], r5
  FFF098FF  6125              cmp     #2, r5
  FFF09901  2166              bne.b   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09903  AB86              mov.l   48h+var_10[sp], r6
  FFF09905  FB121181F9FF      mov.l   #unk_FFF98111, r1  ; XREF OUT: 0xFFF98111:unk_FFF98111
  FFF0990B  6613              mov.l   #1, r3
  FFF0990D  EF62              mov.l   r6, r2
  FFF0990F  05DE1101          bsr.a   sub_FFF1AAED  ; XREF OUT: 0xFFF1AAED:sub_FFF1AAED
  FFF09913  6101              cmp     #0, r1
  FFF09915  2052              beq.b   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF09917  716201            add     #1, r6, r2
  FFF0991A  FB123181F9FF      mov.l   #unk_FFF98131, r1  ; XREF OUT: 0xFFF98131:unk_FFF98131
  FFF09920  6613              mov.l   #1, r3
  FFF09922  05CB1101          bsr.a   sub_FFF1AAED  ; XREF OUT: 0xFFF1AAED:sub_FFF1AAED
  FFF09926  6101              cmp     #0, r1
  FFF09928  203F              beq.b   loc_FFF09967  ; XREF OUT: 0xFFF09967:loc_FFF09967
  FFF0992A  05F49703          bsr.a   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF0992E  BD83              movu.w  48h+var_1C[sp], r3
  FFF09930  FB42ABC30000      mov.l   #byte_C3AB, r4  ; XREF OUT: 0x0000C3AB:byte_C3AB
  FFF09936  723554FF          add     #-0ACh, r3, r5
  FFF0993A  5B55              movu.b  r5, r5
  FFF0993C  6C15              shll    #1, r5
  FFF0993E  4B54              add     r5, r4
  FFF09940  C064              mov.b   [r6], [r4]
  FFF09942  C5640101          mov.b   1[r6], 1[r4]
  FFF09946  05F39703          bsr.a   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF0994A  05730904          bsr.a   sub_FFF4A2BD  ; XREF OUT: 0xFFF4A2BD:sub_FFF4A2BD
  FFF0994E  75416D            mov.l   #6Dh, r1 ; 'm'
  FFF09951  05E32903          bsr.a   sub_FFF3C334  ; XREF OUT: 0xFFF3C334:sub_FFF3C334
  FFF09955  6101              cmp     #0, r1
  FFF09957  200D              beq.b   loc_FFF09964  ; XREF OUT: 0xFFF09964:loc_FFF09964
  FFF09959  05F57600          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF0995D  75416D            mov.l   #6Dh, r1 ; 'm'
  FFF09960  05A02903          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
loc_FFF09964:
  ; XREF IN: 0xFFF0975F(Code_Near_Jump), 0xFFF097C2(Code_Near_Jump), 0xFFF09812(Code_Near_Jump), 0xFFF09880(Code_Near_Jump), 0xFFF09890(Code_Near_Jump), 0xFFF098E7(Code_Near_Jump), 0xFFF098F4(Code_Near_Jump), 0xFFF098FA(Code_Near_Jump), ... (+1)
  FFF09964  6607              mov.l   #0, r7
  FFF09966  08                bra.s   loc_FFF0996E  ; XREF OUT: 0xFFF0996E:loc_FFF0996E
loc_FFF09967:
  ; XREF IN: 0xFFF09186(Code_Near_Jump), 0xFFF0918D(Code_Near_Jump), 0xFFF091A6(Code_Near_Jump), 0xFFF091AC(Code_Near_Jump), 0xFFF091B9(Code_Near_Jump), 0xFFF091BF(Code_Near_Jump), 0xFFF091C5(Code_Near_Jump), 0xFFF091CB(Code_Near_Jump), ... (+103)
  FFF09967  590734            movu.b  48h+var_14[sp], r7
  FFF0996A  6107              cmp     #0, r7
  FFF0996C  2122              bne.b   loc_FFF0998E  ; XREF OUT: 0xFFF0998E:loc_FFF0998E
loc_FFF0996E:
  ; XREF IN: 0xFFF09966(Code_Near_Jump)
  FFF0996E  BD86              movu.w  48h+var_1C[sp], r6
  FFF09970  755664            cmp     #64h, r6 ; 'd'
  FFF09973  15                beq.s   loc_FFF09978  ; XREF OUT: 0xFFF09978:loc_FFF09978
  FFF09974  755665            cmp     #65h, r6 ; 'e'
  FFF09977  1D                bne.s   loc_FFF0997C  ; XREF OUT: 0xFFF0997C:loc_FFF0997C
loc_FFF09978:
  ; XREF IN: 0xFFF09973(Code_Near_Jump)
  FFF09978  055F6504          bsr.a   sub_FFF4FED7  ; XREF OUT: 0xFFF4FED7:sub_FFF4FED7
loc_FFF0997C:
  ; XREF IN: 0xFFF09977(Code_Near_Jump)
  FFF0997C  BD81              movu.w  48h+var_1C[sp], r1
  FFF0997E  058A2402          bsr.a   sub_FFF2BE08  ; XREF OUT: 0xFFF2BE08:sub_FFF2BE08
  FFF09982  755664            cmp     #64h, r6 ; 'd'
  FFF09985  15                beq.s   loc_FFF0998A  ; XREF OUT: 0xFFF0998A:loc_FFF0998A
  FFF09986  755665            cmp     #65h, r6 ; 'e'
  FFF09989  1D                bne.s   loc_FFF0998E  ; XREF OUT: 0xFFF0998E:loc_FFF0998E
loc_FFF0998A:
  ; XREF IN: 0xFFF09985(Code_Near_Jump)
  FFF0998A  054D6504          bsr.a   sub_FFF4FED7  ; XREF OUT: 0xFFF4FED7:sub_FFF4FED7
loc_FFF0998E:
  ; XREF IN: 0xFFF0996C(Code_Near_Jump), 0xFFF09989(Code_Near_Jump)
  FFF0998E  EF71              mov.l   r7, r1
  FFF09990  3F6A17            rtsd    #5Ch, r6-r10
