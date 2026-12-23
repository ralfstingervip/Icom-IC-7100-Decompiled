; ============================================================================
; Function: sub_FFF0B3EB
; Address:  0xFFF0B3EB - 0xFFF0B55D (size=370 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0B59D (sub_FFF0B55D) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Call]
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF0ABCD (sub_FFF0ABCD) [Code_Near_Call]
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
; ============================================================================

sub_FFF0B3EB:
  ; XREF IN: 0xFFF0B59D(Code_Near_Call)
  FFF0B3EB  6E68              pushm   r6-r8
  FFF0B3ED  7100F0            add     #-10h, sp, sp
  FFF0B3F0  5F38              movu.w  r3, r8
  FFF0B3F2  FB621C1DF8FF      mov.l   #unk_FFF81D1C, r6  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF0B3F8  FDC585            shll    #5, r8, r5
  FFF0B3FB  4B65              add     r6, r5
  FFF0B3FD  5B22              movu.b  r2, r2
  FFF0B3FF  EF17              mov.l   r1, r7
  FFF0B401  EC53              mov.l   [r5], r3
  FFF0B403  6102              cmp     #0, r2
  FFF0B405  2034              beq.b   loc_FFF0B439  ; XREF OUT: 0xFFF0B439:loc_FFF0B439
  FFF0B407  6112              cmp     #1, r2
  FFF0B409  2052              beq.b   loc_FFF0B45B  ; XREF OUT: 0xFFF0B45B:loc_FFF0B45B
  FFF0B40B  6122              cmp     #2, r2
  FFF0B40D  2058              beq.b   loc_FFF0B465  ; XREF OUT: 0xFFF0B465:loc_FFF0B465
  FFF0B40F  6132              cmp     #3, r2
  FFF0B411  2061              beq.b   loc_FFF0B472  ; XREF OUT: 0xFFF0B472:loc_FFF0B472
  FFF0B413  6162              cmp     #6, r2
  FFF0B415  3A9700            beq.w   loc_FFF0B4AC  ; XREF OUT: 0xFFF0B4AC:loc_FFF0B4AC
  FFF0B418  6182              cmp     #8, r2
  FFF0B41A  3AAB00            beq.w   loc_FFF0B4C5  ; XREF OUT: 0xFFF0B4C5:loc_FFF0B4C5
  FFF0B41D  6192              cmp     #9, r2
  FFF0B41F  3AC100            beq.w   loc_FFF0B4E0  ; XREF OUT: 0xFFF0B4E0:loc_FFF0B4E0
  FFF0B422  61A2              cmp     #0Ah, r2
  FFF0B424  3ACC00            beq.w   loc_FFF0B4F0  ; XREF OUT: 0xFFF0B4F0:loc_FFF0B4F0
  FFF0B427  61E2              cmp     #0Eh, r2
  FFF0B429  3AE500            beq.w   loc_FFF0B50E  ; XREF OUT: 0xFFF0B50E:loc_FFF0B50E
  FFF0B42C  61B2              cmp     #0Bh, r2
  FFF0B42E  3AFA00            beq.w   loc_FFF0B528  ; XREF OUT: 0xFFF0B528:loc_FFF0B528
  FFF0B431  61C2              cmp     #0Ch, r2
  FFF0B433  3A1401            beq.w   loc_FFF0B547  ; XREF OUT: 0xFFF0B547:loc_FFF0B547
  FFF0B436  382201            bra.w   loc_FFF0B558  ; XREF OUT: 0xFFF0B558:loc_FFF0B558
loc_FFF0B439:
  ; XREF IN: 0xFFF0B405(Code_Near_Jump)
  FFF0B439  76080101          cmp     #101h, r8
  FFF0B43D  2119              bne.b   loc_FFF0B456  ; XREF OUT: 0xFFF0B456:loc_FFF0B456
  FFF0B43F  FB4236C30000      mov.l   #byte_C336, r4  ; XREF OUT: 0x0000C336:byte_C336
  FFF0B445  5845              movu.b  [r4], r5
  FFF0B447  6105              cmp     #0, r5
  FFF0B449  210D              bne.b   loc_FFF0B456  ; XREF OUT: 0xFFF0B456:loc_FFF0B456
  FFF0B44B  5945DA            movu.b  0DAh[r4], r5
  FFF0B44E  6125              cmp     #2, r5
  FFF0B450  1E                bne.s   loc_FFF0B456  ; XREF OUT: 0xFFF0B456:loc_FFF0B456
  FFF0B451  6612              mov.l   #1, r2
  FFF0B453  38B200            bra.w   loc_FFF0B505  ; XREF OUT: 0xFFF0B505:loc_FFF0B505
loc_FFF0B456:
  ; XREF IN: 0xFFF0B43D(Code_Near_Jump), 0xFFF0B449(Code_Near_Jump), 0xFFF0B450(Code_Near_Jump)
  FFF0B456  5832              movu.b  [r3], r2
  FFF0B458  38AD00            bra.w   loc_FFF0B505  ; XREF OUT: 0xFFF0B505:loc_FFF0B505
loc_FFF0B45B:
  ; XREF IN: 0xFFF0B409(Code_Near_Jump)
  FFF0B45B  5832              movu.b  [r3], r2
  FFF0B45D  EF71              mov.l   r7, r1
  FFF0B45F  3980F7            bsr.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
  FFF0B462  38A800            bra.w   loc_FFF0B50A  ; XREF OUT: 0xFFF0B50A:loc_FFF0B50A
loc_FFF0B465:
  ; XREF IN: 0xFFF0B40D(Code_Near_Jump)
  FFF0B465  5C32              movu.w  [r3], r2
  FFF0B467  EF71              mov.l   r7, r1
  FFF0B469  0579F500          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF0B46D  6227              add     #2, r7
  FFF0B46F  38E900            bra.w   loc_FFF0B558  ; XREF OUT: 0xFFF0B558:loc_FFF0B558
loc_FFF0B472:
  ; XREF IN: 0xFFF0B411(Code_Near_Jump)
  FFF0B472  DC35              mov.w   [r3], r5
  FFF0B474  6608              mov.l   #0, r8
  FFF0B476  6355              mul     #5, r5
  FFF0B478  DF56              mov.w   r5, r6
  FFF0B47A  6106              cmp     #0, r6
  FFF0B47C  2806              bge.b   loc_FFF0B482  ; XREF OUT: 0xFFF0B482:loc_FFF0B482
  FFF0B47E  6618              mov.l   #1, r8
  FFF0B480  7E16              neg     r6
loc_FFF0B482:
  ; XREF IN: 0xFFF0B47C(Code_Near_Jump)
  FFF0B482  DF66              mov.w   r6, r6
  FFF0B484  EF61              mov.l   r6, r1
  FFF0B486  FD74813C          div     #3Ch, r1 ; '<'
  FFF0B48A  5B11              movu.b  r1, r1
  FFF0B48C  053DF500          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0B490  EF65              mov.l   r6, r5
  FFF0B492  FD74853C          div     #3Ch, r5 ; '<'
  FFF0B496  75153C            mul     #3Ch, r5 ; '<'
  FFF0B499  4356              sub     r5, r6
  FFF0B49B  FD2071            mov.b   r1, [r7+]
  FFF0B49E  5B61              movu.b  r6, r1
  FFF0B4A0  0529F500          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0B4A4  FD2071            mov.b   r1, [r7+]
  FFF0B4A7  C378              mov.b   r8, [r7]
  FFF0B4A9  38AD00            bra.w   loc_FFF0B556  ; XREF OUT: 0xFFF0B556:loc_FFF0B556
loc_FFF0B4AC:
  ; XREF IN: 0xFFF0B415(Code_Near_Jump)
  FFF0B4AC  5835              movu.b  [r3], r5
  FFF0B4AE  6218              add     #1, r8
  FFF0B4B0  64F5              and     #0Fh, r5
  FFF0B4B2  6C58              shll    #5, r8
  FFF0B4B4  C375              mov.b   r5, [r7]
  FFF0B4B6  4B86              add     r8, r6
  FFF0B4B8  EC64              mov.l   [r6], r4
  FFF0B4BA  5845              movu.b  [r4], r5
  FFF0B4BC  6C45              shll    #4, r5
  FFF0B4BE  5475              or      [r7], r5
  FFF0B4C0  C375              mov.b   r5, [r7]
  FFF0B4C2  389400            bra.w   loc_FFF0B556  ; XREF OUT: 0xFFF0B556:loc_FFF0B556
loc_FFF0B4C5:
  ; XREF IN: 0xFFF0B41A(Code_Near_Jump)
  FFF0B4C5  5831              movu.b  [r3], r1
  FFF0B4C7  6218              add     #1, r8
  FFF0B4C9  0500F500          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0B4CD  6C58              shll    #5, r8
  FFF0B4CF  FD2071            mov.b   r1, [r7+]
  FFF0B4D2  4B86              add     r8, r6
  FFF0B4D4  EC65              mov.l   [r6], r5
  FFF0B4D6  5851              movu.b  [r5], r1
  FFF0B4D8  05F1F400          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0B4DC  C371              mov.b   r1, [r7]
  FFF0B4DE  2E78              bra.b   loc_FFF0B556  ; XREF OUT: 0xFFF0B556:loc_FFF0B556
loc_FFF0B4E0:
  ; XREF IN: 0xFFF0B41F(Code_Near_Jump)
  FFF0B4E0  5C32              movu.w  [r3], r2
  FFF0B4E2  6633              mov.l   #3, r3
  FFF0B4E4  63A2              mul     #0Ah, r2
  FFF0B4E6  EF71              mov.l   r7, r1
  FFF0B4E8  0522F500          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF0B4EC  6237              add     #3, r7
  FFF0B4EE  2E6A              bra.b   loc_FFF0B558  ; XREF OUT: 0xFFF0B558:loc_FFF0B558
loc_FFF0B4F0:
  ; XREF IN: 0xFFF0B424(Code_Near_Jump)
  FFF0B4F0  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF0B4F6  5832              movu.b  [r3], r2
  FFF0B4F8  F55002            btst    #0, 2[r5].b
  FFF0B4FB  12                beq.s   loc_FFF0B505  ; XREF OUT: 0xFFF0B505:loc_FFF0B505
  FFF0B4FC  F55703            btst    #7, 3[r5].b
  FFF0B4FF  16                beq.s   loc_FFF0B505  ; XREF OUT: 0xFFF0B505:loc_FFF0B505
  FFF0B500  6122              cmp     #2, r2
  FFF0B502  1B                bne.s   loc_FFF0B505  ; XREF OUT: 0xFFF0B505:loc_FFF0B505
  FFF0B503  6612              mov.l   #1, r2
loc_FFF0B505:
  ; XREF IN: 0xFFF0B453(Code_Near_Jump), 0xFFF0B458(Code_Near_Jump), 0xFFF0B4FB(Code_Near_Jump), 0xFFF0B4FF(Code_Near_Jump), 0xFFF0B502(Code_Near_Jump)
  FFF0B505  EF71              mov.l   r7, r1
  FFF0B507  39C6F6            bsr.w   sub_FFF0ABCD  ; XREF OUT: 0xFFF0ABCD:sub_FFF0ABCD
loc_FFF0B50A:
  ; XREF IN: 0xFFF0B462(Code_Near_Jump)
  FFF0B50A  EF17              mov.l   r1, r7
  FFF0B50C  2E4C              bra.b   loc_FFF0B558  ; XREF OUT: 0xFFF0B558:loc_FFF0B558
loc_FFF0B50E:
  ; XREF IN: 0xFFF0B429(Code_Near_Jump)
  FFF0B50E  728554FF          add     #-0ACh, r8, r5
  FFF0B512  5B55              movu.b  r5, r5
  FFF0B514  FB42ABC30000      mov.l   #byte_C3AB, r4  ; XREF OUT: 0x0000C3AB:byte_C3AB
  FFF0B51A  6C15              shll    #1, r5
  FFF0B51C  4B54              add     r5, r4
  FFF0B51E  5845              movu.b  [r4], r5
  FFF0B520  FD2075            mov.b   r5, [r7+]
  FFF0B523  C14701            mov.b   1[r4], [r7]
  FFF0B526  2E30              bra.b   loc_FFF0B556  ; XREF OUT: 0xFFF0B556:loc_FFF0B556
loc_FFF0B528:
  ; XREF IN: 0xFFF0B42E(Code_Near_Jump)
  FFF0B528  EF01              mov.l   sp, r1
  FFF0B52A  05B0E002          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF0B52E  754114            mov.l   #14h, r1
  FFF0B531  0598F400          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0B535  FD2071            mov.b   r1, [r7+]
  FFF0B538  5805              movu.b  10h+var_10[sp], r5
  FFF0B53A  FD2075            mov.b   r5, [r7+]
  FFF0B53D  B00D              movu.b  10h+var_F[sp], r5
  FFF0B53F  FD2075            mov.b   r5, [r7+]
  FFF0B542  C10702            mov.b   10h+var_E[sp], [r7]
  FFF0B545  2E11              bra.b   loc_FFF0B556  ; XREF OUT: 0xFFF0B556:loc_FFF0B556
loc_FFF0B547:
  ; XREF IN: 0xFFF0B433(Code_Near_Jump)
  FFF0B547  710108            add     #10h+var_8, sp, r1
  FFF0B54A  0590E002          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF0B54E  B305              movu.b  10h+var_4[sp], r5
  FFF0B550  FD2075            mov.b   r5, [r7+]
  FFF0B553  C1070D            mov.b   10h+var_3[sp], [r7]
loc_FFF0B556:
  ; XREF IN: 0xFFF0B4A9(Code_Near_Jump), 0xFFF0B4C2(Code_Near_Jump), 0xFFF0B4DE(Code_Near_Jump), 0xFFF0B526(Code_Near_Jump), 0xFFF0B545(Code_Near_Jump)
  FFF0B556  6217              add     #1, r7
loc_FFF0B558:
  ; XREF IN: 0xFFF0B436(Code_Near_Jump), 0xFFF0B46F(Code_Near_Jump), 0xFFF0B4EE(Code_Near_Jump), 0xFFF0B50C(Code_Near_Jump)
  FFF0B558  EF71              mov.l   r7, r1
  FFF0B55A  3F6807            rtsd    #1Ch, r6-r8
