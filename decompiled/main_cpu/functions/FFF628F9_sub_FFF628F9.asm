; ============================================================================
; Function: sub_FFF628F9
; Address:  0xFFF628F9 - 0xFFF62B00 (size=519 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF647CE (sub_FFF64771) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF628AD (sub_FFF628AD) [Code_Near_Call]
;   -> 0xFFF6438C (sub_FFF6438C) [Code_Near_Call]
;   -> 0xFFF6462B (sub_FFF6462B) [Code_Near_Call]
;   -> 0xFFF62870 (sub_FFF62870) [Code_Near_Call]
;   -> 0xFFF628B7 (sub_FFF628B7) [Code_Near_Call]
; ============================================================================

sub_FFF628F9:
  ; XREF IN: 0xFFF647CE(Code_Near_Call)
  FFF628F9  6E6D              pushm   r6-r13
  FFF628FB  7100EC            add     #-14h, sp, sp
  FFF628FE  A00A              mov.l   r2, 14h+var_10[sp]
  FFF62900  EF19              mov.l   r1, r9
  FFF62902  FB12BF180100      mov.l   #byte_118BF, r1  ; XREF OUT: 0x000118BF:byte_118BF
  FFF62908  75435E            mov.l   #5Eh, r3 ; '^'
  FFF6290B  6602              mov.l   #0, r2
  FFF6290D  7F88              sstr.b
  FFF6290F  FBC2EB180100      mov.l   #byte_118EB, r12  ; XREF OUT: 0x000118EB:byte_118EB
  FFF62915  FBA254180100      mov.l   #byte_11854, r10  ; XREF OUT: 0x00011854:byte_11854
  FFF6291B  FB66FF            mov.l   #-1, r6
  FFF6291E  EFC1              mov.l   r12, r1
  FFF62920  EFA2              mov.l   r10, r2
  FFF62922  EF63              mov.l   r6, r3
  FFF62924  7F87              smovu
  FFF62926  EFA1              mov.l   r10, r1
  FFF62928  6602              mov.l   #0, r2
  FFF6292A  EF63              mov.l   r6, r3
  FFF6292C  7F80              suntil.b
  FFF6292E  FB76FE            mov.l   #-2, r7
  FFF62931  FF0537            sub     r3, r7, r5
  FFF62934  75445C            mov.l   #5Ch, r4 ; '\'
  FFF62937  FE05C4            mov.b   r4, [r5, r12]
  FFF6293A  EFA1              mov.l   r10, r1
  FFF6293C  6602              mov.l   #0, r2
  FFF6293E  EF63              mov.l   r6, r3
  FFF62940  7F80              suntil.b
  FFF62942  FB82BF180100      mov.l   #byte_118BF, r8  ; XREF OUT: 0x000118BF:byte_118BF
  FFF62948  FB62EC180000      mov.l   #byte_18EC, r6  ; XREF OUT: 0x000018EC:byte_18EC
  FFF6294E  E76802            mov.l   r8, 8[r6]
  FFF62951  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62957  EC65              mov.l   [r6], r5
  FFF62959  4337              sub     r3, r7
  FFF6295B  71CD01            add     #1, r12, r13
  FFF6295E  6604              mov.l   #0, r4
  FFF62960  FE07D4            mov.b   r4, [r7, r13]
  FFF62963  A085              mov.l   r5, 14h+var_C[sp]
  FFF62965  6105              cmp     #0, r5
  FFF62967  3A7E01            beq.w   loc_FFF62AE5  ; XREF OUT: 0xFFF62AE5:loc_FFF62AE5
  FFF6296A  F90203EC180000    mov.l   #byte_18EC, 14h+var_8[sp]  ; XREF OUT: 0x000018EC:byte_18EC
  FFF62971  FB72D5180100      mov.l   #byte_118D5, r7  ; XREF OUT: 0x000118D5:byte_118D5
  FFF62977  A100              mov.l   sp, 14h+var_4[sp]
loc_FFF62979:
  ; XREF IN: 0xFFF629F1(Code_Near_Jump), 0xFFF629F6(Code_Near_Jump), 0xFFF62A50(Code_Near_Jump), 0xFFF62A67(Code_Near_Jump), 0xFFF62AC1(Code_Near_Jump)
  FFF62979  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF6297F  EC65              mov.l   [r6], r5
  FFF62981  6015              sub     #1, r5
  FFF62983  E365              mov.l   r5, [r6]
  FFF62985  6105              cmp     #0, r5
  FFF62987  2805              bge.b   loc_FFF6298C  ; XREF OUT: 0xFFF6298C:loc_FFF6298C
  FFF62989  386901            bra.w   loc_FFF62AF2  ; XREF OUT: 0xFFF62AF2:loc_FFF62AF2
loc_FFF6298C:
  ; XREF IN: 0xFFF62987(Code_Near_Jump)
  FFF6298C  FBB21C78F8FF      mov.l   #unk_FFF8781C, r11  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF62992  EDB40E            mov.l   38h[r11], r4
  FFF62995  6C35              shll    #3, r5
  FFF62997  4B54              add     r5, r4
  FFF62999  FB62EC180000      mov.l   #byte_18EC, r6  ; XREF OUT: 0x000018EC:byte_18EC
  FFF6299F  E4460B            mov.l   [r4], 2Ch[r6]
  FFF629A2  A88A              mov.l   14h+var_8[sp], r2
  FFF629A4  3D6615            mov.w   #15h, 0Ch[r6]
  FFF629A7  EF91              mov.l   r9, r1
  FFF629A9  3904FF            bsr.w   sub_FFF628AD  ; XREF OUT: 0xFFF628AD:sub_FFF628AD
  FFF629AC  6101              cmp     #0, r1
  FFF629AE  3B4401            bne.w   loc_FFF62AF2  ; XREF OUT: 0xFFF62AF2:loc_FFF62AF2
  FFF629B1  FB12EC180000      mov.l   #byte_18EC, r1  ; XREF OUT: 0x000018EC:byte_18EC
  FFF629B7  B395              movu.b  0Eh[r1], r5
  FFF629B9  B31E              movu.b  0Dh[r1], r6
  FFF629BB  6135              cmp     #3, r5
  FFF629BD  3BA800            bne.w   loc_FFF62A65  ; XREF OUT: 0xFFF62A65:loc_FFF62A65
  FFF629C0  EF71              mov.l   r7, r1
  FFF629C2  EF82              mov.l   r8, r2
  FFF629C4  EF63              mov.l   r6, r3
  FFF629C6  7F8F              smovf
  FFF629C8  FBF2EC180000      mov.l   #byte_18EC, r15  ; XREF OUT: 0x000018EC:byte_18EC
  FFF629CE  E5FF0C0B          mov.l   30h[r15], 2Ch[r15]
  FFF629D2  6605              mov.l   #0, r5
  FFF629D4  A88A              mov.l   14h+var_8[sp], r2
  FFF629D6  FE0675            mov.b   r5, [r6, r7]
  FFF629D9  F9F50615          mov.w   #15h, 0Ch[r15]
  FFF629DD  EF91              mov.l   r9, r1
  FFF629DF  39CEFE            bsr.w   sub_FFF628AD  ; XREF OUT: 0xFFF628AD:sub_FFF628AD
  FFF629E2  6101              cmp     #0, r1
  FFF629E4  3B0E01            bne.w   loc_FFF62AF2  ; XREF OUT: 0xFFF62AF2:loc_FFF62AF2
  FFF629E7  FB42EC180000      mov.l   #byte_18EC, r4  ; XREF OUT: 0x000018EC:byte_18EC
  FFF629ED  B3C5              movu.b  0Eh[r4], r5
  FFF629EF  6115              cmp     #1, r5
  FFF629F1  2188              bne.b   loc_FFF62979  ; XREF OUT: 0xFFF62979:loc_FFF62979
  FFF629F3  755614            cmp     #14h, r6
  FFF629F6  2883              bge.b   loc_FFF62979  ; XREF OUT: 0xFFF62979:loc_FFF62979
  FFF629F8  FB66FF            mov.l   #-1, r6
  FFF629FB  EFA1              mov.l   r10, r1
  FFF629FD  6602              mov.l   #0, r2
  FFF629FF  EF63              mov.l   r6, r3
  FFF62A01  7F80              suntil.b
  FFF62A03  FB56FE            mov.l   #-2, r5
  FFF62A06  4335              sub     r3, r5
  FFF62A08  6602              mov.l   #0, r2
  FFF62A0A  FE05D2            mov.b   r2, [r5, r13]
  FFF62A0D  EFC1              mov.l   r12, r1
  FFF62A0F  EF63              mov.l   r6, r3
  FFF62A11  7F80              suntil.b
  FFF62A13  EF72              mov.l   r7, r2
  FFF62A15  6011              sub     #1, r1
  FFF62A17  7F87              smovu
  FFF62A19  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62A1F  EC63              mov.l   [r6], r3
  FFF62A21  EDB40E            mov.l   38h[r11], r4
  FFF62A24  6C33              shll    #3, r3
  FFF62A26  4B34              add     r3, r4
  FFF62A28  EC43              mov.l   [r4], r3
  FFF62A2A  A902              mov.l   14h+var_4[sp], r2
  FFF62A2C  EF71              mov.l   r7, r1
  FFF62A2E  395E19            bsr.w   sub_FFF6438C  ; XREF OUT: 0xFFF6438C:sub_FFF6438C
  FFF62A31  6101              cmp     #0, r1
  FFF62A33  3BBF00            bne.w   loc_FFF62AF2  ; XREF OUT: 0xFFF62AF2:loc_FFF62AF2
  FFF62A36  EC01              mov.l   14h+var_14[sp], r1
  FFF62A38  FB2249180000      mov.l   #byte_1849, r2  ; XREF OUT: 0x00001849:byte_1849
  FFF62A3E  6603              mov.l   #0, r3
  FFF62A40  39EB1B            bsr.w   sub_FFF6462B  ; XREF OUT: 0xFFF6462B:sub_FFF6462B
  FFF62A43  EF16              mov.l   r1, r6
  FFF62A45  EC01              mov.l   14h+var_14[sp], r1
  FFF62A47  6602              mov.l   #0, r2
  FFF62A49  CF66              mov.b   r6, r6
  FFF62A4B  3925FE            bsr.w   sub_FFF62870  ; XREF OUT: 0xFFF62870:sub_FFF62870
  FFF62A4E  6106              cmp     #0, r6
  FFF62A50  3A29FF            beq.w   loc_FFF62979  ; XREF OUT: 0xFFF62979:loc_FFF62979
  FFF62A53  FBF2EC180000      mov.l   #byte_18EC, r15  ; XREF OUT: 0x000018EC:byte_18EC
  FFF62A59  7EAF              push.l  r15
  FFF62A5B  FB421C180000      mov.l   #byte_181C, r4  ; XREF OUT: 0x0000181C:byte_181C
  FFF62A61  EF73              mov.l   r7, r3
  FFF62A63  2E71              bra.b   loc_FFF62AD4  ; XREF OUT: 0xFFF62AD4:loc_FFF62AD4
loc_FFF62A65:
  ; XREF IN: 0xFFF629BD(Code_Near_Jump)
  FFF62A65  6115              cmp     #1, r5
  FFF62A67  3B12FF            bne.w   loc_FFF62979  ; XREF OUT: 0xFFF62979:loc_FFF62979
  FFF62A6A  FB66FF            mov.l   #-1, r6
  FFF62A6D  EFA1              mov.l   r10, r1
  FFF62A6F  6602              mov.l   #0, r2
  FFF62A71  EF63              mov.l   r6, r3
  FFF62A73  7F80              suntil.b
  FFF62A75  FB56FE            mov.l   #-2, r5
  FFF62A78  4335              sub     r3, r5
  FFF62A7A  6602              mov.l   #0, r2
  FFF62A7C  FE05D2            mov.b   r2, [r5, r13]
  FFF62A7F  EFC1              mov.l   r12, r1
  FFF62A81  EF63              mov.l   r6, r3
  FFF62A83  7F80              suntil.b
  FFF62A85  EF82              mov.l   r8, r2
  FFF62A87  6011              sub     #1, r1
  FFF62A89  7F87              smovu
  FFF62A8B  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62A91  EC63              mov.l   [r6], r3
  FFF62A93  EDB40E            mov.l   38h[r11], r4
  FFF62A96  6C33              shll    #3, r3
  FFF62A98  4B34              add     r3, r4
  FFF62A9A  EC43              mov.l   [r4], r3
  FFF62A9C  A902              mov.l   14h+var_4[sp], r2
  FFF62A9E  EF81              mov.l   r8, r1
  FFF62AA0  39EC18            bsr.w   sub_FFF6438C  ; XREF OUT: 0xFFF6438C:sub_FFF6438C
  FFF62AA3  6101              cmp     #0, r1
  FFF62AA5  214D              bne.b   loc_FFF62AF2  ; XREF OUT: 0xFFF62AF2:loc_FFF62AF2
  FFF62AA7  EC01              mov.l   14h+var_14[sp], r1
  FFF62AA9  FB2249180000      mov.l   #byte_1849, r2  ; XREF OUT: 0x00001849:byte_1849
  FFF62AAF  6603              mov.l   #0, r3
  FFF62AB1  397A1B            bsr.w   sub_FFF6462B  ; XREF OUT: 0xFFF6462B:sub_FFF6462B
  FFF62AB4  EF16              mov.l   r1, r6
  FFF62AB6  EC01              mov.l   14h+var_14[sp], r1
  FFF62AB8  6602              mov.l   #0, r2
  FFF62ABA  CF66              mov.b   r6, r6
  FFF62ABC  39B4FD            bsr.w   sub_FFF62870  ; XREF OUT: 0xFFF62870:sub_FFF62870
  FFF62ABF  6106              cmp     #0, r6
  FFF62AC1  3AB8FE            beq.w   loc_FFF62979  ; XREF OUT: 0xFFF62979:loc_FFF62979
  FFF62AC4  FBF2EC180000      mov.l   #byte_18EC, r15  ; XREF OUT: 0x000018EC:byte_18EC
  FFF62ACA  7EAF              push.l  r15
  FFF62ACC  FB421C180000      mov.l   #byte_181C, r4  ; XREF OUT: 0x0000181C:byte_181C
  FFF62AD2  EF83              mov.l   r8, r3
loc_FFF62AD4:
  ; XREF IN: 0xFFF62A63(Code_Near_Jump)
  FFF62AD4  FB2222180100      mov.l   #byte_11822, r2  ; XREF OUT: 0x00011822:byte_11822
  FFF62ADA  FB12A9180100      mov.l   #byte_118A9, r1  ; XREF OUT: 0x000118A9:byte_118A9
  FFF62AE0  39D7FD            bsr.w   sub_FFF628B7  ; XREF OUT: 0xFFF628B7:sub_FFF628B7
  FFF62AE3  6240              add     #4, sp
loc_FFF62AE5:
  ; XREF IN: 0xFFF62967(Code_Near_Jump)
  FFF62AE5  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62AEB  A80C              mov.l   14h+var_10[sp], r4
  FFF62AED  EC65              mov.l   [r6], r5
  FFF62AEF  D345              mov.w   r5, [r4]
  FFF62AF1  0A                bra.s   loc_FFF62AFB  ; XREF OUT: 0xFFF62AFB:loc_FFF62AFB
loc_FFF62AF2:
  ; XREF IN: 0xFFF62989(Code_Near_Jump), 0xFFF629AE(Code_Near_Jump), 0xFFF629E4(Code_Near_Jump), 0xFFF62A33(Code_Near_Jump), 0xFFF62AA5(Code_Near_Jump)
  FFF62AF2  FB6220190000      mov.l   #byte_1920, r6  ; XREF OUT: 0x00001920:byte_1920
  FFF62AF8  E10602            mov.l   14h+var_C[sp], [r6]
loc_FFF62AFB:
  ; XREF IN: 0xFFF62AF1(Code_Near_Jump)
  FFF62AFB  6611              mov.l   #1, r1
  FFF62AFD  3F6D0D            rtsd    #34h, r6-r13
