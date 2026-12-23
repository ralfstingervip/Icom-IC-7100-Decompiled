; ============================================================================
; Function: sub_FFF30BDD
; Address:  0xFFF30BDD - 0xFFF30DE9 (size=524 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3091C (sub_FFF308DF) [Code_Near_Call]
; Callees (17):
;   -> 0xFFF54DC9 (sub_FFF54DC9) [Code_Near_Call]
;   -> 0xFFF48A01 (sub_FFF48A01) [Code_Near_Call]
;   -> 0xFFF4A428 (sub_FFF4A428) [Code_Near_Call]
;   -> 0xFFF4A49F (sub_FFF4A49F) [Code_Near_Call]
;   -> 0xFFF54DAC (sub_FFF54DAC) [Code_Near_Call]
;   -> 0xFFF54DBB (sub_FFF54DBB) [Code_Near_Call]
;   -> 0xFFF4A521 (sub_FFF4A521) [Code_Near_Call]
;   -> 0xFFF48A0F (sub_FFF48A0F) [Code_Near_Call]
;   -> 0xFFF2F9C5 (sub_FFF2F9C5) [Code_Near_Call]
;   -> 0xFFF2FA3C (sub_FFF2FA3C) [Code_Near_Call]
;   -> 0xFFF2FAB3 (sub_FFF2FAB3) [Code_Near_Call]
;   -> 0xFFF2FE66 (sub_FFF2FE66) [Code_Near_Call]
;   -> 0xFFF2FB0D (sub_FFF2FB0D) [Code_Near_Call]
;   -> 0xFFF2FF4D (sub_FFF2FF4D) [Code_Near_Call]
;   -> 0xFFF2FCD7 (sub_FFF2FCD7) [Code_Near_Call]
;   -> 0xFFF2FD51 (sub_FFF2FD51) [Code_Near_Call]
;   -> 0xFFF2FFAD (sub_FFF2FFAD) [Code_Near_Call]
; ============================================================================

sub_FFF30BDD:
  ; XREF IN: 0xFFF3091C(Code_Near_Call)
  FFF30BDD  6E6D              pushm   r6-r13
  FFF30BDF  7100DC            add     #-24h, sp, sp
  FFF30BE2  05E74102          bsr.a   sub_FFF54DC9  ; XREF OUT: 0xFFF54DC9:sub_FFF54DC9
  FFF30BE6  EF1A              mov.l   r1, r10
  FFF30BE8  05197E01          bsr.a   sub_FFF48A01  ; XREF OUT: 0xFFF48A01:sub_FFF48A01
  FFF30BEC  FB7217B20000      mov.l   #byte_B217, r7  ; XREF OUT: 0x0000B217:byte_B217
  FFF30BF2  8701              mov.b   r1, 24h+var_8[sp]
  FFF30BF4  6101              cmp     #0, r1
  FFF30BF6  3A9000            beq.w   loc_FFF30C86  ; XREF OUT: 0xFFF30C86:loc_FFF30C86
  FFF30BF9  EF01              mov.l   sp, r1
  FFF30BFB  FB22A10B0000      mov.l   #byte_BA1, r2  ; XREF OUT: 0x00000BA1:byte_BA1
  FFF30C01  6693              mov.l   #9, r3
  FFF30C03  7F8F              smovf
  FFF30C05  FB22AA0B0000      mov.l   #byte_BAA, r2  ; XREF OUT: 0x00000BAA:byte_BAA
  FFF30C0B  71010C            add     #24h+var_18, sp, r1
  FFF30C0E  051A9801          bsr.a   sub_FFF4A428  ; XREF OUT: 0xFFF4A428:sub_FFF4A428
  FFF30C12  FB22B30B0000      mov.l   #byte_BB3, r2  ; XREF OUT: 0x00000BB3:byte_BB3
  FFF30C18  710110            add     #24h+var_14, sp, r1
  FFF30C1B  05849801          bsr.a   sub_FFF4A49F  ; XREF OUT: 0xFFF4A49F:sub_FFF4A49F
  FFF30C1F  6601              mov.l   #0, r1
  FFF30C21  058B4102          bsr.a   sub_FFF54DAC  ; XREF OUT: 0xFFF54DAC:sub_FFF54DAC
  FFF30C25  EF19              mov.l   r1, r9
  FFF30C27  6601              mov.l   #0, r1
  FFF30C29  05924102          bsr.a   sub_FFF54DBB  ; XREF OUT: 0xFFF54DBB:sub_FFF54DBB
  FFF30C2D  EF18              mov.l   r1, r8
  FFF30C2F  6606              mov.l   #0, r6
  FFF30C31  6109              cmp     #0, r9
  FFF30C33  1D                bne.s   loc_FFF30C38  ; XREF OUT: 0xFFF30C38:loc_FFF30C38
  FFF30C34  6616              mov.l   #1, r6
  FFF30C36  6608              mov.l   #0, r8
loc_FFF30C38:
  ; XREF IN: 0xFFF30C33(Code_Near_Jump)
  FFF30C38  FB12BD0B0000      mov.l   #byte_BBD, r1  ; XREF OUT: 0x00000BBD:byte_BBD
  FFF30C3E  05E39801          bsr.a   sub_FFF4A521  ; XREF OUT: 0xFFF4A521:sub_FFF4A521
  FFF30C42  FB32A00B0000      mov.l   #byte_BA0, r3  ; XREF OUT: 0x00000BA0:byte_BA0
  FFF30C48  FB42BF0B0000      mov.l   #byte_BBF, r4  ; XREF OUT: 0x00000BBF:byte_BBF
  FFF30C4E  5D3D11            movu.w  22h[r3], r13
  FFF30C51  D5301210          mov.w   24h[r3], 24h+var_4[sp]
  FFF30C55  ED3B0A            mov.l   28h[r3], r11
  FFF30C58  D4400A            mov.w   [r4], 24h+var_10[sp]
  FFF30C5B  FB42F70B0000      mov.l   #byte_BF7, r4  ; XREF OUT: 0x00000BF7:byte_BF7
  FFF30C61  EF1C              mov.l   r1, r12
  FFF30C63  E44006            mov.l   [r4], 24h+var_C[sp]
  FFF30C66  610A              cmp     #0, r10
  FFF30C68  200C              beq.b   loc_FFF30C74  ; XREF OUT: 0xFFF30C74:loc_FFF30C74
  FFF30C6A  05A57D01          bsr.a   sub_FFF48A0F  ; XREF OUT: 0xFFF48A0F:sub_FFF48A0F
  FFF30C6E  6101              cmp     #0, r1
  FFF30C70  14                beq.s   loc_FFF30C74  ; XREF OUT: 0xFFF30C74:loc_FFF30C74
  FFF30C71  6615              mov.l   #1, r5
  FFF30C73  0B                bra.s   loc_FFF30C76  ; XREF OUT: 0xFFF30C76:loc_FFF30C76
loc_FFF30C74:
  ; XREF IN: 0xFFF30C68(Code_Near_Jump), 0xFFF30C70(Code_Near_Jump)
  FFF30C74  6605              mov.l   #0, r5
loc_FFF30C76:
  ; XREF IN: 0xFFF30C73(Code_Near_Jump)
  FFF30C76  EF5A              mov.l   r5, r10
  FFF30C78  6105              cmp     #0, r5
  FFF30C7A  214D              bne.b   loc_FFF30CC7  ; XREF OUT: 0xFFF30CC7:loc_FFF30CC7
  FFF30C7C  FB96FF            mov.l   #-1, r9
  FFF30C7F  7548FF            mov.l   #-1, r8
  FFF30C82  6606              mov.l   #0, r6
  FFF30C84  2E43              bra.b   loc_FFF30CC7  ; XREF OUT: 0xFFF30CC7:loc_FFF30CC7
loc_FFF30C86:
  ; XREF IN: 0xFFF30BF6(Code_Near_Jump)
  FFF30C86  EF01              mov.l   sp, r1
  FFF30C88  6693              mov.l   #9, r3
  FFF30C8A  754220            mov.l   #20h, r2 ; ' '
  FFF30C8D  7F88              sstr.b
  FFF30C8F  FB4297C8F9FF      mov.l   #off_FFF9C897, r4  ; XREF OUT: 0xFFF9C897:off_FFF9C897
  FFF30C95  E44003            mov.l   [r4], 24h+var_18[sp]
  FFF30C98  E44004            mov.l   [r4], 24h+var_14[sp]
  FFF30C9B  754CFF            mov.l   #-1, r12
  FFF30C9E  660A              mov.l   #0, r10
  FFF30CA0  FBDEFFFF00        mov.l   #byte_FFFF, r13  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF30CA5  710114            add     #24h+var_10, sp, r1
  FFF30CA8  6623              mov.l   #2, r3
  FFF30CAA  EFC2              mov.l   r12, r2
  FFF30CAC  FB96FF            mov.l   #-1, r9
  FFF30CAF  FBB2FFFFFF7F      mov.l   #7FFFFFFFh, r11
  FFF30CB5  EFC8              mov.l   r12, r8
  FFF30CB7  EFA6              mov.l   r10, r6
  FFF30CB9  D70D10            mov.w   r13, 24h+var_4[sp]
  FFF30CBC  7F88              sstr.b
  FFF30CBE  710118            add     #24h+var_C, sp, r1
  FFF30CC1  6643              mov.l   #4, r3
  FFF30CC3  EFC2              mov.l   r12, r2
  FFF30CC5  7F88              sstr.b
loc_FFF30CC7:
  ; XREF IN: 0xFFF30C7A(Code_Near_Jump), 0xFFF30C84(Code_Near_Jump)
  FFF30CC7  F9742501          mov.b   #1, 25h[r7]
  FFF30CCB  717121            add     #21h, r7, r1 ; '!'
  FFF30CCE  FB229EEAF9FF      mov.l   #aRx_1, r2; "RX "  ; XREF OUT: 0xFFF9EA9E:aRx_1
  FFF30CD4  6633              mov.l   #3, r3
  FFF30CD6  7F8F              smovf
  FFF30CD8  590F1C            movu.b  24h+var_8[sp], r15
  FFF30CDB  F17704            bset    #7, 4[r7].b
  FFF30CDE  610F              cmp     #0, r15
  FFF30CE0  3A8C00            beq.w   loc_FFF30D6C  ; XREF OUT: 0xFFF30D6C:loc_FFF30D6C
  FFF30CE3  5B88              movu.b  r8, r8
  FFF30CE5  7558FF            cmp     #-1, r8
  FFF30CE8  3A8400            beq.w   loc_FFF30D6C  ; XREF OUT: 0xFFF30D6C:loc_FFF30D6C
  FFF30CEB  F17604            bset    #6, 4[r7].b
  FFF30CEE  6116              cmp     #1, r6
  FFF30CF0  210E              bne.b   loc_FFF30CFE  ; XREF OUT: 0xFFF30CFE:loc_FFF30CFE
  FFF30CF2  B174              movu.b  4[r7], r4
  FFF30CF4  7624CF00          and     #0CFh, r4
  FFF30CF8  7854              bset    #5, r4
  FFF30CFA  8174              mov.b   r4, 4[r7]
  FFF30CFC  2E0C              bra.b   loc_FFF30D08  ; XREF OUT: 0xFFF30D08:loc_FFF30D08
loc_FFF30CFE:
  ; XREF IN: 0xFFF30CF0(Code_Near_Jump)
  FFF30CFE  B175              movu.b  4[r7], r5
  FFF30D00  7625CF00          and     #0CFh, r5
  FFF30D04  7845              bset    #4, r5
  FFF30D06  8175              mov.b   r5, 4[r7]
loc_FFF30D08:
  ; XREF IN: 0xFFF30CFC(Code_Near_Jump)
  FFF30D08  FB624DC30000      mov.l   #byte_C34D, r6  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF30D0E  5965C5            movu.b  0C5h[r6], r5
  FFF30D11  6125              cmp     #2, r5
  FFF30D13  17                beq.s   loc_FFF30D1A  ; XREF OUT: 0xFFF30D1A:loc_FFF30D1A
  FFF30D14  6105              cmp     #0, r5
  FFF30D16  2024              beq.b   loc_FFF30D3A  ; XREF OUT: 0xFFF30D3A:loc_FFF30D3A
  FFF30D18  2E44              bra.b   loc_FFF30D5C  ; XREF OUT: 0xFFF30D5C:loc_FFF30D5C
loc_FFF30D1A:
  ; XREF IN: 0xFFF30D13(Code_Near_Jump)
  FFF30D1A  718508            add     #8, r8, r5
  FFF30D1D  EF54              mov.l   r5, r4
  FFF30D1F  FD748410          div     #10h, r4
  FFF30D23  751410            mul     #10h, r4
  FFF30D26  4345              sub     r4, r5
  FFF30D28  B17C              movu.b  5[r7], r4
  FFF30D2A  64F5              and     #0Fh, r5
  FFF30D2C  64F4              and     #0Fh, r4
  FFF30D2E  6C45              shll    #4, r5
  FFF30D30  5754              or      r5, r4
  FFF30D32  7624F000          and     #0F0h, r4
  FFF30D36  7834              bset    #3, r4
  FFF30D38  2E32              bra.b   loc_FFF30D6A  ; XREF OUT: 0xFFF30D6A:loc_FFF30D6A
loc_FFF30D3A:
  ; XREF IN: 0xFFF30D16(Code_Near_Jump)
  FFF30D3A  B17D              movu.b  5[r7], r5
  FFF30D3C  64F5              and     #0Fh, r5
  FFF30D3E  817D              mov.b   r5, 5[r7]
  FFF30D40  754510            mov.l   #10h, r5
  FFF30D43  4385              sub     r8, r5
  FFF30D45  EF54              mov.l   r5, r4
  FFF30D47  FD748410          div     #10h, r4
  FFF30D4B  751410            mul     #10h, r4
  FFF30D4E  4345              sub     r4, r5
  FFF30D50  B17C              movu.b  5[r7], r4
  FFF30D52  64F5              and     #0Fh, r5
  FFF30D54  7624F000          and     #0F0h, r4
  FFF30D58  5754              or      r5, r4
  FFF30D5A  2E10              bra.b   loc_FFF30D6A  ; XREF OUT: 0xFFF30D6A:loc_FFF30D6A
loc_FFF30D5C:
  ; XREF IN: 0xFFF30D18(Code_Near_Jump)
  FFF30D5C  B17C              movu.b  5[r7], r4
  FFF30D5E  64F8              and     #0Fh, r8
  FFF30D60  64F4              and     #0Fh, r4
  FFF30D62  6C48              shll    #4, r8
  FFF30D64  5784              or      r8, r4
  FFF30D66  7624F000          and     #0F0h, r4
loc_FFF30D6A:
  ; XREF IN: 0xFFF30D38(Code_Near_Jump), 0xFFF30D5A(Code_Near_Jump)
  FFF30D6A  817C              mov.b   r4, 5[r7]
loc_FFF30D6C:
  ; XREF IN: 0xFFF30CE0(Code_Near_Jump), 0xFFF30CE8(Code_Near_Jump)
  FFF30D6C  FB624DC30000      mov.l   #byte_C34D, r6  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF30D72  5863              movu.b  [r6], r3
  FFF30D74  71020C            add     #24h+var_18, sp, r2
  FFF30D77  717106            add     #6, r7, r1
  FFF30D7A  394BEC            bsr.w   sub_FFF2F9C5  ; XREF OUT: 0xFFF2F9C5:sub_FFF2F9C5
  FFF30D7D  5863              movu.b  [r6], r3
  FFF30D7F  710210            add     #24h+var_14, sp, r2
  FFF30D82  717110            add     #10h, r7, r1
  FFF30D85  39B7EC            bsr.w   sub_FFF2FA3C  ; XREF OUT: 0xFFF2FA3C:sub_FFF2FA3C
  FFF30D88  710310            add     #24h+var_14, sp, r3
  FFF30D8B  71020C            add     #24h+var_18, sp, r2
  FFF30D8E  71711B            add     #1Bh, r7, r1
  FFF30D91  3922ED            bsr.w   sub_FFF2FAB3  ; XREF OUT: 0xFFF2FAB3:sub_FFF2FAB3
  FFF30D94  B06B              movu.b  1[r6], r3
  FFF30D96  717126            add     #26h, r7, r1 ; '&'
  FFF30D99  6614              mov.l   #1, r4
  FFF30D9B  EFB2              mov.l   r11, r2
  FFF30D9D  39C9F0            bsr.w   sub_FFF2FE66  ; XREF OUT: 0xFFF2FE66:sub_FFF2FE66
  FFF30DA0  6040              sub     #4, sp
  FFF30DA2  B06C              movu.b  1[r6], r4
  FFF30DA4  F8090101          mov.w   #101h, 28h+var_28[sp]
  FFF30DA8  71712E            add     #2Eh, r7, r1 ; '.'
  FFF30DAB  EF92              mov.l   r9, r2
  FFF30DAD  5BA3              movu.b  r10, r3
  FFF30DAF  395EED            bsr.w   sub_FFF2FB0D  ; XREF OUT: 0xFFF2FB0D:sub_FFF2FB0D
  FFF30DB2  6240              add     #4, sp
  FFF30DB4  71714F            add     #4Fh, r7, r1 ; 'O'
  FFF30DB7  EF02              mov.l   sp, r2
  FFF30DB9  6693              mov.l   #9, r3
  FFF30DBB  7F8F              smovf
  FFF30DBD  717135            add     #35h, r7, r1 ; '5'
  FFF30DC0  EFC2              mov.l   r12, r2
  FFF30DC2  398BF1            bsr.w   sub_FFF2FF4D  ; XREF OUT: 0xFFF2FF4D:sub_FFF2FF4D
  FFF30DC5  717137            add     #37h, r7, r1 ; '7'
  FFF30DC8  EFD2              mov.l   r13, r2
  FFF30DCA  390DEF            bsr.w   sub_FFF2FCD7  ; XREF OUT: 0xFFF2FCD7:sub_FFF2FCD7
  FFF30DCD  BC02              movu.w  24h+var_4[sp], r2
  FFF30DCF  B0E3              movu.b  2[r6], r3
  FFF30DD1  71713B            add     #3Bh, r7, r1 ; ';'
  FFF30DD4  397DEF            bsr.w   sub_FFF2FD51  ; XREF OUT: 0xFFF2FD51:sub_FFF2FD51
  FFF30DD7  710218            add     #24h+var_C, sp, r2
  FFF30DDA  717145            add     #45h, r7, r1 ; 'E'
  FFF30DDD  39D0F1            bsr.w   sub_FFF2FFAD  ; XREF OUT: 0xFFF2FFAD:sub_FFF2FFAD
  FFF30DE0  717443            add     #43h, r7, r4 ; 'C'
  FFF30DE3  D1040A            mov.w   24h+var_10[sp], [r4]
  FFF30DE6  3F6D11            rtsd    #44h, r6-r13
