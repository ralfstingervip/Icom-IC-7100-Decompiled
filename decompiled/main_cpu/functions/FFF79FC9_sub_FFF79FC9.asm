; ============================================================================
; Function: sub_FFF79FC9
; Address:  0xFFF79FC9 - 0xFFF7A1A1 (size=472 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF790A0 (sub_FFF790A0) [Code_Near_Call]
;   -> 0xFFF78A9E (sub_FFF78A9E) [Code_Near_Call]
;   -> 0xFFF792EB (sub_FFF792EB) [Code_Near_Call]
;   -> 0xFFF79322 (sub_FFF79322) [Code_Near_Call]
;   -> 0xFFF79684 (sub_FFF79684) [Code_Near_Call]
; ============================================================================

sub_FFF79FC9:
  FFF79FC9  6E6D              pushm   r6-r13
  FFF79FCB  7200C0FE          add     #-140h, sp, sp
  FFF79FCF  E7024A            mov.l   r2, 140h+var_18[sp]
  FFF79FD2  E70149            mov.l   r1, 140h+var_1C[sp]
  FFF79FD5  EF2A              mov.l   r2, r10
  FFF79FD7  F81400            mov.b   #0, [r1]
  FFF79FDA  EF02              mov.l   sp, r2
  FFF79FDC  FB1210FAF9FF      mov.l   #unk_FFF9FA10, r1  ; XREF OUT: 0xFFF9FA10:unk_FFF9FA10
  FFF79FE2  E7034B            mov.l   r3, 140h+var_14[sp]
  FFF79FE5  05BBF0FF          bsr.a   sub_FFF790A0  ; XREF OUT: 0xFFF790A0:sub_FFF790A0
  FFF79FE9  711700            add     #0, r1, r7
  FFF79FEC  2805              bge.b   loc_FFF79FF1  ; XREF OUT: 0xFFF79FF1:loc_FFF79FF1
  FFF79FEE  38A901            bra.w   loc_FFF7A197  ; XREF OUT: 0xFFF7A197:loc_FFF7A197
loc_FFF79FF1:
  ; XREF IN: 0xFFF79FEC(Code_Near_Jump)
  FFF79FF1  710134            add     #140h+var_10C, sp, r1
  FFF79FF4  FB2212FAF9FF      mov.l   #unk_FFF9FA12, r2  ; XREF OUT: 0xFFF9FA12:unk_FFF9FA12
  FFF79FFA  6633              mov.l   #3, r3
  FFF79FFC  ED0901            mov.l   140h+var_13C[sp], r9
  FFF79FFF  EC06              mov.l   140h+var_140[sp], r6
  FFF7A001  7F87              smovu
  FFF7A003  660C              mov.l   #0, r12
  FFF7A005  E7004C            mov.l   sp, 140h+var_10[sp]
  FFF7A008  F9064D04          mov.l   #4, 140h+var_C[sp]
loc_FFF7A00C:
  ; XREF IN: 0xFFF7A113(Code_Near_Jump)
  FFF7A00C  ED024C            mov.l   140h+var_10[sp], r2
  FFF7A00F  710134            add     #140h+var_10C, sp, r1
  FFF7A012  058EF0FF          bsr.a   sub_FFF790A0  ; XREF OUT: 0xFFF790A0:sub_FFF790A0
  FFF7A016  711700            add     #0, r1, r7
  FFF7A019  2805              bge.b   loc_FFF7A01E  ; XREF OUT: 0xFFF7A01E:loc_FFF7A01E
  FFF7A01B  387C01            bra.w   loc_FFF7A197  ; XREF OUT: 0xFFF7A197:loc_FFF7A197
loc_FFF7A01E:
  ; XREF IN: 0xFFF7A019(Code_Near_Jump)
  FFF7A01E  A80D              mov.l   140h+var_13C[sp], r5
  FFF7A020  E7054E            mov.l   r5, 140h+var_8[sp]
  FFF7A023  E4004F            mov.l   140h+var_140[sp], 140h+var_4[sp]
  FFF7A026  4795              cmp     r9, r5
  FFF7A028  18                bne.s   loc_FFF7A030  ; XREF OUT: 0xFFF7A030:loc_FFF7A030
  FFF7A029  0685064F          cmp     140h+var_4[sp].l, r6
  FFF7A02D  3AE900            beq.w   loc_FFF7A116  ; XREF OUT: 0xFFF7A116:loc_FFF7A116
loc_FFF7A030:
  ; XREF IN: 0xFFF7A028(Code_Near_Jump)
  FFF7A030  710144            add     #140h+var_FC, sp, r1
  FFF7A033  754338            mov.l   #38h, r3 ; '8'
  FFF7A036  6602              mov.l   #0, r2
  FFF7A038  7F88              sstr.b
  FFF7A03A  6603              mov.l   #0, r3
  FFF7A03C  EF32              mov.l   r3, r2
  FFF7A03E  710134            add     #140h+var_10C, sp, r1
  FFF7A041  710444            add     #140h+var_FC, sp, r4
  FFF7A044  055AEAFF          bsr.a   sub_FFF78A9E  ; XREF OUT: 0xFFF78A9E:sub_FFF78A9E
  FFF7A048  711B00            add     #0, r1, r11
  FFF7A04B  2805              bge.b   loc_FFF7A050  ; XREF OUT: 0xFFF7A050:loc_FFF7A050
  FFF7A04D  384F01            bra.w   loc_FFF7A19C  ; XREF OUT: 0xFFF7A19C:loc_FFF7A19C
loc_FFF7A050:
  ; XREF IN: 0xFFF7A04B(Code_Near_Jump)
  FFF7A050  6605              mov.l   #0, r5
  FFF7A052  72089000          add     #140h+var_B0, sp, r8
  FFF7A056  A305              mov.l   r5, 140h+var_110[sp]
  FFF7A058  A28D              mov.l   r5, 140h+var_114[sp]
  FFF7A05A  E70802            mov.l   r8, 140h+var_138[sp]
  FFF7A05D  3D0614            mov.w   #14h, 140h+var_134[sp]
  FFF7A060  2E71              bra.b   loc_FFF7A0D1  ; XREF OUT: 0xFFF7A0D1:loc_FFF7A0D1
loc_FFF7A062:
  ; XREF IN: 0xFFF7A0DC(Code_Near_Jump)
  FFF7A062  B385              movu.b  140h+var_132[sp], r5
  FFF7A064  6135              cmp     #3, r5
  FFF7A066  204A              beq.b   loc_FFF7A0B0  ; XREF OUT: 0xFFF7A0B0:loc_FFF7A0B0
  FFF7A068  6125              cmp     #2, r5
  FFF7A06A  215C              bne.b   loc_FFF7A0C6  ; XREF OUT: 0xFFF7A0C6:loc_FFF7A0C6
  FFF7A06C  06850901          cmp     140h+var_13C[sp].l, r9
  FFF7A070  2156              bne.b   loc_FFF7A0C6  ; XREF OUT: 0xFFF7A0C6:loc_FFF7A0C6
  FFF7A072  068406            cmp     [sp].l, r6
  FFF7A075  2151              bne.b   loc_FFF7A0C6  ; XREF OUT: 0xFFF7A0C6:loc_FFF7A0C6
  FFF7A077  EF81              mov.l   r8, r1
  FFF7A079  6602              mov.l   #0, r2
  FFF7A07B  FB36FF            mov.l   #-1, r3
  FFF7A07E  7F80              suntil.b
  FFF7A080  FB96FE            mov.l   #-2, r9
  FFF7A083  4339              sub     r3, r9
  FFF7A085  439A              sub     r9, r10
  FFF7A087  71A6FF            add     #-1, r10, r6
  FFF7A08A  260D              bpz.b   loc_FFF7A097  ; XREF OUT: 0xFFF7A097:loc_FFF7A097
  FFF7A08C  EFB1              mov.l   r11, r1
  FFF7A08E  6602              mov.l   #0, r2
  FFF7A090  055BF2FF          bsr.a   sub_FFF792EB  ; XREF OUT: 0xFFF792EB:sub_FFF792EB
  FFF7A094  38F500            bra.w   loc_FFF7A189  ; XREF OUT: 0xFFF7A189:loc_FFF7A189
loc_FFF7A097:
  ; XREF IN: 0xFFF7A08A(Code_Near_Jump)
  FFF7A097  ED0D49            mov.l   140h+var_1C[sp], r13
  FFF7A09A  EF82              mov.l   r8, r2
  FFF7A09C  FF21D6            add     r13, r6, r1
  FFF7A09F  FB36FF            mov.l   #-1, r3
  FFF7A0A2  EF6A              mov.l   r6, r10
  FFF7A0A4  7F87              smovu
  FFF7A0A6  ED0E4B            mov.l   140h+var_14[sp], r14
  FFF7A0A9  4B96              add     r9, r6
  FFF7A0AB  FE06DE            mov.b   r14, [r6, r13]
  FFF7A0AE  2E30              bra.b   loc_FFF7A0DE  ; XREF OUT: 0xFFF7A0DE:loc_FFF7A0DE
loc_FFF7A0B0:
  ; XREF IN: 0xFFF7A066(Code_Near_Jump)
  FFF7A0B0  A80D              mov.l   140h+var_13C[sp], r5
  FFF7A0B2  6105              cmp     #0, r5
  FFF7A0B4  2112              bne.b   loc_FFF7A0C6  ; XREF OUT: 0xFFF7A0C6:loc_FFF7A0C6
  FFF7A0B6  71017C            add     #140h+var_C4, sp, r1
  FFF7A0B9  72029000          add     #140h+var_B0, sp, r2
  FFF7A0BD  FB36FF            mov.l   #-1, r3
  FFF7A0C0  7F87              smovu
  FFF7A0C2  71087C            add     #140h+var_C4, sp, r8
  FFF7A0C5  0D                bra.s   loc_FFF7A0CA  ; XREF OUT: 0xFFF7A0CA:loc_FFF7A0CA
loc_FFF7A0C6:
  ; XREF IN: 0xFFF7A06A(Code_Near_Jump), 0xFFF7A070(Code_Near_Jump), 0xFFF7A075(Code_Near_Jump), 0xFFF7A0B4(Code_Near_Jump)
  FFF7A0C6  72089000          add     #140h+var_B0, sp, r8
loc_FFF7A0CA:
  ; XREF IN: 0xFFF7A0C5(Code_Near_Jump)
  FFF7A0CA  3D0614            mov.w   #14h, 140h+var_134[sp]
  FFF7A0CD  E5000C0B          mov.l   140h+var_110[sp], 140h+var_114[sp]
loc_FFF7A0D1:
  ; XREF IN: 0xFFF7A060(Code_Near_Jump)
  FFF7A0D1  EFB1              mov.l   r11, r1
  FFF7A0D3  EF02              mov.l   sp, r2
  FFF7A0D5  054DF2FF          bsr.a   sub_FFF79322  ; XREF OUT: 0xFFF79322:sub_FFF79322
  FFF7A0D9  711700            add     #0, r1, r7
  FFF7A0DC  2A86              bgt.b   loc_FFF7A062  ; XREF OUT: 0xFFF7A062:loc_FFF7A062
loc_FFF7A0DE:
  ; XREF IN: 0xFFF7A0AE(Code_Near_Jump)
  FFF7A0DE  EFB1              mov.l   r11, r1
  FFF7A0E0  6602              mov.l   #0, r2
  FFF7A0E2  0509F2FF          bsr.a   sub_FFF792EB  ; XREF OUT: 0xFFF792EB:sub_FFF792EB
  FFF7A0E6  6107              cmp     #0, r7
  FFF7A0E8  2805              bge.b   loc_FFF7A0ED  ; XREF OUT: 0xFFF7A0ED:loc_FFF7A0ED
  FFF7A0EA  38AD00            bra.w   loc_FFF7A197  ; XREF OUT: 0xFFF7A197:loc_FFF7A197
loc_FFF7A0ED:
  ; XREF IN: 0xFFF7A0E8(Code_Near_Jump)
  FFF7A0ED  6107              cmp     #0, r7
  FFF7A0EF  3AA100            beq.w   loc_FFF7A190  ; XREF OUT: 0xFFF7A190:loc_FFF7A190
  FFF7A0F2  EFC5              mov.l   r12, r5
  FFF7A0F4  710436            add     #140h+var_10A, sp, r4
  FFF7A0F7  6335              mul     #3, r5
  FFF7A0F9  4B54              add     r5, r4
  FFF7A0FB  FB3215FAF9FF      mov.l   #unk_FFF9FA15, r3  ; XREF OUT: 0xFFF9FA15:unk_FFF9FA15
  FFF7A101  E034              mov.l   [r3], [r4]
  FFF7A103  ED0E4D            mov.l   140h+var_C[sp], r14
  FFF7A106  ED094E            mov.l   140h+var_8[sp], r9
  FFF7A109  ED064F            mov.l   140h+var_4[sp], r6
  FFF7A10C  621C              add     #1, r12
  FFF7A10E  601E              sub     #1, r14
  FFF7A110  E70E4D            mov.l   r14, 140h+var_C[sp]
  FFF7A113  3BF9FE            bne.w   loc_FFF7A00C  ; XREF OUT: 0xFFF7A00C:loc_FFF7A00C
loc_FFF7A116:
  ; XREF IN: 0xFFF7A02D(Code_Near_Jump)
  FFF7A116  614C              cmp     #4, r12
  FFF7A118  2878              bge.b   loc_FFF7A190  ; XREF OUT: 0xFFF7A190:loc_FFF7A190
  FFF7A11A  7202A400          add     #140h+var_9C, sp, r2
  FFF7A11E  EF61              mov.l   r6, r1
  FFF7A120  0564F5FF          bsr.a   sub_FFF79684  ; XREF OUT: 0xFFF79684:sub_FFF79684
  FFF7A124  711700            add     #0, r1, r7
  FFF7A127  2970              blt.b   loc_FFF7A197  ; XREF OUT: 0xFFF7A197:loc_FFF7A197
  FFF7A129  7201C000          add     #140h+var_80, sp, r1
  FFF7A12D  6602              mov.l   #0, r2
  FFF7A12F  FB36FF            mov.l   #-1, r3
  FFF7A132  7F80              suntil.b
  FFF7A134  ED0F4A            mov.l   140h+var_18[sp], r15
  FFF7A137  FB66FE            mov.l   #-2, r6
  FFF7A13A  4336              sub     r3, r6
  FFF7A13C  47FA              cmp     r15, r10
  FFF7A13E  1B                bne.s   loc_FFF7A141  ; XREF OUT: 0xFFF7A141:loc_FFF7A141
  FFF7A13F  601A              sub     #1, r10
loc_FFF7A141:
  ; XREF IN: 0xFFF7A13E(Code_Near_Jump)
  FFF7A141  FF076A            sub     r6, r10, r7
  FFF7A144  2745              bn.b    loc_FFF7A189  ; XREF OUT: 0xFFF7A189:loc_FFF7A189
  FFF7A146  ED0849            mov.l   140h+var_1C[sp], r8
  FFF7A149  FF03AF            sub     r10, r15, r3
  FFF7A14C  FF2486            add     r8, r6, r4
  FFF7A14F  FF258A            add     r8, r10, r5
  FFF7A152  4754              cmp     r5, r4
  FFF7A154  2A0A              bgt.b   loc_FFF7A15E  ; XREF OUT: 0xFFF7A15E:loc_FFF7A15E
  FFF7A156  EF41              mov.l   r4, r1
  FFF7A158  EF52              mov.l   r5, r2
  FFF7A15A  7F8F              smovf
  FFF7A15C  2E0E              bra.b   loc_FFF7A16A  ; XREF OUT: 0xFFF7A16A:loc_FFF7A16A
loc_FFF7A15E:
  ; XREF IN: 0xFFF7A154(Code_Near_Jump)
  FFF7A15E  FF2143            add     r4, r3, r1
  FFF7A161  FF2253            add     r5, r3, r2
  FFF7A164  6011              sub     #1, r1
  FFF7A166  6012              sub     #1, r2
  FFF7A168  7F8B              smovb
loc_FFF7A16A:
  ; XREF IN: 0xFFF7A15C(Code_Near_Jump)
  FFF7A16A  EF63              mov.l   r6, r3
  FFF7A16C  ED0649            mov.l   140h+var_1C[sp], r6
  FFF7A16F  7202C000          add     #140h+var_80, sp, r2
  FFF7A173  EF61              mov.l   r6, r1
  FFF7A175  7F8F              smovf
  FFF7A177  ED0F4A            mov.l   140h+var_18[sp], r15
  FFF7A17A  6016              sub     #1, r6
  FFF7A17C  437F              sub     r7, r15
  FFF7A17E  6601              mov.l   #0, r1
  FFF7A180  FE0F61            mov.b   r1, [r15, r6]
  FFF7A183  E70F4A            mov.l   r15, 140h+var_18[sp]
  FFF7A186  3F6D58            rtsd    #160h, r6-r13
loc_FFF7A189:
  ; XREF IN: 0xFFF7A094(Code_Near_Jump), 0xFFF7A144(Code_Near_Jump)
  FFF7A189  FB1AF4B9          mov.l   #-460Ch, r1
  FFF7A18D  3F6D58            rtsd    #160h, r6-r13
loc_FFF7A190:
  ; XREF IN: 0xFFF7A0EF(Code_Near_Jump), 0xFFF7A118(Code_Near_Jump)
  FFF7A190  FB1AF3B9          mov.l   #-460Dh, r1
  FFF7A194  3F6D58            rtsd    #160h, r6-r13
loc_FFF7A197:
  ; XREF IN: 0xFFF79FEE(Code_Near_Jump), 0xFFF7A01B(Code_Near_Jump), 0xFFF7A0EA(Code_Near_Jump), 0xFFF7A127(Code_Near_Jump)
  FFF7A197  EF71              mov.l   r7, r1
  FFF7A199  3F6D58            rtsd    #160h, r6-r13
loc_FFF7A19C:
  ; XREF IN: 0xFFF7A04D(Code_Near_Jump)
  FFF7A19C  EFB1              mov.l   r11, r1
  FFF7A19E  3F6D58            rtsd    #160h, r6-r13
