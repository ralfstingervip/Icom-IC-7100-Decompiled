; ============================================================================
; Function: sub_FFF070F8
; Address:  0xFFF070F8 - 0xFFF072F3 (size=507 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0707A (sub_FFF06F87) [Code_Near_Call]
; Callees (16):
;   -> 0xFFF0AC5C (sub_FFF0AC5C) [Code_Near_Call]
;   -> 0xFFF0AC7A (sub_FFF0AC7A) [Code_Near_Call]
;   -> 0xFFF0AC98 (sub_FFF0AC98) [Code_Near_Call]
;   -> 0xFFF36E17 (sub_FFF36E17) [Code_Near_Call]
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
;   -> 0xFFF36DF5 (sub_FFF36DF5) [Code_Near_Call]
;   -> 0xFFF3A8FA (sub_FFF3A8FA) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF0AC37 (sub_FFF0AC37) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0AC11 (sub_FFF0AC11) [Code_Near_Call]
;   -> 0xFFF0AC49 (sub_FFF0AC49) [Code_Near_Call]
;   -> 0xFFF0ABEF (sub_FFF0ABEF) [Code_Near_Call]
;   -> 0xFFF06DD6 (sub_FFF06DD6) [Code_Near_Call]
; ============================================================================

sub_FFF070F8:
  ; XREF IN: 0xFFF0707A(Code_Near_Call)
  FFF070F8  6E6A              pushm   r6-r10
  FFF070FA  7100EC            add     #-14h, sp, sp
  FFF070FD  6604              mov.l   #0, r4
  FFF070FF  FB823D8A0000      mov.l   #byte_8A3D, r8  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF07105  C304              mov.b   r4, 14h+var_14[sp]
  FFF07107  F486              btst    #6, [r8].b
  FFF07109  19                bne.s   loc_FFF07112  ; XREF OUT: 0xFFF07112:loc_FFF07112
  FFF0710A  FB523C8A0000      mov.l   #byte_8A3C, r5  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF07110  F05B              bclr    #3, [r5].b
loc_FFF07112:
  ; XREF IN: 0xFFF07109(Code_Near_Jump)
  FFF07112  FB923B8A0000      mov.l   #byte_8A3B, r9  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF07118  F494              btst    #4, [r9].b
  FFF0711A  11                beq.s   loc_FFF07123  ; XREF OUT: 0xFFF07123:loc_FFF07123
  FFF0711B  F09C              bclr    #4, [r9].b
  FFF0711D  F804FC            mov.b   #-4, 14h+var_14[sp]
  FFF07120  387901            bra.w   loc_FFF07299  ; XREF OUT: 0xFFF07299:loc_FFF07299
loc_FFF07123:
  ; XREF IN: 0xFFF0711A(Code_Near_Jump)
  FFF07123  F493              btst    #3, [r9].b
  FFF07125  200F              beq.b   loc_FFF07134  ; XREF OUT: 0xFFF07134:loc_FFF07134
  FFF07127  FB523C8A0000      mov.l   #byte_8A3C, r5  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF0712D  F05C              bclr    #4, [r5].b
  FFF0712F  F09B              bclr    #3, [r9].b
  FFF07131  386501            bra.w   loc_FFF07296  ; XREF OUT: 0xFFF07296:loc_FFF07296
loc_FFF07134:
  ; XREF IN: 0xFFF07125(Code_Near_Jump)
  FFF07134  FB723C8A0000      mov.l   #byte_8A3C, r7  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF0713A  F477              btst    #7, [r7].b
  FFF0713C  210C              bne.b   loc_FFF07148  ; XREF OUT: 0xFFF07148:loc_FFF07148
  FFF0713E  FB623E8A0000      mov.l   #byte_8A3E, r6  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF07144  F06F              bclr    #7, [r6].b
  FFF07146  2E19              bra.b   loc_FFF0715F  ; XREF OUT: 0xFFF0715F:loc_FFF0715F
loc_FFF07148:
  ; XREF IN: 0xFFF0713C(Code_Near_Jump)
  FFF07148  FB523E8A0000      mov.l   #byte_8A3E, r5  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF0714E  EF56              mov.l   r5, r6
  FFF07150  F457              btst    #7, [r5].b
  FFF07152  200D              beq.b   loc_FFF0715F  ; XREF OUT: 0xFFF0715F:loc_FFF0715F
  FFF07154  F06F              bclr    #7, [r6].b
  FFF07156  39063B            bsr.w   sub_FFF0AC5C  ; XREF OUT: 0xFFF0AC5C:sub_FFF0AC5C
  FFF07159  6614              mov.l   #1, r4
  FFF0715B  F074              bset    #4, [r7].b
  FFF0715D  C304              mov.b   r4, 14h+var_14[sp]
loc_FFF0715F:
  ; XREF IN: 0xFFF07146(Code_Near_Jump), 0xFFF07152(Code_Near_Jump)
  FFF0715F  F476              btst    #6, [r7].b
  FFF07161  1D                bne.s   loc_FFF07166  ; XREF OUT: 0xFFF07166:loc_FFF07166
  FFF07162  F06E              bclr    #6, [r6].b
  FFF07164  2E15              bra.b   loc_FFF07179  ; XREF OUT: 0xFFF07179:loc_FFF07179
loc_FFF07166:
  ; XREF IN: 0xFFF07161(Code_Near_Jump)
  FFF07166  6104              cmp     #0, r4
  FFF07168  2111              bne.b   loc_FFF07179  ; XREF OUT: 0xFFF07179:loc_FFF07179
  FFF0716A  F466              btst    #6, [r6].b
  FFF0716C  200D              beq.b   loc_FFF07179  ; XREF OUT: 0xFFF07179:loc_FFF07179
  FFF0716E  F06E              bclr    #6, [r6].b
  FFF07170  390A3B            bsr.w   sub_FFF0AC7A  ; XREF OUT: 0xFFF0AC7A:sub_FFF0AC7A
  FFF07173  6614              mov.l   #1, r4
  FFF07175  F074              bset    #4, [r7].b
  FFF07177  C304              mov.b   r4, 14h+var_14[sp]
loc_FFF07179:
  ; XREF IN: 0xFFF07164(Code_Near_Jump), 0xFFF07168(Code_Near_Jump), 0xFFF0716C(Code_Near_Jump)
  FFF07179  F475              btst    #5, [r7].b
  FFF0717B  1D                bne.s   loc_FFF07180  ; XREF OUT: 0xFFF07180:loc_FFF07180
  FFF0717C  F06D              bclr    #5, [r6].b
  FFF0717E  2E14              bra.b   loc_FFF07192  ; XREF OUT: 0xFFF07192:loc_FFF07192
loc_FFF07180:
  ; XREF IN: 0xFFF0717B(Code_Near_Jump)
  FFF07180  6104              cmp     #0, r4
  FFF07182  2110              bne.b   loc_FFF07192  ; XREF OUT: 0xFFF07192:loc_FFF07192
  FFF07184  F465              btst    #5, [r6].b
  FFF07186  200C              beq.b   loc_FFF07192  ; XREF OUT: 0xFFF07192:loc_FFF07192
  FFF07188  F06D              bclr    #5, [r6].b
  FFF0718A  390E3B            bsr.w   sub_FFF0AC98  ; XREF OUT: 0xFFF0AC98:sub_FFF0AC98
  FFF0718D  F074              bset    #4, [r7].b
  FFF0718F  380701            bra.w   loc_FFF07296  ; XREF OUT: 0xFFF07296:loc_FFF07296
loc_FFF07192:
  ; XREF IN: 0xFFF0717E(Code_Near_Jump), 0xFFF07182(Code_Near_Jump), 0xFFF07186(Code_Near_Jump)
  FFF07192  6104              cmp     #0, r4
  FFF07194  3B0501            bne.w   loc_FFF07299  ; XREF OUT: 0xFFF07299:loc_FFF07299
  FFF07197  FB421EC30000      mov.l   #byte_C31E, r4  ; XREF OUT: 0x0000C31E:byte_C31E
  FFF0719D  5845              movu.b  [r4], r5
  FFF0719F  661A              mov.l   #1, r10
  FFF071A1  C70A04            mov.b   r10, 14h+var_10[sp]
  FFF071A4  C70A08            mov.b   r10, 14h+var_C[sp]
  FFF071A7  6105              cmp     #0, r5
  FFF071A9  1F                bne.s   loc_FFF071B0  ; XREF OUT: 0xFFF071B0:loc_FFF071B0
  FFF071AA  F08F              bclr    #7, [r8].b
  FFF071AC  F08E              bclr    #6, [r8].b
  FFF071AE  F07B              bclr    #3, [r7].b
loc_FFF071B0:
  ; XREF IN: 0xFFF071A9(Code_Near_Jump)
  FFF071B0  5A451401          movu.b  114h[r4], r5
  FFF071B4  6105              cmp     #0, r5
  FFF071B6  1D                bne.s   loc_FFF071BB  ; XREF OUT: 0xFFF071BB:loc_FFF071BB
  FFF071B7  F08D              bclr    #5, [r8].b
  FFF071B9  F08C              bclr    #4, [r8].b
loc_FFF071BB:
  ; XREF IN: 0xFFF071B6(Code_Near_Jump)
  FFF071BB  055CFC02          bsr.a   sub_FFF36E17  ; XREF OUT: 0xFFF36E17:sub_FFF36E17
  FFF071BF  6101              cmp     #0, r1
  FFF071C1  2119              bne.b   loc_FFF071DA  ; XREF OUT: 0xFFF071DA:loc_FFF071DA
  FFF071C3  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF071C9  F55732            btst    #7, 32h[r5].b
  FFF071CC  200E              beq.b   loc_FFF071DA  ; XREF OUT: 0xFFF071DA:loc_FFF071DA
  FFF071CE  FB421DD90000      mov.l   #byte_D91D, r4  ; XREF OUT: 0x0000D91D:byte_D91D
  FFF071D4  5845              movu.b  [r4], r5
  FFF071D6  6105              cmp     #0, r5
  FFF071D8  201D              beq.b   loc_FFF071F5  ; XREF OUT: 0xFFF071F5:loc_FFF071F5
loc_FFF071DA:
  ; XREF IN: 0xFFF071C1(Code_Near_Jump), 0xFFF071CC(Code_Near_Jump)
  FFF071DA  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF071E0  EF56              mov.l   r5, r6
  FFF071E2  F457              btst    #7, [r5].b
  FFF071E4  2111              bne.b   loc_FFF071F5  ; XREF OUT: 0xFFF071F5:loc_FFF071F5
  FFF071E6  0543E9FF          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF071EA  6101              cmp     #0, r1
  FFF071EC  19                bne.s   loc_FFF071F5  ; XREF OUT: 0xFFF071F5:loc_FFF071F5
  FFF071ED  0508FC02          bsr.a   sub_FFF36DF5  ; XREF OUT: 0xFFF36DF5:sub_FFF36DF5
  FFF071F1  6101              cmp     #0, r1
  FFF071F3  200F              beq.b   loc_FFF07202  ; XREF OUT: 0xFFF07202:loc_FFF07202
loc_FFF071F5:
  ; XREF IN: 0xFFF071D8(Code_Near_Jump), 0xFFF071E4(Code_Near_Jump), 0xFFF071EC(Code_Near_Jump)
  FFF071F5  660A              mov.l   #0, r10
  FFF071F7  C70A04            mov.b   r10, 14h+var_10[sp]
  FFF071FA  F07B              bclr    #3, [r7].b
  FFF071FC  FB62BED30000      mov.l   #byte_D3BE, r6  ; XREF OUT: 0x0000D3BE:byte_D3BE
loc_FFF07202:
  ; XREF IN: 0xFFF071F3(Code_Near_Jump)
  FFF07202  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF07208  F55732            btst    #7, 32h[r5].b
  FFF0720B  201B              beq.b   loc_FFF07226  ; XREF OUT: 0xFFF07226:loc_FFF07226
  FFF0720D  F466              btst    #6, [r6].b
  FFF0720F  FCDB12            scgeu.l r1
  FFF07212  05E83603          bsr.a   sub_FFF3A8FA  ; XREF OUT: 0xFFF3A8FA:sub_FFF3A8FA
  FFF07216  6101              cmp     #0, r1
  FFF07218  200E              beq.b   loc_FFF07226  ; XREF OUT: 0xFFF07226:loc_FFF07226
  FFF0721A  FB421DD90000      mov.l   #byte_D91D, r4  ; XREF OUT: 0x0000D91D:byte_D91D
  FFF07220  5845              movu.b  [r4], r5
  FFF07222  6105              cmp     #0, r5
  FFF07224  2022              beq.b   loc_FFF07246  ; XREF OUT: 0xFFF07246:loc_FFF07246
loc_FFF07226:
  ; XREF IN: 0xFFF0720B(Code_Near_Jump), 0xFFF07218(Code_Near_Jump)
  FFF07226  F466              btst    #6, [r6].b
  FFF07228  FCDB52            scgeu.l r5
  FFF0722B  19                bne.s   loc_FFF07234  ; XREF OUT: 0xFFF07234:loc_FFF07234
  FFF0722C  05FDE8FF          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF07230  6101              cmp     #0, r1
  FFF07232  2114              bne.b   loc_FFF07246  ; XREF OUT: 0xFFF07246:loc_FFF07246
loc_FFF07234:
  ; XREF IN: 0xFFF0722B(Code_Near_Jump)
  FFF07234  F467              btst    #7, [r6].b
  FFF07236  2110              bne.b   loc_FFF07246  ; XREF OUT: 0xFFF07246:loc_FFF07246
  FFF07238  0572C303          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0723C  6101              cmp     #0, r1
  FFF0723E  18                bne.s   loc_FFF07246  ; XREF OUT: 0xFFF07246:loc_FFF07246
  FFF0723F  0597FB02          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF07243  6101              cmp     #0, r1
  FFF07245  14                beq.s   loc_FFF07249  ; XREF OUT: 0xFFF07249:loc_FFF07249
loc_FFF07246:
  ; XREF IN: 0xFFF07224(Code_Near_Jump), 0xFFF07232(Code_Near_Jump), 0xFFF07236(Code_Near_Jump), 0xFFF0723E(Code_Near_Jump)
  FFF07246  3C0800            mov.b   #0, 14h+var_C[sp]
loc_FFF07249:
  ; XREF IN: 0xFFF07245(Code_Near_Jump)
  FFF07249  F485              btst    #5, [r8].b
  FFF0724B  10                beq.s   loc_FFF07253  ; XREF OUT: 0xFFF07253:loc_FFF07253
  FFF0724C  F08D              bclr    #5, [r8].b
  FFF0724E  39E939            bsr.w   sub_FFF0AC37  ; XREF OUT: 0xFFF0AC37:sub_FFF0AC37
  FFF07251  2E17              bra.b   loc_FFF07268  ; XREF OUT: 0xFFF07268:loc_FFF07268
loc_FFF07253:
  ; XREF IN: 0xFFF0724B(Code_Near_Jump)
  FFF07253  F487              btst    #7, [r8].b
  FFF07255  2017              beq.b   loc_FFF0726C  ; XREF OUT: 0xFFF0726C:loc_FFF0726C
  FFF07257  610A              cmp     #0, r10
  FFF07259  2013              beq.b   loc_FFF0726C  ; XREF OUT: 0xFFF0726C:loc_FFF0726C
  FFF0725B  F08F              bclr    #7, [r8].b
  FFF0725D  05D77603          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF07261  05B17703          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF07265  39AC39            bsr.w   sub_FFF0AC11  ; XREF OUT: 0xFFF0AC11:sub_FFF0AC11
loc_FFF07268:
  ; XREF IN: 0xFFF07251(Code_Near_Jump)
  FFF07268  F074              bset    #4, [r7].b
  FFF0726A  2E2C              bra.b   loc_FFF07296  ; XREF OUT: 0xFFF07296:loc_FFF07296
loc_FFF0726C:
  ; XREF IN: 0xFFF07255(Code_Near_Jump), 0xFFF07259(Code_Near_Jump)
  FFF0726C  F484              btst    #4, [r8].b
  FFF0726E  2017              beq.b   loc_FFF07285  ; XREF OUT: 0xFFF07285:loc_FFF07285
  FFF07270  B202              movu.b  14h+var_C[sp], r2
  FFF07272  6102              cmp     #0, r2
  FFF07274  2011              beq.b   loc_FFF07285  ; XREF OUT: 0xFFF07285:loc_FFF07285
  FFF07276  F473              btst    #3, [r7].b
  FFF07278  210D              bne.b   loc_FFF07285  ; XREF OUT: 0xFFF07285:loc_FFF07285
  FFF0727A  F08C              bclr    #4, [r8].b
  FFF0727C  39CD39            bsr.w   sub_FFF0AC49  ; XREF OUT: 0xFFF0AC49:sub_FFF0AC49
  FFF0727F  F074              bset    #4, [r7].b
  FFF07281  F073              bset    #3, [r7].b
  FFF07283  2E13              bra.b   loc_FFF07296  ; XREF OUT: 0xFFF07296:loc_FFF07296
loc_FFF07285:
  ; XREF IN: 0xFFF0726E(Code_Near_Jump), 0xFFF07274(Code_Near_Jump), 0xFFF07278(Code_Near_Jump)
  FFF07285  F486              btst    #6, [r8].b
  FFF07287  2012              beq.b   loc_FFF07299  ; XREF OUT: 0xFFF07299:loc_FFF07299
  FFF07289  610A              cmp     #0, r10
  FFF0728B  200E              beq.b   loc_FFF07299  ; XREF OUT: 0xFFF07299:loc_FFF07299
  FFF0728D  F08E              bclr    #6, [r8].b
  FFF0728F  396039            bsr.w   sub_FFF0ABEF  ; XREF OUT: 0xFFF0ABEF:sub_FFF0ABEF
  FFF07292  F074              bset    #4, [r7].b
  FFF07294  F07B              bclr    #3, [r7].b
loc_FFF07296:
  ; XREF IN: 0xFFF07131(Code_Near_Jump), 0xFFF0718F(Code_Near_Jump), 0xFFF0726A(Code_Near_Jump), 0xFFF07283(Code_Near_Jump)
  FFF07296  F80401            mov.b   #1, 14h+var_14[sp]
loc_FFF07299:
  ; XREF IN: 0xFFF07120(Code_Near_Jump), 0xFFF07194(Code_Near_Jump), 0xFFF07287(Code_Near_Jump), 0xFFF0728B(Code_Near_Jump)
  FFF07299  5804              movu.b  14h+var_14[sp], r4
  FFF0729B  6104              cmp     #0, r4
  FFF0729D  2053              beq.b   loc_FFF072F0  ; XREF OUT: 0xFFF072F0:loc_FFF072F0
  FFF0729F  7554FC            cmp     #-4, r4
  FFF072A2  11                beq.s   loc_FFF072AB  ; XREF OUT: 0xFFF072AB:loc_FFF072AB
  FFF072A3  FB52448A0000      mov.l   #byte_8A44, r5  ; XREF OUT: 0x00008A44:byte_8A44
  FFF072A9  C050              mov.b   [r5], 14h+var_14[sp]
loc_FFF072AB:
  ; XREF IN: 0xFFF072A2(Code_Near_Jump)
  FFF072AB  7FB8              clrpsw  i
loc_FFF072AD:
  ; XREF IN: 0xFFF072B2(Code_Near_Jump)
  FFF072AD  FD6A05            mvfc    psw, r5
  FFF072B0  7D05              btst    #10h, r5
  FFF072B2  21FB              bne.b   loc_FFF072AD  ; XREF OUT: 0xFFF072AD:loc_FFF072AD
  FFF072B4  F497              btst    #7, [r9].b
  FFF072B6  FCDB52            scgeu.l r5
  FFF072B9  2113              bne.b   loc_FFF072CC  ; XREF OUT: 0xFFF072CC:loc_FFF072CC
  FFF072BB  FB42388A0000      mov.l   #byte_8A38, r4  ; XREF OUT: 0x00008A38:byte_8A38
  FFF072C1  5845              movu.b  [r4], r5
  FFF072C3  6135              cmp     #3, r5
  FFF072C5  17                beq.s   loc_FFF072CC  ; XREF OUT: 0xFFF072CC:loc_FFF072CC
  FFF072C6  F84403            mov.b   #3, [r4]
  FFF072C9  390DFB            bsr.w   sub_FFF06DD6  ; XREF OUT: 0xFFF06DD6:sub_FFF06DD6
loc_FFF072CC:
  ; XREF IN: 0xFFF072B9(Code_Near_Jump), 0xFFF072C5(Code_Near_Jump)
  FFF072CC  5804              movu.b  14h+var_14[sp], r4
  FFF072CE  FB5E508208        mov.l   #SCI2_BASE, r5  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF072D3  80DC              mov.b   r4, 3[r5]
  FFF072D5  FB52BD8A0000      mov.l   #byte_8ABD, r5  ; XREF OUT: 0x00008ABD:byte_8ABD
  FFF072DB  F098              bclr    #0, [r9].b
  FFF072DD  A08C              mov.l   r4, 14h+var_8[sp]
  FFF072DF  8404              mov.b   r4, 14h+var_4[sp]
  FFF072E1  C354              mov.b   r4, [r5]
  FFF072E3  FB423F8A0000      mov.l   #byte_8A3F, r4  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF072E9  F84401            mov.b   #1, [r4]
  FFF072EC  F095              bset    #5, [r9].b
  FFF072EE  7FA8              setpsw  i
loc_FFF072F0:
  ; XREF IN: 0xFFF0729D(Code_Near_Jump)
  FFF072F0  3F6A0A            rtsd    #28h, r6-r10
