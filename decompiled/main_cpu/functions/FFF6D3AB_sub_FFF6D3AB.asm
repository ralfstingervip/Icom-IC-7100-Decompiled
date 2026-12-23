; ============================================================================
; Function: sub_FFF6D3AB
; Address:  0xFFF6D3AB - 0xFFF6D59D (size=498 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6D1D7 (sub_FFF6D174) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF6BF81 (sub_FFF6BF81) [Code_Near_Call]
;   -> 0xFFF5E522 (sub_FFF5E522) [Code_Near_Call]
;   -> 0xFFF6DDEA (sub_FFF6DDEA) [Code_Near_Call]
;   -> 0xFFF64ED7 (sub_FFF64ED7) [Code_Near_Call]
;   -> 0xFFF7AA96 (sub_FFF7AA96) [Code_Near_Call]
;   -> 0xFFF6DD47 (sub_FFF6DD47) [Code_Near_Call]
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF651DE (sub_FFF651DE) [Code_Near_Call]
;   -> 0xFFF6DE3F (sub_FFF6DE3F) [Code_Near_Call]
;   -> 0xFFF6DE63 (sub_FFF6DE63) [Code_Near_Call]
;   -> 0xFFF6DD9D (sub_FFF6DD9D) [Code_Near_Call]
;   -> 0xFFF6C5D9 (sub_FFF6C5D9) [Code_Near_Call]
;   -> 0xFFF6522B (sub_FFF6522B) [Code_Near_Call]
;   -> 0xFFF6D753 (sub_FFF6D753) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9F5B0: 'C:\\IC-7100\\RxLog'
;   0xFFF9F5C1: '.csv'
; ============================================================================

sub_FFF6D3AB:
  ; XREF IN: 0xFFF6D1D7(Code_Near_Call)
  FFF6D3AB  6E6D              pushm   r6-r13
  FFF6D3AD  7100F0            add     #-10h, sp, sp
  FFF6D3B0  FB52BC200100      mov.l   #byte_120BC, r5  ; XREF OUT: 0x000120BC:byte_120BC
  FFF6D3B6  5853              movu.b  [r5], r3
  FFF6D3B8  FB52BB200100      mov.l   #byte_120BB, r5  ; XREF OUT: 0x000120BB:byte_120BB
  FFF6D3BE  6609              mov.l   #0, r9
  FFF6D3C0  FBC2B6200100      mov.l   #byte_120B6, r12  ; XREF OUT: 0x000120B6:byte_120B6
  FFF6D3C6  5852              movu.b  [r5], r2
  FFF6D3C8  E70901            mov.l   r9, 10h+var_C[sp]
  FFF6D3CB  C3C9              mov.b   r9, [r12]
  FFF6D3CD  FB12C0880000      mov.l   #byte_88C0, r1  ; XREF OUT: 0x000088C0:byte_88C0
  FFF6D3D3  05AEEBFF          bsr.a   sub_FFF6BF81  ; XREF OUT: 0xFFF6BF81:sub_FFF6BF81
  FFF6D3D7  FB42CE880000      mov.l   #byte_88CE, r4  ; XREF OUT: 0x000088CE:byte_88CE
  FFF6D3DD  FBD2C0880000      mov.l   #byte_88C0, r13  ; XREF OUT: 0x000088C0:byte_88C0
  FFF6D3E3  D44D02            mov.w   [r4], 4[r13]
  FFF6D3E6  FB5207CEF9FF      mov.l   #(aNenwsesw+8), r5; ""  ; XREF OUT: 0xFFF9CE07
  FFF6D3EC  B25A              movu.b  9[r5], r2
  FFF6D3EE  EF01              mov.l   sp, r1
  FFF6D3F0  EF93              mov.l   r9, r3
  FFF6D3F2  053011FF          bsr.a   sub_FFF5E522  ; XREF OUT: 0xFFF5E522:sub_FFF5E522
  FFF6D3F6  711700            add     #0, r1, r7
  FFF6D3F9  3B9101            bne.w   loc_FFF6D58A  ; XREF OUT: 0xFFF6D58A:loc_FFF6D58A
  FFF6D3FC  F8C401            mov.b   #1, [r12]
  FFF6D3FF  710104            add     #10h+var_C, sp, r1
  FFF6D402  05E80900          bsr.a   sub_FFF6DDEA  ; XREF OUT: 0xFFF6DDEA:sub_FFF6DDEA
  FFF6D406  A80D              mov.l   10h+var_C[sp], r5
  FFF6D408  EF17              mov.l   r1, r7
  FFF6D40A  6115              cmp     #1, r5
  FFF6D40C  2208              bgeu.b  loc_FFF6D414  ; XREF OUT: 0xFFF6D414:loc_FFF6D414
  FFF6D40E  FB76F9            mov.l   #-7, r7
  FFF6D411  387D01            bra.w   loc_FFF6D58E  ; XREF OUT: 0xFFF6D58E:loc_FFF6D58E
loc_FFF6D414:
  ; XREF IN: 0xFFF6D40C(Code_Near_Jump)
  FFF6D414  6107              cmp     #0, r7
  FFF6D416  3B7401            bne.w   loc_FFF6D58A  ; XREF OUT: 0xFFF6D58A:loc_FFF6D58A
  FFF6D419  FBA269250000      mov.l   #byte_2569, r10  ; XREF OUT: 0x00002569:byte_2569
  FFF6D41F  EFA1              mov.l   r10, r1
  FFF6D421  FB22B0F5F9FF      mov.l   #aCIc7100Rxlog_2, r2; "C:\\IC-7100\\RxLog"  ; XREF OUT: 0xFFF9F5B0:aCIc7100Rxlog_2
  FFF6D427  754310            mov.l   #10h, r3
  FFF6D42A  7F8F              smovf
  FFF6D42C  FBB2C6880000      mov.l   #byte_88C6, r11  ; XREF OUT: 0x000088C6:byte_88C6
  FFF6D432  EFB2              mov.l   r11, r2
  FFF6D434  71A110            add     #10h, r10, r1
  FFF6D437  05A07AFF          bsr.a   sub_FFF64ED7  ; XREF OUT: 0xFFF64ED7:sub_FFF64ED7
  FFF6D43B  EFA1              mov.l   r10, r1
  FFF6D43D  6602              mov.l   #0, r2
  FFF6D43F  FB36FF            mov.l   #-1, r3
  FFF6D442  7F80              suntil.b
  FFF6D444  FB22C1F5F9FF      mov.l   #aCsv, r2; ".csv"  ; XREF OUT: 0xFFF9F5C1:aCsv
  FFF6D44A  6011              sub     #1, r1
  FFF6D44C  7F87              smovu
  FFF6D44E  3C0800            mov.b   #0, 10h+var_8[sp]
  FFF6D451  EFB1              mov.l   r11, r1
  FFF6D453  0543D600          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6D457  EF14              mov.l   r1, r4
  FFF6D459  6040              sub     #4, sp
  FFF6D45B  FB62A0250000      mov.l   #byte_25A0, r6  ; XREF OUT: 0x000025A0:byte_25A0
  FFF6D461  F80408            mov.b   #8, 14h+var_14[sp]
  FFF6D464  EF63              mov.l   r6, r3
  FFF6D466  FB2298250000      mov.l   #byte_2598, r2  ; XREF OUT: 0x00002598:byte_2598
  FFF6D46C  71010C            add     #14h+var_8, sp, r1
  FFF6D46F  05D80800          bsr.a   sub_FFF6DD47  ; XREF OUT: 0xFFF6DD47:sub_FFF6DD47
  FFF6D473  6240              add     #4, sp
  FFF6D475  EF18              mov.l   r1, r8
  FFF6D477  6111              cmp     #1, r1
  FFF6D479  2112              bne.b   loc_FFF6D48B  ; XREF OUT: 0xFFF6D48B:loc_FFF6D48B
  FFF6D47B  B204              movu.b  10h+var_8[sp], r4
  FFF6D47D  FBF258260000      mov.l   #byte_2658, r15  ; XREF OUT: 0x00002658:byte_2658
  FFF6D483  6C34              shll    #3, r4
  FFF6D485  4B46              add     r4, r6
  FFF6D487  E06F              mov.l   [r6], [r15]
  FFF6D489  2E5E              bra.b   loc_FFF6D4E7  ; XREF OUT: 0xFFF6D4E7:loc_FFF6D4E7
loc_FFF6D48B:
  ; XREF IN: 0xFFF6D479(Code_Near_Jump)
  FFF6D48B  FB321C260000      mov.l   #byte_261C, r3  ; XREF OUT: 0x0000261C:byte_261C
  FFF6D491  EC35              mov.l   [r3], r5
  FFF6D493  6105              cmp     #0, r5
  FFF6D495  2805              bge.b   loc_FFF6D49A  ; XREF OUT: 0xFFF6D49A:loc_FFF6D49A
  FFF6D497  38F100            bra.w   loc_FFF6D588  ; XREF OUT: 0xFFF6D588:loc_FFF6D588
loc_FFF6D49A:
  ; XREF IN: 0xFFF6D495(Code_Near_Jump)
  FFF6D49A  77053F420F        cmp     #0F423Fh, r5
  FFF6D49F  2505              bleu.b  loc_FFF6D4A4  ; XREF OUT: 0xFFF6D4A4:loc_FFF6D4A4
  FFF6D4A1  38E700            bra.w   loc_FFF6D588  ; XREF OUT: 0xFFF6D588:loc_FFF6D588
loc_FFF6D4A4:
  ; XREF IN: 0xFFF6D49F(Code_Near_Jump)
  FFF6D4A4  FB6220260000      mov.l   #byte_2620, r6  ; XREF OUT: 0x00002620:byte_2620
  FFF6D4AA  EF61              mov.l   r6, r1
  FFF6D4AC  054EF9FE          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF6D4B0  FB321C260000      mov.l   #byte_261C, r3  ; XREF OUT: 0x0000261C:byte_261C
  FFF6D4B6  E43601            mov.l   [r3], 4[r6]
  FFF6D4B9  FB12E0250000      mov.l   #byte_25E0, r1  ; XREF OUT: 0x000025E0:byte_25E0
  FFF6D4BF  6602              mov.l   #0, r2
  FFF6D4C1  051D7DFF          bsr.a   sub_FFF651DE  ; XREF OUT: 0xFFF651DE:sub_FFF651DE
  FFF6D4C5  A0E1              mov.l   r1, 8[r6]
  FFF6D4C7  EF62              mov.l   r6, r2
  FFF6D4C9  EFA1              mov.l   r10, r1
  FFF6D4CB  05740900          bsr.a   sub_FFF6DE3F  ; XREF OUT: 0xFFF6DE3F:sub_FFF6DE3F
  FFF6D4CF  FBF258260000      mov.l   #byte_2658, r15  ; XREF OUT: 0x00002658:byte_2658
  FFF6D4D5  EF17              mov.l   r1, r7
  FFF6D4D7  F8F600            mov.l   #0, [r15]
  FFF6D4DA  7501FA            cmp     #-6, r1
  FFF6D4DD  1D                bne.s   loc_FFF6D4E2  ; XREF OUT: 0xFFF6D4E2:loc_FFF6D4E2
  FFF6D4DE  E16F04            mov.l   10h[r6], [r15]
  FFF6D4E1  0A                bra.s   loc_FFF6D4EB  ; XREF OUT: 0xFFF6D4EB:loc_FFF6D4EB
loc_FFF6D4E2:
  ; XREF IN: 0xFFF6D4DD(Code_Near_Jump)
  FFF6D4E2  6107              cmp     #0, r7
  FFF6D4E4  3BA600            bne.w   loc_FFF6D58A  ; XREF OUT: 0xFFF6D58A:loc_FFF6D58A
loc_FFF6D4E7:
  ; XREF IN: 0xFFF6D489(Code_Near_Jump)
  FFF6D4E7  6118              cmp     #1, r8
  FFF6D4E9  2144              bne.b   loc_FFF6D52D  ; XREF OUT: 0xFFF6D52D:loc_FFF6D52D
loc_FFF6D4EB:
  ; XREF IN: 0xFFF6D4E1(Code_Near_Jump)
  FFF6D4EB  FB2294250000      mov.l   #byte_2594, r2  ; XREF OUT: 0x00002594:byte_2594
  FFF6D4F1  EFA1              mov.l   r10, r1
  FFF6D4F3  05700900          bsr.a   sub_FFF6DE63  ; XREF OUT: 0xFFF6DE63:sub_FFF6DE63
  FFF6D4F7  FB5268250000      mov.l   #byte_2568, r5  ; XREF OUT: 0x00002568:byte_2568
  FFF6D4FD  F05E              bclr    #6, [r5].b
  FFF6D4FF  AADC              mov.l   2Ch[r5], r4
  FFF6D501  EF17              mov.l   r1, r7
  FFF6D503  F05D              bclr    #5, [r5].b
  FFF6D505  76040002          cmp     #200h, r4
  FFF6D509  227B              bgeu.b  loc_FFF6D584  ; XREF OUT: 0xFFF6D584:loc_FFF6D584
  FFF6D50B  05920800          bsr.a   sub_FFF6DD9D  ; XREF OUT: 0xFFF6DD9D:sub_FFF6DD9D
  FFF6D50F  58D2              movu.b  [r13], r2
  FFF6D511  05C8F0FF          bsr.a   sub_FFF6C5D9  ; XREF OUT: 0xFFF6C5D9:sub_FFF6C5D9
  FFF6D515  FB3268250000      mov.l   #byte_2568, r3  ; XREF OUT: 0x00002568:byte_2568
  FFF6D51B  0685310B          cmp     2Ch[r3].l, r1
  FFF6D51F  2565              bleu.b  loc_FFF6D584  ; XREF OUT: 0xFFF6D584:loc_FFF6D584
  FFF6D521  FB5268250000      mov.l   #byte_2568, r5  ; XREF OUT: 0x00002568:byte_2568
  FFF6D527  F056              bset    #6, [r5].b
  FFF6D529  F055              bset    #5, [r5].b
  FFF6D52B  2E59              bra.b   loc_FFF6D584  ; XREF OUT: 0xFFF6D584:loc_FFF6D584
loc_FFF6D52D:
  ; XREF IN: 0xFFF6D4E9(Code_Near_Jump)
  FFF6D52D  EFB1              mov.l   r11, r1
  FFF6D52F  0567D500          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6D533  FB6220260000      mov.l   #byte_2620, r6  ; XREF OUT: 0x00002620:byte_2620
  FFF6D539  FB4298250000      mov.l   #byte_2598, r4  ; XREF OUT: 0x00002598:byte_2598
  FFF6D53F  E16404            mov.l   10h[r6], [r4]
  FFF6D542  A089              mov.l   r1, 10h+var_4[sp]
  FFF6D544  A049              mov.l   r1, 4[r4]
  FFF6D546  FB12E0250000      mov.l   #byte_25E0, r1  ; XREF OUT: 0x000025E0:byte_25E0
  FFF6D54C  6602              mov.l   #0, r2
  FFF6D54E  05DD7CFF          bsr.a   sub_FFF6522B  ; XREF OUT: 0xFFF6522B:sub_FFF6522B
  FFF6D552  FB4240140000      mov.l   #byte_1440, r4  ; XREF OUT: 0x00001440:byte_1440
  FFF6D558  EC45              mov.l   [r4], r5
  FFF6D55A  FB42E0250000      mov.l   #byte_25E0, r4  ; XREF OUT: 0x000025E0:byte_25E0
  FFF6D560  FB321C260000      mov.l   #byte_261C, r3  ; XREF OUT: 0x0000261C:byte_261C
  FFF6D566  A34D              mov.l   r5, 34h[r4]
  FFF6D568  EC35              mov.l   [r3], r5
  FFF6D56A  FBF258260000      mov.l   #byte_2658, r15  ; XREF OUT: 0x00002658:byte_2658
  FFF6D570  6215              add     #1, r5
  FFF6D572  E335              mov.l   r5, [r3]
  FFF6D574  FB3268250000      mov.l   #byte_2568, r3  ; XREF OUT: 0x00002568:byte_2568
  FFF6D57A  F036              bset    #6, [r3].b
  FFF6D57C  E16F04            mov.l   10h[r6], [r15]
  FFF6D57F  3E3B00            mov.l   #0, 2Ch[r3]
  FFF6D582  F03D              bclr    #5, [r3].b
loc_FFF6D584:
  ; XREF IN: 0xFFF6D509(Code_Near_Jump), 0xFFF6D51F(Code_Near_Jump), 0xFFF6D52B(Code_Near_Jump)
  FFF6D584  F8C402            mov.b   #2, [r12]
  FFF6D587  0B                bra.s   loc_FFF6D58A  ; XREF OUT: 0xFFF6D58A:loc_FFF6D58A
loc_FFF6D588:
  ; XREF IN: 0xFFF6D497(Code_Near_Jump), 0xFFF6D4A1(Code_Near_Jump)
  FFF6D588  6639              mov.l   #3, r9
loc_FFF6D58A:
  ; XREF IN: 0xFFF6D3F9(Code_Near_Jump), 0xFFF6D416(Code_Near_Jump), 0xFFF6D4E4(Code_Near_Jump), 0xFFF6D587(Code_Near_Jump)
  FFF6D58A  6107              cmp     #0, r7
  FFF6D58C  200C              beq.b   loc_FFF6D598  ; XREF OUT: 0xFFF6D598:loc_FFF6D598
loc_FFF6D58E:
  ; XREF IN: 0xFFF6D411(Code_Near_Jump)
  FFF6D58E  6109              cmp     #0, r9
  FFF6D590  18                bne.s   loc_FFF6D598  ; XREF OUT: 0xFFF6D598:loc_FFF6D598
  FFF6D591  EF71              mov.l   r7, r1
  FFF6D593  39C001            bsr.w   sub_FFF6D753  ; XREF OUT: 0xFFF6D753:sub_FFF6D753
  FFF6D596  EF19              mov.l   r1, r9
loc_FFF6D598:
  ; XREF IN: 0xFFF6D58C(Code_Near_Jump), 0xFFF6D590(Code_Near_Jump)
  FFF6D598  EF91              mov.l   r9, r1
  FFF6D59A  3F6D0C            rtsd    #30h, r6-r13
