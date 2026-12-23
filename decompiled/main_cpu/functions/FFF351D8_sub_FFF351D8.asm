; ============================================================================
; Function: sub_FFF351D8
; Address:  0xFFF351D8 - 0xFFF354EB (size=787 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35136 (sub_FFF35127) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF35651 (sub_FFF35651) [Code_Near_Call]
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
;   -> 0xFFF1AB13 (sub_FFF1AB13) [Code_Near_Call]
;   -> 0xFFF3567B (sub_FFF3567B) [Code_Near_Call]
;   -> 0xFFF354EB (sub_FFF354EB) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF351D8:
  ; XREF IN: 0xFFF35136(Code_Near_Call)
  FFF351D8  6E6D              pushm   r6-r13
  FFF351DA  FBC2D9C00000      mov.l   #byte_C0D9, r12  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF351E0  5CC4              movu.w  [r12], r4
  FFF351E2  6605              mov.l   #0, r5
  FFF351E4  6184              cmp     #8, r4
  FFF351E6  211F              bne.b   loc_FFF35205  ; XREF OUT: 0xFFF35205:loc_FFF35205
  FFF351E8  396904            bsr.w   sub_FFF35651  ; XREF OUT: 0xFFF35651:sub_FFF35651
  FFF351EB  FB32A2CBF8FF      mov.l   #unk_FFF8CBA2, r3  ; XREF OUT: 0xFFF8CBA2:unk_FFF8CBA2
  FFF351F1  FB229ACBF8FF      mov.l   #unk_FFF8CB9A, r2  ; XREF OUT: 0xFFF8CB9A:unk_FFF8CB9A
  FFF351F7  6644              mov.l   #4, r4
  FFF351F9  05A159FE          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF351FD  5CC4              movu.w  [r12], r4
  FFF351FF  5B15              movu.b  r1, r5
  FFF35201  FD74551D          min     #1Dh, r5
loc_FFF35205:
  ; XREF IN: 0xFFF351E6(Code_Near_Jump)
  FFF35205  FB22ACB10000      mov.l   #byte_B1AC, r2  ; XREF OUT: 0x0000B1AC:byte_B1AC
  FFF3520B  C325              mov.b   r5, [r2]
  FFF3520D  6184              cmp     #8, r4
  FFF3520F  212D              bne.b   loc_FFF3523C  ; XREF OUT: 0xFFF3523C:loc_FFF3523C
  FFF35211  6605              mov.l   #0, r5
  FFF35213  7EA5              push.l  r5
  FFF35215  7EA5              push.l  r5
  FFF35217  FB5E408008        mov.l   #byte_88040, r5  ; XREF OUT: 0x00088040:byte_88040
  FFF3521C  B8D1              movu.w  4[r5], r1
  FFF3521E  FB32C8CBF8FF      mov.l   #unk_FFF8CBC8, r3  ; XREF OUT: 0xFFF8CBC8:unk_FFF8CBC8
  FFF35224  FB22C2CBF8FF      mov.l   #unk_FFF8CBC2, r2  ; XREF OUT: 0xFFF8CBC2:unk_FFF8CBC2
  FFF3522A  6634              mov.l   #3, r4
  FFF3522C  05E758FE          bsr.a   sub_FFF1AB13  ; XREF OUT: 0xFFF1AB13:sub_FFF1AB13
  FFF35230  6280              add     #8, sp
  FFF35232  5B15              movu.b  r1, r5
  FFF35234  FD74551D          min     #1Dh, r5
  FFF35238  FD744501          max     #1, r5
loc_FFF3523C:
  ; XREF IN: 0xFFF3520F(Code_Near_Jump)
  FFF3523C  FB42ADB10000      mov.l   #byte_B1AD, r4  ; XREF OUT: 0x0000B1AD:byte_B1AD
  FFF35242  C345              mov.b   r5, [r4]
  FFF35244  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF3524A  F456              btst    #6, [r5].b
  FFF3524C  202E              beq.b   loc_FFF3527A  ; XREF OUT: 0xFFF3527A:loc_FFF3527A
  FFF3524E  FB5236340000      mov.l   #byte_3436, r5  ; XREF OUT: 0x00003436:byte_3436
  FFF35254  5C51              movu.w  [r5], r1
  FFF35256  FB32E4CAF8FF      mov.l   #unk_FFF8CAE4, r3  ; XREF OUT: 0xFFF8CAE4:unk_FFF8CAE4
  FFF3525C  FB22C4CAF8FF      mov.l   #unk_FFF8CAC4, r2  ; XREF OUT: 0xFFF8CAC4:unk_FFF8CAC4
  FFF35262  754410            mov.l   #10h, r4
  FFF35265  053559FE          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF35269  5B11              movu.b  r1, r1
  FFF3526B  FD745120          min     #20h, r1 ; ' '
  FFF3526F  FB4294B10000      mov.l   #byte_B194, r4  ; XREF OUT: 0x0000B194:byte_B194
  FFF35275  C341              mov.b   r1, [r4]
  FFF35277  389700            bra.w   loc_FFF3530E  ; XREF OUT: 0xFFF3530E:loc_FFF3530E
loc_FFF3527A:
  ; XREF IN: 0xFFF3524C(Code_Near_Jump)
  FFF3527A  F454              btst    #4, [r5].b
  FFF3527C  3A8900            beq.w   loc_FFF35305  ; XREF OUT: 0xFFF35305:loc_FFF35305
  FFF3527F  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF35285  B94D              movu.w  0Ah[r4], r5
  FFF35287  6609              mov.l   #0, r9
  FFF35289  6185              cmp     #8, r5
  FFF3528B  FCDB60            sceq.l  r6
  FFF3528E  EF9A              mov.l   r9, r10
  FFF35290  FBB2D85DF8FF      mov.l   #unk_FFF85DD8, r11  ; XREF OUT: 0xFFF85DD8:unk_FFF85DD8
loc_FFF35296:
  ; XREF IN: 0xFFF352D8(Code_Near_Jump)
  FFF35296  FF28BA            add     r11, r10, r8
  FFF35299  6106              cmp     #0, r6
  FFF3529B  210E              bne.b   loc_FFF352A9  ; XREF OUT: 0xFFF352A9:loc_FFF352A9
  FFF3529D  46C9D701          cmp     1D7h[r12], r9
  FFF352A1  10                beq.s   loc_FFF352A9  ; XREF OUT: 0xFFF352A9:loc_FFF352A9
  FFF352A2  EC85              mov.l   [r8], r5
  FFF352A4  F85400            mov.b   #0, [r5]
  FFF352A7  2E2A              bra.b   loc_FFF352D1  ; XREF OUT: 0xFFF352D1:loc_FFF352D1
loc_FFF352A9:
  ; XREF IN: 0xFFF3529B(Code_Near_Jump), 0xFFF352A1(Code_Near_Jump)
  FFF352A9  EF91              mov.l   r9, r1
  FFF352AB  39D003            bsr.w   sub_FFF3567B  ; XREF OUT: 0xFFF3567B:sub_FFF3567B
  FFF352AE  6106              cmp     #0, r6
  FFF352B0  10                beq.s   loc_FFF352B8  ; XREF OUT: 0xFFF352B8:loc_FFF352B8
  FFF352B1  ED8303            mov.l   0Ch[r8], r3
  FFF352B4  598715            movu.b  15h[r8], r7
  FFF352B7  0F                bra.s   loc_FFF352BE  ; XREF OUT: 0xFFF352BE:loc_FFF352BE
loc_FFF352B8:
  ; XREF IN: 0xFFF352B0(Code_Near_Jump)
  FFF352B8  ED8302            mov.l   8[r8], r3
  FFF352BB  598714            movu.b  14h[r8], r7
loc_FFF352BE:
  ; XREF IN: 0xFFF352B7(Code_Near_Jump)
  FFF352BE  ED8404            mov.l   10h[r8], r4
  FFF352C1  ED8201            mov.l   4[r8], r2
  FFF352C4  05D658FE          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF352C8  5B11              movu.b  r1, r1
  FFF352CA  EC85              mov.l   [r8], r5
  FFF352CC  FC1717            min     r1, r7
  FFF352CF  C357              mov.b   r7, [r5]
loc_FFF352D1:
  ; XREF IN: 0xFFF352A7(Code_Near_Jump)
  FFF352D1  6219              add     #1, r9
  FFF352D3  71AA18            add     #18h, r10, r10
  FFF352D6  6159              cmp     #5, r9
  FFF352D8  29BE              blt.b   loc_FFF35296  ; XREF OUT: 0xFFF35296:loc_FFF35296
  FFF352DA  6106              cmp     #0, r6
  FFF352DC  2012              beq.b   loc_FFF352EE  ; XREF OUT: 0xFFF352EE:loc_FFF352EE
  FFF352DE  FB1298B10000      mov.l   #byte_B198, r1  ; XREF OUT: 0x0000B198:byte_B198
  FFF352E4  FB4294B10000      mov.l   #byte_B194, r4  ; XREF OUT: 0x0000B194:byte_B194
  FFF352EA  C014              mov.b   [r1], [r4]
  FFF352EC  2E4C              bra.b   loc_FFF35338  ; XREF OUT: 0xFFF35338:loc_FFF35338
loc_FFF352EE:
  ; XREF IN: 0xFFF352DC(Code_Near_Jump)
  FFF352EE  5AC5D701          movu.b  1D7h[r12], r5
  FFF352F2  751518            mul     #18h, r5
  FFF352F5  4B5B              add     r5, r11
  FFF352F7  ECB5              mov.l   [r11], r5
  FFF352F9  5854              movu.b  [r5], r4
  FFF352FB  FB5294B10000      mov.l   #byte_B194, r5  ; XREF OUT: 0x0000B194:byte_B194
  FFF35301  C354              mov.b   r4, [r5]
  FFF35303  2E35              bra.b   loc_FFF35338  ; XREF OUT: 0xFFF35338:loc_FFF35338
loc_FFF35305:
  ; XREF IN: 0xFFF3527C(Code_Near_Jump)
  FFF35305  FB4294B10000      mov.l   #byte_B194, r4  ; XREF OUT: 0x0000B194:byte_B194
  FFF3530B  F84400            mov.b   #0, [r4]
loc_FFF3530E:
  ; XREF IN: 0xFFF35277(Code_Near_Jump)
  FFF3530E  6605              mov.l   #0, r5
  FFF35310  FB1298B10000      mov.l   #byte_B198, r1  ; XREF OUT: 0x0000B198:byte_B198
  FFF35316  FBF29CB10000      mov.l   #byte_B19C, r15  ; XREF OUT: 0x0000B19C:byte_B19C
  FFF3531C  FB42A0B10000      mov.l   #byte_B1A0, r4  ; XREF OUT: 0x0000B1A0:byte_B1A0
  FFF35322  FBD2A4B10000      mov.l   #byte_B1A4, r13  ; XREF OUT: 0x0000B1A4:byte_B1A4
  FFF35328  FB62A8B10000      mov.l   #byte_B1A8, r6  ; XREF OUT: 0x0000B1A8:byte_B1A8
  FFF3532E  C315              mov.b   r5, [r1]
  FFF35330  C3F5              mov.b   r5, [r15]
  FFF35332  C345              mov.b   r5, [r4]
  FFF35334  C3D5              mov.b   r5, [r13]
  FFF35336  C365              mov.b   r5, [r6]
loc_FFF35338:
  ; XREF IN: 0xFFF352EC(Code_Near_Jump), 0xFFF35303(Code_Near_Jump)
  FFF35338  FB42AEB10000      mov.l   #byte_B1AE, r4  ; XREF OUT: 0x0000B1AE:byte_B1AE
  FFF3533E  F447              btst    #7, [r4].b
  FFF35340  FCDB52            scgeu.l r5
  FFF35343  EF52              mov.l   r5, r2
  FFF35345  EF53              mov.l   r5, r3
  FFF35347  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3534D  F457              btst    #7, [r5].b
  FFF3534F  FCDB52            scgeu.l r5
  FFF35352  4753              cmp     r5, r3
  FFF35354  203B              beq.b   loc_FFF3538F  ; XREF OUT: 0xFFF3538F:loc_FFF3538F
  FFF35356  7C02              btst    #0, r2
  FFF35358  FCFC43            bmltu   #7, [r4].b
  FFF3535B  6605              mov.l   #0, r5
  FFF3535D  FB4294B10000      mov.l   #byte_B194, r4  ; XREF OUT: 0x0000B194:byte_B194
  FFF35363  80C5              mov.b   r5, 2[r4]
  FFF35365  FB1298B10000      mov.l   #byte_B198, r1  ; XREF OUT: 0x0000B198:byte_B198
  FFF3536B  FBF29CB10000      mov.l   #byte_B19C, r15  ; XREF OUT: 0x0000B19C:byte_B19C
  FFF35371  FB42A0B10000      mov.l   #byte_B1A0, r4  ; XREF OUT: 0x0000B1A0:byte_B1A0
  FFF35377  FBD2A4B10000      mov.l   #byte_B1A4, r13  ; XREF OUT: 0x0000B1A4:byte_B1A4
  FFF3537D  FB62A8B10000      mov.l   #byte_B1A8, r6  ; XREF OUT: 0x0000B1A8:byte_B1A8
  FFF35383  8095              mov.b   r5, 2[r1]
  FFF35385  C7F502            mov.b   r5, 2[r15]
  FFF35388  80C5              mov.b   r5, 2[r4]
  FFF3538A  C7D502            mov.b   r5, 2[r13]
  FFF3538D  80E5              mov.b   r5, 2[r6]
loc_FFF3538F:
  ; XREF IN: 0xFFF35354(Code_Near_Jump)
  FFF3538F  FB6243DA0000      mov.l   #byte_DA43, r6  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF35395  716207            add     #7, r6, r2
  FFF35398  FB1294B10000      mov.l   #byte_B194, r1  ; XREF OUT: 0x0000B194:byte_B194
  FFF3539E  6613              mov.l   #1, r3
  FFF353A0  394B01            bsr.w   sub_FFF354EB  ; XREF OUT: 0xFFF354EB:sub_FFF354EB
  FFF353A3  716208            add     #8, r6, r2
  FFF353A6  FB1298B10000      mov.l   #byte_B198, r1  ; XREF OUT: 0x0000B198:byte_B198
  FFF353AC  6613              mov.l   #1, r3
  FFF353AE  393D01            bsr.w   sub_FFF354EB  ; XREF OUT: 0xFFF354EB:sub_FFF354EB
  FFF353B1  716209            add     #9, r6, r2
  FFF353B4  FB129CB10000      mov.l   #byte_B19C, r1  ; XREF OUT: 0x0000B19C:byte_B19C
  FFF353BA  6613              mov.l   #1, r3
  FFF353BC  392F01            bsr.w   sub_FFF354EB  ; XREF OUT: 0xFFF354EB:sub_FFF354EB
  FFF353BF  71620A            add     #0Ah, r6, r2
  FFF353C2  FB12A0B10000      mov.l   #byte_B1A0, r1  ; XREF OUT: 0x0000B1A0:byte_B1A0
  FFF353C8  6613              mov.l   #1, r3
  FFF353CA  392101            bsr.w   sub_FFF354EB  ; XREF OUT: 0xFFF354EB:sub_FFF354EB
  FFF353CD  71620B            add     #0Bh, r6, r2
  FFF353D0  FB12A4B10000      mov.l   #byte_B1A4, r1  ; XREF OUT: 0x0000B1A4:byte_B1A4
  FFF353D6  6613              mov.l   #1, r3
  FFF353D8  391301            bsr.w   sub_FFF354EB  ; XREF OUT: 0xFFF354EB:sub_FFF354EB
  FFF353DB  71620C            add     #0Ch, r6, r2
  FFF353DE  FB12A8B10000      mov.l   #byte_B1A8, r1  ; XREF OUT: 0x0000B1A8:byte_B1A8
  FFF353E4  6623              mov.l   #2, r3
  FFF353E6  390501            bsr.w   sub_FFF354EB  ; XREF OUT: 0xFFF354EB:sub_FFF354EB
  FFF353E9  FBC27EB10000      mov.l   #byte_B17E, r12  ; XREF OUT: 0x0000B17E:byte_B17E
  FFF353EF  FB4294B10000      mov.l   #byte_B194, r4  ; XREF OUT: 0x0000B194:byte_B194
  FFF353F5  C14C01            mov.b   1[r4], [r12]
  FFF353F8  FB9284B10000      mov.l   #byte_B184, r9  ; XREF OUT: 0x0000B184:byte_B184
  FFF353FE  FB42A0B10000      mov.l   #byte_B1A0, r4  ; XREF OUT: 0x0000B1A0:byte_B1A0
  FFF35404  C14901            mov.b   1[r4], [r9]
  FFF35407  FB42ACB10000      mov.l   #byte_B1AC, r4  ; XREF OUT: 0x0000B1AC:byte_B1AC
  FFF3540D  5845              movu.b  [r4], r5
  FFF3540F  FB427DB10000      mov.l   #byte_B17D, r4  ; XREF OUT: 0x0000B17D:byte_B17D
  FFF35415  FB32ADB10000      mov.l   #byte_B1AD, r3  ; XREF OUT: 0x0000B1AD:byte_B1AD
  FFF3541B  82CD              mov.b   r5, 0Bh[r4]
  FFF3541D  C4340E            mov.b   [r3], 0Eh[r4]
  FFF35420  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF35426  594576            movu.b  76h[r4], r5
  FFF35429  FBB280B10000      mov.l   #byte_B180, r11  ; XREF OUT: 0x0000B180:byte_B180
  FFF3542F  FB1298B10000      mov.l   #byte_B198, r1  ; XREF OUT: 0x0000B198:byte_B198
  FFF35435  FBA282B10000      mov.l   #byte_B182, r10  ; XREF OUT: 0x0000B182:byte_B182
  FFF3543B  FBF29CB10000      mov.l   #byte_B19C, r15  ; XREF OUT: 0x0000B19C:byte_B19C
  FFF35441  FB8286B10000      mov.l   #byte_B186, r8  ; XREF OUT: 0x0000B186:byte_B186
  FFF35447  FBD2A4B10000      mov.l   #byte_B1A4, r13  ; XREF OUT: 0x0000B1A4:byte_B1A4
  FFF3544D  FB7289B10000      mov.l   #byte_B189, r7  ; XREF OUT: 0x0000B189:byte_B189
  FFF35453  FB62A8B10000      mov.l   #byte_B1A8, r6  ; XREF OUT: 0x0000B1A8:byte_B1A8
  FFF35459  C11B01            mov.b   1[r1], [r11]
  FFF3545C  C1FA01            mov.b   1[r15], [r10]
  FFF3545F  C1D801            mov.b   1[r13], [r8]
  FFF35462  C16701            mov.b   1[r6], [r7]
  FFF35465  6105              cmp     #0, r5
  FFF35467  201E              beq.b   loc_FFF35485  ; XREF OUT: 0xFFF35485:loc_FFF35485
  FFF35469  FB4294B10000      mov.l   #byte_B194, r4  ; XREF OUT: 0x0000B194:byte_B194
  FFF3546F  B0C5              movu.b  2[r4], r5
  FFF35471  FB42A0B10000      mov.l   #byte_B1A0, r4  ; XREF OUT: 0x0000B1A0:byte_B1A0
  FFF35477  B093              movu.b  2[r1], r3
  FFF35479  B0C1              movu.b  2[r4], r1
  FFF3547B  59F202            movu.b  2[r15], r2
  FFF3547E  59DF02            movu.b  2[r13], r15
  FFF35481  B0E6              movu.b  2[r6], r6
  FFF35483  2E0E              bra.b   loc_FFF35491  ; XREF OUT: 0xFFF35491:loc_FFF35491
loc_FFF35485:
  ; XREF IN: 0xFFF35467(Code_Near_Jump)
  FFF35485  6606              mov.l   #0, r6
  FFF35487  EF6F              mov.l   r6, r15
  FFF35489  EF61              mov.l   r6, r1
  FFF3548B  EF62              mov.l   r6, r2
  FFF3548D  EF63              mov.l   r6, r3
  FFF3548F  EF65              mov.l   r6, r5
loc_FFF35491:
  ; XREF IN: 0xFFF35483(Code_Near_Jump)
  FFF35491  FB42AEB10000      mov.l   #byte_B1AE, r4  ; XREF OUT: 0x0000B1AE:byte_B1AE
  FFF35497  C7C501            mov.b   r5, 1[r12]
  FFF3549A  C7B301            mov.b   r3, 1[r11]
  FFF3549D  C7A201            mov.b   r2, 1[r10]
  FFF354A0  C79101            mov.b   r1, 1[r9]
  FFF354A3  C78F01            mov.b   r15, 1[r8]
  FFF354A6  807E              mov.b   r6, 1[r7]
  FFF354A8  6605              mov.l   #0, r5
  FFF354AA  F447              btst    #7, [r4].b
  FFF354AC  19                bne.s   loc_FFF354B5  ; XREF OUT: 0xFFF354B5:loc_FFF354B5
  FFF354AD  FB4293B10000      mov.l   #byte_B193, r4  ; XREF OUT: 0x0000B193:byte_B193
  FFF354B3  5845              movu.b  [r4], r5
loc_FFF354B5:
  ; XREF IN: 0xFFF354AC(Code_Near_Jump)
  FFF354B5  FB127DB10000      mov.l   #byte_B17D, r1  ; XREF OUT: 0x0000B17D:byte_B17D
  FFF354BB  C315              mov.b   r5, [r1]
  FFF354BD  FB22AFB10000      mov.l   #byte_B1AF, r2  ; XREF OUT: 0x0000B1AF:byte_B1AF
  FFF354C3  66F3              mov.l   #0Fh, r3
  FFF354C5  05366104          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF354C9  6101              cmp     #0, r1
  FFF354CB  201D              beq.b   loc_FFF354E8  ; XREF OUT: 0xFFF354E8:loc_FFF354E8
  FFF354CD  FB12AFB10000      mov.l   #byte_B1AF, r1  ; XREF OUT: 0x0000B1AF:byte_B1AF
  FFF354D3  FB227DB10000      mov.l   #byte_B17D, r2  ; XREF OUT: 0x0000B17D:byte_B17D
  FFF354D9  66F3              mov.l   #0Fh, r3
  FFF354DB  7F8F              smovf
  FFF354DD  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF354E3  F054              bset    #4, [r5].b
  FFF354E5  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF354E8:
  ; XREF IN: 0xFFF354CB(Code_Near_Jump)
  FFF354E8  3F6D08            rtsd    #20h, r6-r13
