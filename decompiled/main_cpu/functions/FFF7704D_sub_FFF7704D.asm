; ============================================================================
; Function: sub_FFF7704D
; Address:  0xFFF7704D - 0xFFF7724A (size=509 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF72E78 (sub_FFF72E49) [Code_Near_Call]
;   <- 0xFFF73612 (sub_FFF7355F) [Code_Near_Call]
;   <- 0xFFF736BA (sub_FFF73641) [Code_Near_Call]
;   <- 0xFFF739ED (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF7483F (sub_FFF747FB) [Code_Near_Call]
;   <- 0xFFF77933 (sub_FFF77924) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF76EA5 (sub_FFF76EA5) [Code_Near_Call]
;   -> 0xFFF7700C (sub_FFF7700C) [Code_Near_Call]
; ============================================================================

sub_FFF7704D:
  ; XREF IN: 0xFFF72E78(Code_Near_Call), 0xFFF73612(Code_Near_Call), 0xFFF736BA(Code_Near_Call), 0xFFF739ED(Code_Near_Call), 0xFFF7483F(Code_Near_Call), 0xFFF77933(Code_Near_Call)
  FFF7704D  6E6D              pushm   r6-r13
  FFF7704F  60C0              sub     #0Ch, sp
  FFF77051  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF77057  EC56              mov.l   [r5], r6
  FFF77059  AB05              mov.l   0Ch+arg_0[sp], r5
  FFF7705B  E304              mov.l   r4, 0Ch+var_C[sp]
  FFF7705D  F85600            mov.l   #0, [r5]
  FFF77060  EF35              mov.l   r3, r5
  FFF77062  EF3F              mov.l   r3, r15
  FFF77064  EF2B              mov.l   r2, r11
  FFF77066  EF17              mov.l   r1, r7
  FFF77068  6415              and     #1, r5
  FFF7706A  A00D              mov.l   r5, 0Ch+var_8[sp]
  FFF7706C  2019              beq.b   loc_FFF77085  ; XREF OUT: 0xFFF77085:loc_FFF77085
  FFF7706E  597345            movu.b  45h[r7], r3
  FFF77071  FB12F87EF8FF      mov.l   #unk_FFF87EF8, r1  ; XREF OUT: 0xFFF87EF8:unk_FFF87EF8
  FFF77077  ACF4              mov.l   48h[r7], r4
  FFF77079  6618              mov.l   #1, r8
  FFF7707B  451304            cmp     4[r1], r3
  FFF7707E  2505              bleu.b  loc_FFF77083  ; XREF OUT: 0xFFF77083:loc_FFF77083
  FFF77080  38BC01            bra.w   loc_FFF7723C  ; XREF OUT: 0xFFF7723C:loc_FFF7723C
loc_FFF77083:
  ; XREF IN: 0xFFF7707E(Code_Near_Jump)
  FFF77083  2E17              bra.b   loc_FFF7709A  ; XREF OUT: 0xFFF7709A:loc_FFF7709A
loc_FFF77085:
  ; XREF IN: 0xFFF7706C(Code_Near_Jump)
  FFF77085  597346            movu.b  46h[r7], r3
  FFF77088  FB12F87EF8FF      mov.l   #unk_FFF87EF8, r1  ; XREF OUT: 0xFFF87EF8:unk_FFF87EF8
  FFF7708E  ACFC              mov.l   4Ch[r7], r4
  FFF77090  6628              mov.l   #2, r8
  FFF77092  451305            cmp     5[r1], r3
  FFF77095  2505              bleu.b  loc_FFF7709A  ; XREF OUT: 0xFFF7709A:loc_FFF7709A
  FFF77097  38A501            bra.w   loc_FFF7723C  ; XREF OUT: 0xFFF7723C:loc_FFF7723C
loc_FFF7709A:
  ; XREF IN: 0xFFF77083(Code_Near_Jump), 0xFFF77095(Code_Near_Jump)
  FFF7709A  597544            movu.b  44h[r7], r5
  FFF7709D  4753              cmp     r5, r3
  FFF7709F  2205              bgeu.b  loc_FFF770A4  ; XREF OUT: 0xFFF770A4:loc_FFF770A4
  FFF770A1  38A201            bra.w   loc_FFF77243  ; XREF OUT: 0xFFF77243:loc_FFF77243
loc_FFF770A4:
  ; XREF IN: 0xFFF7709F(Code_Near_Jump)
  FFF770A4  6612              mov.l   #1, r2
  FFF770A6  FD6252            shll    r5, r2
  FFF770A9  6012              sub     #1, r2
  FFF770AB  FC3324            tst     r2, r4
  FFF770AE  3B9501            bne.w   loc_FFF77243  ; XREF OUT: 0xFFF77243:loc_FFF77243
  FFF770B1  A914              mov.l   10h[r1], r4
  FFF770B3  ED690F            mov.l   3Ch[r6], r9
  FFF770B6  6014              sub     #1, r4
  FFF770B8  53B4              and     r11, r4
  FFF770BA  6C24              shll    #2, r4
  FFF770BC  644F              and     #4, r15
  FFF770BE  4B49              add     r4, r9
  FFF770C0  E70F02            mov.l   r15, 0Ch+var_4[sp]
  FFF770C3  EC7A              mov.l   [r7], r10
  FFF770C5  716D28            add     #28h, r6, r13 ; '('
  FFF770C8  716C20            add     #20h, r6, r12 ; ' '
loc_FFF770CB:
  ; XREF IN: 0xFFF7715D(Code_Near_Jump), 0xFFF7716F(Code_Near_Jump)
  FFF770CB  6602              mov.l   #0, r2
  FFF770CD  EC91              mov.l   [r9], r1
  FFF770CF  2E27              bra.b   loc_FFF770F6  ; XREF OUT: 0xFFF770F6:loc_FFF770F6
loc_FFF770D1:
  ; XREF IN: 0xFFF770F8(Code_Near_Jump)
  FFF770D1  06851B04          cmp     10h[r1].l, r11
  FFF770D5  211F              bne.b   loc_FFF770F4  ; XREF OUT: 0xFFF770F4:loc_FFF770F4
  FFF770D7  06841A            cmp     [r1].l, r10
  FFF770DA  211A              bne.b   loc_FFF770F4  ; XREF OUT: 0xFFF770F4:loc_FFF770F4
  FFF770DC  B914              movu.w  8[r1], r4
  FFF770DE  FC3384            tst     r8, r4
  FFF770E1  2013              beq.b   loc_FFF770F4  ; XREF OUT: 0xFFF770F4:loc_FFF770F4
  FFF770E3  06851703          cmp     0Ch[r1].l, r7
  FFF770E7  210D              bne.b   loc_FFF770F4  ; XREF OUT: 0xFFF770F4:loc_FFF770F4
  FFF770E9  7C84              btst    #8, r4
  FFF770EB  3AA200            beq.w   loc_FFF7718D  ; XREF OUT: 0xFFF7718D:loc_FFF7718D
  FFF770EE  78F4              bset    #0Fh, r4
  FFF770F0  9114              mov.w   r4, 8[r1]
  FFF770F2  2E68              bra.b   loc_FFF7715A  ; XREF OUT: 0xFFF7715A:loc_FFF7715A
loc_FFF770F4:
  ; XREF IN: 0xFFF770D5(Code_Near_Jump), 0xFFF770DA(Code_Near_Jump), 0xFFF770E1(Code_Near_Jump), 0xFFF770E7(Code_Near_Jump)
  FFF770F4  AA19              mov.l   24h[r1], r1
loc_FFF770F6:
  ; XREF IN: 0xFFF770CF(Code_Near_Jump)
  FFF770F6  6101              cmp     #0, r1
  FFF770F8  21D9              bne.b   loc_FFF770D1  ; XREF OUT: 0xFFF770D1:loc_FFF770D1
  FFF770FA  A885              mov.l   0Ch+var_4[sp], r5
  FFF770FC  FB1AF3B9          mov.l   #-460Dh, r1
  FFF77100  EF12              mov.l   r1, r2
  FFF77102  6105              cmp     #0, r5
  FFF77104  2111              bne.b   loc_FFF77115  ; XREF OUT: 0xFFF77115:loc_FFF77115
  FFF77106  AB04              mov.l   0Ch+arg_0[sp], r4
  FFF77108  6605              mov.l   #0, r5
  FFF7710A  E345              mov.l   r5, [r4]
  FFF7710C  A04D              mov.l   r5, 4[r4]
  FFF7710E  A0C5              mov.l   r5, 8[r4]
  FFF77110  A0CD              mov.l   r5, 0Ch[r4]
  FFF77112  3F6D0B            rtsd    #2Ch, r6-r13 ; ','
loc_FFF77115:
  ; XREF IN: 0xFFF77104(Code_Near_Jump)
  FFF77115  A80D              mov.l   0Ch+var_8[sp], r5
  FFF77117  EFC3              mov.l   r12, r3
  FFF77119  6105              cmp     #0, r5
  FFF7711B  13                beq.s   loc_FFF7711E  ; XREF OUT: 0xFFF7711E:loc_FFF7711E
  FFF7711C  EFD3              mov.l   r13, r3
loc_FFF7711E:
  ; XREF IN: 0xFFF7711B(Code_Near_Jump)
  FFF7711E  6604              mov.l   #0, r4
  FFF77120  EC31              mov.l   [r3], r1
  FFF77122  2E11              bra.b   loc_FFF77133  ; XREF OUT: 0xFFF77133:loc_FFF77133
loc_FFF77124:
  ; XREF IN: 0xFFF77135(Code_Near_Jump)
  FFF77124  B915              movu.w  8[r1], r5
  FFF77126  7CB5              btst    #0Bh, r5
  FFF77128  19                bne.s   loc_FFF77131  ; XREF OUT: 0xFFF77131:loc_FFF77131
  FFF77129  A81D              mov.l   4[r1], r5
  FFF7712B  6214              add     #1, r4
  FFF7712D  6105              cmp     #0, r5
  FFF7712F  2B08              ble.b   loc_FFF77137  ; XREF OUT: 0xFFF77137:loc_FFF77137
loc_FFF77131:
  ; XREF IN: 0xFFF77128(Code_Near_Jump)
  FFF77131  AA11              mov.l   20h[r1], r1
loc_FFF77133:
  ; XREF IN: 0xFFF77122(Code_Near_Jump)
  FFF77133  6101              cmp     #0, r1
  FFF77135  21EF              bne.b   loc_FFF77124  ; XREF OUT: 0xFFF77124:loc_FFF77124
loc_FFF77137:
  ; XREF IN: 0xFFF7712F(Code_Near_Jump)
  FFF77137  6101              cmp     #0, r1
  FFF77139  2127              bne.b   loc_FFF77160  ; XREF OUT: 0xFFF77160:loc_FFF77160
  FFF7713B  6104              cmp     #0, r4
  FFF7713D  18                bne.s   loc_FFF77145  ; XREF OUT: 0xFFF77145:loc_FFF77145
  FFF7713E  FB1AFCB9          mov.l   #-4604h, r1
  FFF77142  3F6D0B            rtsd    #2Ch, r6-r13 ; ','
loc_FFF77145:
  ; XREF IN: 0xFFF7713D(Code_Near_Jump)
  FFF77145  A80D              mov.l   0Ch+var_8[sp], r5
  FFF77147  FB4A0002          mov.l   #200h, r4
  FFF7714B  6105              cmp     #0, r5
  FFF7714D  15                beq.s   loc_FFF77152  ; XREF OUT: 0xFFF77152:loc_FFF77152
  FFF7714E  FB4A0001          mov.l   #100h, r4
loc_FFF77152:
  ; XREF IN: 0xFFF7714D(Code_Near_Jump)
  FFF77152  A86D              mov.l   4[r6], r5
  FFF77154  EF31              mov.l   r3, r1
  FFF77156  5745              or      r4, r5
  FFF77158  A06D              mov.l   r5, 4[r6]
loc_FFF7715A:
  ; XREF IN: 0xFFF770F2(Code_Near_Jump)
  FFF7715A  394BFD            bsr.w   sub_FFF76EA5  ; XREF OUT: 0xFFF76EA5:sub_FFF76EA5
  FFF7715D  386EFF            bra.w   loc_FFF770CB  ; XREF OUT: 0xFFF770CB:loc_FFF770CB
loc_FFF77160:
  ; XREF IN: 0xFFF77139(Code_Near_Jump)
  FFF77160  B915              movu.w  8[r1], r5
  FFF77162  7CA5              btst    #0Ah, r5
  FFF77164  200E              beq.b   loc_FFF77172  ; XREF OUT: 0xFFF77172:loc_FFF77172
  FFF77166  EC15              mov.l   [r1], r5
  FFF77168  6105              cmp     #0, r5
  FFF7716A  2908              blt.b   loc_FFF77172  ; XREF OUT: 0xFFF77172:loc_FFF77172
  FFF7716C  39A0FE            bsr.w   sub_FFF7700C  ; XREF OUT: 0xFFF7700C:sub_FFF7700C
  FFF7716F  385CFF            bra.w   loc_FFF770CB  ; XREF OUT: 0xFFF770CB:loc_FFF770CB
loc_FFF77172:
  ; XREF IN: 0xFFF77164(Code_Near_Jump), 0xFFF7716A(Code_Near_Jump)
  FFF77172  3E1100            mov.l   #0, 4[r1]
  FFF77175  E31A              mov.l   r10, [r1]
  FFF77177  E71B04            mov.l   r11, 10h[r1]
  FFF7717A  A09F              mov.l   r7, 0Ch[r1]
  FFF7717C  B914              movu.w  8[r1], r4
  FFF7717E  6434              and     #3, r4
  FFF77180  7884              bset    #8, r4
  FFF77182  9114              mov.w   r4, 8[r1]
  FFF77184  B8F5              movu.w  4[r7], r5
  FFF77186  7C45              btst    #4, r5
  FFF77188  15                beq.s   loc_FFF7718D  ; XREF OUT: 0xFFF7718D:loc_FFF7718D
  FFF77189  7844              bset    #4, r4
  FFF7718B  9114              mov.w   r4, 8[r1]
loc_FFF7718D:
  ; XREF IN: 0xFFF770EB(Code_Near_Jump), 0xFFF77188(Code_Near_Jump)
  FFF7718D  B915              movu.w  8[r1], r5
  FFF7718F  AA13              mov.l   20h[r1], r3
  FFF77191  A99C              mov.l   1Ch[r1], r4
  FFF77193  7C05              btst    #0, r5
  FFF77195  202C              beq.b   loc_FFF771C1  ; XREF OUT: 0xFFF771C1:loc_FFF771C1
  FFF77197  6104              cmp     #0, r4
  FFF77199  14                beq.s   loc_FFF7719D  ; XREF OUT: 0xFFF7719D:loc_FFF7719D
  FFF7719A  A243              mov.l   r3, 20h[r4]
  FFF7719C  0B                bra.s   loc_FFF7719F  ; XREF OUT: 0xFFF7719F:loc_FFF7719F
loc_FFF7719D:
  ; XREF IN: 0xFFF77199(Code_Near_Jump)
  FFF7719D  A2E3              mov.l   r3, 28h[r6]
loc_FFF7719F:
  ; XREF IN: 0xFFF7719C(Code_Near_Jump)
  FFF7719F  AA15              mov.l   20h[r1], r5
  FFF771A1  A99C              mov.l   1Ch[r1], r4
  FFF771A3  6105              cmp     #0, r5
  FFF771A5  14                beq.s   loc_FFF771A9  ; XREF OUT: 0xFFF771A9:loc_FFF771A9
  FFF771A6  A1DC              mov.l   r4, 1Ch[r5]
  FFF771A8  0B                bra.s   loc_FFF771AB  ; XREF OUT: 0xFFF771AB:loc_FFF771AB
loc_FFF771A9:
  ; XREF IN: 0xFFF771A5(Code_Near_Jump)
  FFF771A9  A26C              mov.l   r4, 24h[r6]
loc_FFF771AB:
  ; XREF IN: 0xFFF771A8(Code_Near_Jump)
  FFF771AB  6605              mov.l   #0, r5
  FFF771AD  A19D              mov.l   r5, 1Ch[r1]
  FFF771AF  A215              mov.l   r5, 20h[r1]
  FFF771B1  E5610907          mov.l   24h[r6], 1Ch[r1]
  FFF771B5  A269              mov.l   r1, 24h[r6]
  FFF771B7  A99D              mov.l   1Ch[r1], r5
  FFF771B9  6105              cmp     #0, r5
  FFF771BB  212E              bne.b   loc_FFF771E9  ; XREF OUT: 0xFFF771E9:loc_FFF771E9
  FFF771BD  A2E1              mov.l   r1, 28h[r6]
  FFF771BF  2E2C              bra.b   loc_FFF771EB  ; XREF OUT: 0xFFF771EB:loc_FFF771EB
loc_FFF771C1:
  ; XREF IN: 0xFFF77195(Code_Near_Jump)
  FFF771C1  6104              cmp     #0, r4
  FFF771C3  14                beq.s   loc_FFF771C7  ; XREF OUT: 0xFFF771C7:loc_FFF771C7
  FFF771C4  A243              mov.l   r3, 20h[r4]
  FFF771C6  0B                bra.s   loc_FFF771C9  ; XREF OUT: 0xFFF771C9:loc_FFF771C9
loc_FFF771C7:
  ; XREF IN: 0xFFF771C3(Code_Near_Jump)
  FFF771C7  A263              mov.l   r3, 20h[r6]
loc_FFF771C9:
  ; XREF IN: 0xFFF771C6(Code_Near_Jump)
  FFF771C9  AA15              mov.l   20h[r1], r5
  FFF771CB  A99C              mov.l   1Ch[r1], r4
  FFF771CD  6105              cmp     #0, r5
  FFF771CF  14                beq.s   loc_FFF771D3  ; XREF OUT: 0xFFF771D3:loc_FFF771D3
  FFF771D0  A1DC              mov.l   r4, 1Ch[r5]
  FFF771D2  0B                bra.s   loc_FFF771D5  ; XREF OUT: 0xFFF771D5:loc_FFF771D5
loc_FFF771D3:
  ; XREF IN: 0xFFF771CF(Code_Near_Jump)
  FFF771D3  A1EC              mov.l   r4, 1Ch[r6]
loc_FFF771D5:
  ; XREF IN: 0xFFF771D2(Code_Near_Jump)
  FFF771D5  6605              mov.l   #0, r5
  FFF771D7  A19D              mov.l   r5, 1Ch[r1]
  FFF771D9  A215              mov.l   r5, 20h[r1]
  FFF771DB  E5610707          mov.l   1Ch[r6], 1Ch[r1]
  FFF771DF  A1E9              mov.l   r1, 1Ch[r6]
  FFF771E1  A99D              mov.l   1Ch[r1], r5
  FFF771E3  6105              cmp     #0, r5
  FFF771E5  1C                bne.s   loc_FFF771E9  ; XREF OUT: 0xFFF771E9:loc_FFF771E9
  FFF771E6  A261              mov.l   r1, 20h[r6]
  FFF771E8  0B                bra.s   loc_FFF771EB  ; XREF OUT: 0xFFF771EB:loc_FFF771EB
loc_FFF771E9:
  ; XREF IN: 0xFFF771BB(Code_Near_Jump), 0xFFF771E5(Code_Near_Jump)
  FFF771E9  A251              mov.l   r1, 20h[r5]
loc_FFF771EB:
  ; XREF IN: 0xFFF771BF(Code_Near_Jump), 0xFFF771E8(Code_Near_Jump)
  FFF771EB  AA9D              mov.l   2Ch[r1], r5
  FFF771ED  6105              cmp     #0, r5
  FFF771EF  201F              beq.b   loc_FFF7720E  ; XREF OUT: 0xFFF7720E:loc_FFF7720E
  FFF771F1  AA1C              mov.l   24h[r1], r4
  FFF771F3  AA95              mov.l   28h[r1], r5
  FFF771F5  6104              cmp     #0, r4
  FFF771F7  17                beq.s   loc_FFF771FE  ; XREF OUT: 0xFFF771FE:loc_FFF771FE
  FFF771F8  A2C5              mov.l   r5, 28h[r4]
  FFF771FA  AA1C              mov.l   24h[r1], r4
  FFF771FC  AA95              mov.l   28h[r1], r5
loc_FFF771FE:
  ; XREF IN: 0xFFF771F7(Code_Near_Jump)
  FFF771FE  6105              cmp     #0, r5
  FFF77200  14                beq.s   loc_FFF77204  ; XREF OUT: 0xFFF77204:loc_FFF77204
  FFF77201  A25C              mov.l   r4, 24h[r5]
  FFF77203  0D                bra.s   loc_FFF77208  ; XREF OUT: 0xFFF77208:loc_FFF77208
loc_FFF77204:
  ; XREF IN: 0xFFF77200(Code_Near_Jump)
  FFF77204  AA9D              mov.l   2Ch[r1], r5
  FFF77206  E354              mov.l   r4, [r5]
loc_FFF77208:
  ; XREF IN: 0xFFF77203(Code_Near_Jump)
  FFF77208  3E1900            mov.l   #0, 24h[r1]
  FFF7720B  3E1A00            mov.l   #0, 28h[r1]
loc_FFF7720E:
  ; XREF IN: 0xFFF771EF(Code_Near_Jump)
  FFF7720E  E7190B            mov.l   r9, 2Ch[r1]
  FFF77211  3E1A00            mov.l   #0, 28h[r1]
  FFF77214  E49109            mov.l   [r9], 24h[r1]
  FFF77217  E391              mov.l   r1, [r9]
  FFF77219  AA1D              mov.l   24h[r1], r5
  FFF7721B  6105              cmp     #0, r5
  FFF7721D  13                beq.s   loc_FFF77220  ; XREF OUT: 0xFFF77220:loc_FFF77220
  FFF7721E  A2D1              mov.l   r1, 28h[r5]
loc_FFF77220:
  ; XREF IN: 0xFFF7721D(Code_Near_Jump)
  FFF77220  A81D              mov.l   4[r1], r5
  FFF77222  6215              add     #1, r5
  FFF77224  A01D              mov.l   r5, 4[r1]
  FFF77226  E40105            mov.l   0Ch+var_C[sp], 14h[r1]
  FFF77229  AB05              mov.l   0Ch+arg_0[sp], r5
  FFF7722B  E351              mov.l   r1, [r5]
  FFF7722D  E5150601          mov.l   18h[r1], 4[r5]
  FFF77231  E40502            mov.l   0Ch+var_C[sp], 8[r5]
  FFF77234  E75B03            mov.l   r11, 0Ch[r5]
  FFF77237  EF21              mov.l   r2, r1
  FFF77239  3F6D0B            rtsd    #2Ch, r6-r13 ; ','
loc_FFF7723C:
  ; XREF IN: 0xFFF77080(Code_Near_Jump), 0xFFF77097(Code_Near_Jump)
  FFF7723C  FB1AE9B9          mov.l   #-4617h, r1
  FFF77240  3F6D0B            rtsd    #2Ch, r6-r13 ; ','
loc_FFF77243:
  ; XREF IN: 0xFFF770A1(Code_Near_Jump), 0xFFF770AE(Code_Near_Jump)
  FFF77243  FB1AFDB9          mov.l   #-4603h, r1
  FFF77247  3F6D0B            rtsd    #2Ch, r6-r13
