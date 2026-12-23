; ============================================================================
; Function: sub_FFFFC3CB
; Address:  0xFFFFC3CB - 0xFFFFC575 (size=426 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFC80D (sub_FFFFC7EC) [Code_Near_Call]
; Callees (8):
;   -> 0xFFFFC1AF (sub_FFFFC1AF) [Code_Near_Call]
;   -> 0xFFFFC2F7 (sub_FFFFC2F7) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFFFC39D (sub_FFFFC39D) [Code_Near_Call]
;   -> 0xFFFFC3B9 (sub_FFFFC3B9) [Code_Near_Call]
;   -> 0xFFFFC17D (sub_FFFFC17D) [Code_Near_Call]
;   -> 0x000000F0 (unknown) [Code_Near_Call]
;   -> 0x0000021B (unknown) [Code_Near_Call]
; ============================================================================

sub_FFFFC3CB:
  ; XREF IN: 0xFFFFC80D(Code_Near_Call)
  FFFFC3CB  6E6C              pushm   r6-r12
  FFFFC3CD  7100C8            add     #-38h, sp, sp
  FFFFC3D0  6606              mov.l   #0, r6
  FFFFC3D2  FBAEFFFF00        mov.l   #byte_FFFF, r10  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFFFC3D7  FB9280020000      mov.l   #byte_280, r9  ; XREF OUT: 0x00000280:byte_280
  FFFFC3DD  E70A06            mov.l   r10, 38h+var_20[sp]
  FFFFC3E0  E70A07            mov.l   r10, 38h+var_1C[sp]
  FFFFC3E3  C70620            mov.b   r6, 38h+var_18[sp]
  FFFFC3E6  8306              mov.b   r6, 38h+var_2C[sp]
  FFFFC3E8  EF6B              mov.l   r6, r11
  FFFFC3EA  C70628            mov.b   r6, 38h+var_10[sp]
  FFFFC3ED  E7090B            mov.l   r9, 38h+var_C[sp]
  FFFFC3F0  EF6C              mov.l   r6, r12
  FFFFC3F2  C70630            mov.b   r6, 38h+var_8[sp]
  FFFFC3F5  A10A              mov.l   r2, 38h+var_24[sp]
  FFFFC3F7  EF18              mov.l   r1, r8
  FFFFC3F9  A101              mov.l   r1, 38h+var_28[sp]
  FFFFC3FB  6617              mov.l   #1, r7
loc_FFFFC3FD:
  ; XREF IN: 0xFFFFC42C(Code_Near_Jump), 0xFFFFC432(Code_Near_Jump), 0xFFFFC47D(Code_Near_Jump), 0xFFFFC494(Code_Near_Jump), 0xFFFFC4E2(Code_Near_Jump), 0xFFFFC4EA(Code_Near_Jump)
  FFFFC3FD  617C              cmp     #7, r12
  FFFFC3FF  2905              blt.b   loc_FFFFC404  ; XREF OUT: 0xFFFFC404:loc_FFFFC404
  FFFFC401  38EC00            bra.w   loc_FFFFC4ED  ; XREF OUT: 0xFFFFC4ED:loc_FFFFC4ED
loc_FFFFC404:
  ; XREF IN: 0xFFFFC3FF(Code_Near_Jump)
  FFFFC404  710108            add     #38h+var_30, sp, r1
  FFFFC407  39A8FD            bsr.w   sub_FFFFC1AF  ; XREF OUT: 0xFFFFC1AF:sub_FFFFC1AF
  FFFFC40A  6101              cmp     #0, r1
  FFFFC40C  3BE100            bne.w   loc_FFFFC4ED  ; XREF OUT: 0xFFFFC4ED:loc_FFFFC4ED
  FFFFC40F  6106              cmp     #0, r6
  FFFFC411  201D              beq.b   loc_FFFFC42E  ; XREF OUT: 0xFFFFC42E:loc_FFFFC42E
  FFFFC413  6116              cmp     #1, r6
  FFFFC415  2024              beq.b   loc_FFFFC439  ; XREF OUT: 0xFFFFC439:loc_FFFFC439
  FFFFC417  6126              cmp     #2, r6
  FFFFC419  202C              beq.b   loc_FFFFC445  ; XREF OUT: 0xFFFFC445:loc_FFFFC445
  FFFFC41B  6136              cmp     #3, r6
  FFFFC41D  2051              beq.b   loc_FFFFC46E  ; XREF OUT: 0xFFFFC46E:loc_FFFFC46E
  FFFFC41F  6146              cmp     #4, r6
  FFFFC421  207B              beq.b   loc_FFFFC49C  ; XREF OUT: 0xFFFFC49C:loc_FFFFC49C
  FFFFC423  6156              cmp     #5, r6
  FFFFC425  207D              beq.b   loc_FFFFC4A2  ; XREF OUT: 0xFFFFC4A2:loc_FFFFC4A2
  FFFFC427  6166              cmp     #6, r6
  FFFFC429  3A9D00            beq.w   loc_FFFFC4C6  ; XREF OUT: 0xFFFFC4C6:loc_FFFFC4C6
  FFFFC42C  2ED1              bra.b   loc_FFFFC3FD  ; XREF OUT: 0xFFFFC3FD:loc_FFFFC3FD
loc_FFFFC42E:
  ; XREF IN: 0xFFFFC411(Code_Near_Jump)
  FFFFC42E  B205              movu.b  38h+var_30[sp], r5
  FFFFC430  6105              cmp     #0, r5
  FFFFC432  21CB              bne.b   loc_FFFFC3FD  ; XREF OUT: 0xFFFFC3FD:loc_FFFFC3FD
  FFFFC434  6601              mov.l   #0, r1
  FFFFC436  388B00            bra.w   loc_FFFFC4C1  ; XREF OUT: 0xFFFFC4C1:loc_FFFFC4C1
loc_FFFFC439:
  ; XREF IN: 0xFFFFC415(Code_Near_Jump)
  FFFFC439  C10808            mov.b   38h+var_30[sp], [r8]
  FFFFC43C  590E08            movu.b  38h+var_30[sp], r14
  FFFFC43F  7E0E              not     r14
  FFFFC441  5BE1              movu.b  r14, r1
  FFFFC443  2E7E              bra.b   loc_FFFFC4C1  ; XREF OUT: 0xFFFFC4C1:loc_FFFFC4C1
loc_FFFFC445:
  ; XREF IN: 0xFFFFC419(Code_Near_Jump)
  FFFFC445  C500080C          mov.b   38h+var_30[sp], 38h+var_2C[sp]
  FFFFC449  5885              movu.b  [r8], r5
  FFFFC44B  ED0E05            mov.l   38h+var_24[sp], r14
  FFFFC44E  FC35050C          xor     38h+var_2C[sp], r5
  FFFFC452  71010C            add     #38h+var_2C, sp, r1
  FFFFC455  C385              mov.b   r5, [r8]
  FFFFC457  F8E45D            mov.b   #5Dh, [r14] ; ']'
  FFFFC45A  399DFE            bsr.w   sub_FFFFC2F7  ; XREF OUT: 0xFFFFC2F7:sub_FFFFC2F7
  FFFFC45D  61A1              cmp     #0Ah, r1
  FFFFC45F  202F              beq.b   loc_FFFFC48E  ; XREF OUT: 0xFFFFC48E:loc_FFFFC48E
  FFFFC461  7541AA            mov.l   #-56h, r1
  FFFFC464  660B              mov.l   #0, r11
  FFFFC466  391AFE            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC469  C70B28            mov.b   r11, 38h+var_10[sp]
  FFFFC46C  2E6D              bra.b   loc_FFFFC4D9  ; XREF OUT: 0xFFFFC4D9:loc_FFFFC4D9
loc_FFFFC46E:
  ; XREF IN: 0xFFFFC41D(Code_Near_Jump)
  FFFFC46E  590E08            movu.b  38h+var_30[sp], r14
  FFFFC471  FE0B0E            mov.b   r14, [r11, sp]
  FFFFC474  621B              add     #1, r11
  FFFFC476  C70B28            mov.b   r11, 38h+var_10[sp]
  FFFFC479  5BBB              movu.b  r11, r11
  FFFFC47B  618B              cmp     #8, r11
  FFFFC47D  2980              blt.b   loc_FFFFC3FD  ; XREF OUT: 0xFFFFC3FD:loc_FFFFC3FD
  FFFFC47F  EF01              mov.l   sp, r1
  FFFFC481  391CFF            bsr.w   sub_FFFFC39D  ; XREF OUT: 0xFFFFC39D:sub_FFFFC39D
  FFFFC484  6101              cmp     #0, r1
  FFFFC486  2011              beq.b   loc_FFFFC497  ; XREF OUT: 0xFFFFC497:loc_FFFFC497
  FFFFC488  B305              movu.b  38h+var_2C[sp], r5
  FFFFC48A  755563            cmp     #63h, r5 ; 'c'
  FFFFC48D  12                beq.s   loc_FFFFC497  ; XREF OUT: 0xFFFFC497:loc_FFFFC497
loc_FFFFC48E:
  ; XREF IN: 0xFFFFC45F(Code_Near_Jump)
  FFFFC48E  7541FF            mov.l   #-1, r1
  FFFFC491  39EFFD            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC494  3869FF            bra.w   loc_FFFFC3FD  ; XREF OUT: 0xFFFFC3FD:loc_FFFFC3FD
loc_FFFFC497:
  ; XREF IN: 0xFFFFC486(Code_Near_Jump), 0xFFFFC48D(Code_Near_Jump)
  FFFFC497  7541AA            mov.l   #-56h, r1
  FFFFC49A  2E27              bra.b   loc_FFFFC4C1  ; XREF OUT: 0xFFFFC4C1:loc_FFFFC4C1
loc_FFFFC49C:
  ; XREF IN: 0xFFFFC421(Code_Near_Jump)
  FFFFC49C  C5000820          mov.b   38h+var_30[sp], 38h+var_18[sp]
  FFFFC4A0  2E39              bra.b   loc_FFFFC4D9  ; XREF OUT: 0xFFFFC4D9:loc_FFFFC4D9
loc_FFFFC4A2:
  ; XREF IN: 0xFFFFC425(Code_Near_Jump)
  FFFFC4A2  590120            movu.b  38h+var_18[sp], r1
  FFFFC4A5  590E08            movu.b  38h+var_30[sp], r14
  FFFFC4A8  FDC814            shll    #8, r1, r4
  FFFFC4AB  4B94              add     r9, r4
  FFFFC4AD  4BE4              add     r14, r4
  FFFFC4AF  6014              sub     #1, r4
  FFFFC4B1  C70E34            mov.b   r14, 38h+var_4[sp]
  FFFFC4B4  A18C              mov.l   r4, 38h+var_1C[sp]
  FFFFC4B6  39CAFD            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC4B9  590134            movu.b  38h+var_4[sp], r1
  FFFFC4BC  EF9A              mov.l   r9, r10
  FFFFC4BE  E70906            mov.l   r9, 38h+var_20[sp]
loc_FFFFC4C1:
  ; XREF IN: 0xFFFFC436(Code_Near_Jump), 0xFFFFC443(Code_Near_Jump), 0xFFFFC49A(Code_Near_Jump)
  FFFFC4C1  39BFFD            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC4C4  2E15              bra.b   loc_FFFFC4D9  ; XREF OUT: 0xFFFFC4D9:loc_FFFFC4D9
loc_FFFFC4C6:
  ; XREF IN: 0xFFFFC429(Code_Near_Jump)
  FFFFC4C6  A90B              mov.l   38h+var_24[sp], r3
  FFFFC4C8  B201              movu.b  38h+var_30[sp], r1
  FFFFC4CA  EF82              mov.l   r8, r2
  FFFFC4CC  39EDFE            bsr.w   sub_FFFFC3B9  ; XREF OUT: 0xFFFFC3B9:sub_FFFFC3B9
  FFFFC4CF  C3A1              mov.b   r1, [r10]
  FFFFC4D1  06850A07          cmp     38h+var_1C[sp].l, r10
  FFFFC4D5  2310              bltu.b  loc_FFFFC4E5  ; XREF OUT: 0xFFFFC4E5:loc_FFFFC4E5
  FFFFC4D7  6607              mov.l   #0, r7
loc_FFFFC4D9:
  ; XREF IN: 0xFFFFC46C(Code_Near_Jump), 0xFFFFC4A0(Code_Near_Jump), 0xFFFFC4C4(Code_Near_Jump)
  FFFFC4D9  621C              add     #1, r12
  FFFFC4DB  C70C30            mov.b   r12, 38h+var_8[sp]
  FFFFC4DE  5BCC              movu.b  r12, r12
  FFFFC4E0  EFC6              mov.l   r12, r6
  FFFFC4E2  381BFF            bra.w   loc_FFFFC3FD  ; XREF OUT: 0xFFFFC3FD:loc_FFFFC3FD
loc_FFFFC4E5:
  ; XREF IN: 0xFFFFC4D5(Code_Near_Jump)
  FFFFC4E5  621A              add     #1, r10
  FFFFC4E7  E70A06            mov.l   r10, 38h+var_20[sp]
  FFFFC4EA  3813FF            bra.w   loc_FFFFC3FD  ; XREF OUT: 0xFFFFC3FD:loc_FFFFC3FD
loc_FFFFC4ED:
  ; XREF IN: 0xFFFFC401(Code_Near_Jump), 0xFFFFC40C(Code_Near_Jump)
  FFFFC4ED  6107              cmp     #0, r7
  FFFFC4EF  3B8100            bne.w   loc_FFFFC570  ; XREF OUT: 0xFFFFC570:loc_FFFFC570
  FFFFC4F2  FB3254E3FFFF      mov.l   #byte_FFFFE354, r3  ; XREF OUT: 0xFFFFE354:byte_FFFFE354
  FFFFC4F8  FB52D4E0FFFF      mov.l   #sub_FFFFE0D4, r5  ; XREF OUT: 0xFFFFE0D4:sub_FFFFE0D4
  FFFFC4FE  4353              sub     r5, r3
  FFFFC500  FB22D4E0FFFF      mov.l   #sub_FFFFE0D4, r2  ; XREF OUT: 0xFFFFE0D4:sub_FFFFE0D4
  FFFFC506  FB1200000000      mov.l   #byte_0, r1  ; XREF OUT: 0x00000000:byte_0
  FFFFC50C  3971FC            bsr.w   sub_FFFFC17D  ; XREF OUT: 0xFFFFC17D:sub_FFFFC17D
  FFFFC50F  ED0F0B            mov.l   38h+var_C[sp], r15
  FFFFC512  7543F0            mov.l   #-10h, r3
  FFFFC515  FB2244C0FFFF      mov.l   #unk_FFFFC044, r2  ; XREF OUT: 0xFFFFC044:unk_FFFFC044
  FFFFC51B  72F10005          add     #500h, r15, r1
  FFFFC51F  395EFC            bsr.w   sub_FFFFC17D  ; XREF OUT: 0xFFFFC17D:sub_FFFFC17D
  FFFFC522  05CE3B00          bsr.a   byte_F0  ; XREF OUT: 0x000000F0:byte_F0
  FFFFC526  EF17              mov.l   r1, r7
  FFFFC528  C70124            mov.b   r1, 38h+var_14[sp]
  FFFFC52B  6101              cmp     #0, r1
  FFFFC52D  2143              bne.b   loc_FFFFC570  ; XREF OUT: 0xFFFFC570:loc_FFFFC570
  FFFFC52F  6601              mov.l   #0, r1
  FFFFC531  05EA3C00          bsr.a   byte_21B  ; XREF OUT: 0x0000021B:byte_21B
  FFFFC535  6101              cmp     #0, r1
  FFFFC537  19                bne.s   loc_FFFFC540  ; XREF OUT: 0xFFFFC540:loc_FFFFC540
  FFFFC538  7541AA            mov.l   #-56h, r1
  FFFFC53B  3945FD            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC53E  2E32              bra.b   loc_FFFFC570  ; XREF OUT: 0xFFFFC570:loc_FFFFC570
loc_FFFFC540:
  ; XREF IN: 0xFFFFC537(Code_Near_Jump)
  FFFFC540  7541FF            mov.l   #-1, r1
  FFFFC543  393DFD            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC546  FB4E03C008        mov.l   #byte_8C003, r4  ; XREF OUT: 0x0008C003:byte_8C003
loc_FFFFC54B:
  ; XREF IN: 0xFFFFC551(Code_Near_Jump)
  FFFFC54B  F54440            btst    #4, 40h[r4].b
  FFFFC54E  FCDB52            scgeu.l r5
  FFFFC551  21FA              bne.b   loc_FFFFC54B  ; XREF OUT: 0xFFFFC54B:loc_FFFFC54B
  FFFFC553  7FB8              clrpsw  i
loc_FFFFC555:
  ; XREF IN: 0xFFFFC55A(Code_Near_Jump)
  FFFFC555  FD6A05            mvfc    psw, r5
  FFFFC558  7D05              btst    #10h, r5
  FFFFC55A  21FB              bne.b   loc_FFFFC555  ; XREF OUT: 0xFFFFC555:loc_FFFFC555
  FFFFC55C  FB5E288008        mov.l   #WDT_TCSR_WINA, r5  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  FFFFC561  F859FFA5          mov.w   #-5A01h, [r5]
  FFFFC565  F859FE5A          mov.w   #5AFEh, [r5]
  FFFFC569  F959015F5A        mov.w   #5A5Fh, 2[r5]
loc_FFFFC56E:
  ; XREF IN: 0xFFFFC56E(Code_Near_Jump)
  FFFFC56E  2E00              bra.b   loc_FFFFC56E  ; XREF OUT: 0xFFFFC56E:loc_FFFFC56E
loc_FFFFC570:
  ; XREF IN: 0xFFFFC4EF(Code_Near_Jump), 0xFFFFC52D(Code_Near_Jump), 0xFFFFC53E(Code_Near_Jump)
  FFFFC570  EF71              mov.l   r7, r1
  FFFFC572  3F6C15            rtsd    #54h, r6-r12
