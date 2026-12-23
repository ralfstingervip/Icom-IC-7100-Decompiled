; ============================================================================
; Function: sub_FFF5D22B
; Address:  0xFFF5D22B - 0xFFF5D47F (size=596 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5E84B (sub_FFF5E825) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF5CF0D (sub_FFF5CF0D) [Code_Near_Call]
;   -> 0xFFF6149E (sub_FFF6149E) [Code_Near_Call]
;   -> 0xFFF61476 (sub_FFF61476) [Code_Near_Call]
;   -> 0xFFF5D03E (sub_FFF5D03E) [Code_Near_Call]
;   -> 0xFFF5D1D9 (sub_FFF5D1D9) [Code_Near_Call]
;   -> 0xFFF5D0D0 (sub_FFF5D0D0) [Code_Near_Call]
;   -> 0xFFF5CE63 (sub_FFF5CE63) [Code_Near_Call]
; ============================================================================

sub_FFF5D22B:
  ; XREF IN: 0xFFF5E84B(Code_Near_Call)
  FFF5D22B  6E6D              pushm   r6-r13
  FFF5D22D  720008FF          add     #-0F8h, sp, sp
  FFF5D231  EF16              mov.l   r1, r6
  FFF5D233  EF01              mov.l   sp, r1
  FFF5D235  EF2C              mov.l   r2, r12
  FFF5D237  39C3FB            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5D23A  FB72A0140000      mov.l   #byte_14A0, r7  ; XREF OUT: 0x000014A0:byte_14A0
  FFF5D240  EC75              mov.l   [r7], r5
  FFF5D242  660B              mov.l   #0, r11
  FFF5D244  FB4210150000      mov.l   #byte_1510, r4  ; XREF OUT: 0x00001510:byte_1510
  FFF5D24A  EFBD              mov.l   r11, r13
  FFF5D24C  E44003            mov.l   [r4], 0F8h+var_EC[sp]
  FFF5D24F  7505FF            cmp     #-1, r5
  FFF5D252  2128              bne.b   loc_FFF5D27A  ; XREF OUT: 0xFFF5D27A:loc_FFF5D27A
  FFF5D254  EF03              mov.l   sp, r3
  FFF5D256  FB22A0140000      mov.l   #byte_14A0, r2  ; XREF OUT: 0x000014A0:byte_14A0
  FFF5D25C  EF61              mov.l   r6, r1
  FFF5D25E  397F41            bsr.w   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF5D261  39ACFC            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D264  711B00            add     #0, r1, r11
  FFF5D267  3B0D02            bne.w   loc_FFF5D474  ; XREF OUT: 0xFFF5D474:loc_FFF5D474
  FFF5D26A  EF02              mov.l   sp, r2
  FFF5D26C  EF61              mov.l   r6, r1
  FFF5D26E  393042            bsr.w   sub_FFF6149E  ; XREF OUT: 0xFFF6149E:sub_FFF6149E
  FFF5D271  399CFC            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D274  711B00            add     #0, r1, r11
  FFF5D277  3BFD01            bne.w   loc_FFF5D474  ; XREF OUT: 0xFFF5D474:loc_FFF5D474
loc_FFF5D27A:
  ; XREF IN: 0xFFF5D252(Code_Near_Jump)
  FFF5D27A  6644              mov.l   #4, r4
  FFF5D27C  FB5260130000      mov.l   #byte_1360, r5  ; XREF OUT: 0x00001360:byte_1360
loc_FFF5D282:
  ; XREF IN: 0xFFF5D28A(Code_Near_Jump)
  FFF5D282  F85400            mov.b   #0, [r5]
  FFF5D285  715530            add     #30h, r5, r5 ; '0'
  FFF5D288  6014              sub     #1, r4
  FFF5D28A  21F8              bne.b   loc_FFF5D282  ; XREF OUT: 0xFFF5D282:loc_FFF5D282
  FFF5D28C  710538            add     #0F8h+var_C0, sp, r5
  FFF5D28F  E70526            mov.l   r5, 0F8h+var_60[sp]
  FFF5D292  FB5238690000      mov.l   #byte_6938, r5  ; XREF OUT: 0x00006938:byte_6938
  FFF5D298  5C53              movu.w  [r5], r3
  FFF5D29A  6103              cmp     #0, r3
  FFF5D29C  202C              beq.b   loc_FFF5D2C8  ; XREF OUT: 0xFFF5D2C8:loc_FFF5D2C8
  FFF5D29E  FB4287160100      mov.l   #byte_11687, r4  ; XREF OUT: 0x00011687:byte_11687
  FFF5D2A4  5844              movu.b  [r4], r4
  FFF5D2A6  7135FF            add     #-1, r3, r5
  FFF5D2A9  FB3286160100      mov.l   #byte_11686, r3  ; XREF OUT: 0x00011686:byte_11686
  FFF5D2AF  5833              movu.b  [r3], r3
  FFF5D2B1  4F54              mul     r5, r4
  FFF5D2B3  4B43              add     r4, r3
  FFF5D2B5  FB5294140000      mov.l   #byte_1494, r5  ; XREF OUT: 0x00001494:byte_1494
  FFF5D2BB  FB422C140000      mov.l   #byte_142C, r4  ; XREF OUT: 0x0000142C:byte_142C
  FFF5D2C1  E353              mov.l   r3, [r5]
  FFF5D2C3  068443            cmp     [r4].l, r3
  FFF5D2C6  290C              blt.b   loc_FFF5D2D2  ; XREF OUT: 0xFFF5D2D2:loc_FFF5D2D2
loc_FFF5D2C8:
  ; XREF IN: 0xFFF5D29C(Code_Near_Jump)
  FFF5D2C8  6603              mov.l   #0, r3
  FFF5D2CA  FB5294140000      mov.l   #byte_1494, r5  ; XREF OUT: 0x00001494:byte_1494
  FFF5D2D0  E353              mov.l   r3, [r5]
loc_FFF5D2D2:
  ; XREF IN: 0xFFF5D2C6(Code_Near_Jump)
  FFF5D2D2  71054C            add     #0F8h+var_AC, sp, r5
  FFF5D2D5  E70533            mov.l   r5, 0F8h+var_2C[sp]
  FFF5D2D8  FB9280EFF9FF      mov.l   #unk_FFF9EF80, r9  ; XREF OUT: 0xFFF9EF80:unk_FFF9EF80
  FFF5D2DE  FB7284EFF9FF      mov.l   #unk_FFF9EF84, r7  ; XREF OUT: 0xFFF9EF84:unk_FFF9EF84
  FFF5D2E4  FB8288EFF9FF      mov.l   #unk_FFF9EF88, r8  ; XREF OUT: 0xFFF9EF88:unk_FFF9EF88
  FFF5D2EA  FBA28CEFF9FF      mov.l   #unk_FFF9EF8C, r10  ; XREF OUT: 0xFFF9EF8C:unk_FFF9EF8C
  FFF5D2F0  5BCC              movu.b  r12, r12
  FFF5D2F2  6606              mov.l   #0, r6
loc_FFF5D2F4:
  ; XREF IN: 0xFFF5D46A(Code_Near_Jump)
  FFF5D2F4  FB422C140000      mov.l   #byte_142C, r4  ; XREF OUT: 0x0000142C:byte_142C
  FFF5D2FA  068443            cmp     [r4].l, r3
  FFF5D2FD  2905              blt.b   loc_FFF5D302  ; XREF OUT: 0xFFF5D302:loc_FFF5D302
  FFF5D2FF  387501            bra.w   loc_FFF5D474  ; XREF OUT: 0xFFF5D474:loc_FFF5D474
loc_FFF5D302:
  ; XREF IN: 0xFFF5D2FD(Code_Near_Jump)
  FFF5D302  FBE225160100      mov.l   #byte_11625, r14  ; XREF OUT: 0x00011625:byte_11625
  FFF5D308  58E5              movu.b  [r14], r5
  FFF5D30A  6125              cmp     #2, r5
  FFF5D30C  2114              bne.b   loc_FFF5D320  ; XREF OUT: 0xFFF5D320:loc_FFF5D320
  FFF5D30E  EF35              mov.l   r3, r5
  FFF5D310  FB4220350007      mov.l   #7003520h, r4
  FFF5D316  751514            mul     #14h, r5
  FFF5D319  4B54              add     r5, r4
  FFF5D31B  E4402F            mov.l   [r4], 0F8h+var_3C[sp]
  FFF5D31E  2E0F              bra.b   loc_FFF5D32D  ; XREF OUT: 0xFFF5D32D:loc_FFF5D32D
loc_FFF5D320:
  ; XREF IN: 0xFFF5D30C(Code_Near_Jump)
  FFF5D320  FB52A00F0007      mov.l   #7000FA0h, r5
  FFF5D326  6C33              shll    #3, r3
  FFF5D328  4B35              add     r3, r5
  FFF5D32A  E4502F            mov.l   [r5], 0F8h+var_3C[sp]
loc_FFF5D32D:
  ; XREF IN: 0xFFF5D31E(Code_Near_Jump)
  FFF5D32D  FBB2A0140000      mov.l   #byte_14A0, r11  ; XREF OUT: 0x000014A0:byte_14A0
  FFF5D333  ECB1              mov.l   [r11], r1
  FFF5D335  F9054E14          mov.w   #14h, 0F8h+var_5C[sp]
  FFF5D339  72029000          add     #0F8h+var_68, sp, r2
  FFF5D33D  393941            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5D340  39CDFB            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D343  711B00            add     #0, r1, r11
  FFF5D346  3B2701            bne.w   loc_FFF5D46D  ; XREF OUT: 0xFFF5D46D:loc_FFF5D46D
  FFF5D349  ED0326            mov.l   0F8h+var_60[sp], r3
  FFF5D34C  5835              movu.b  [r3], r5
  FFF5D34E  6105              cmp     #0, r5
  FFF5D350  3A0B01            beq.w   loc_FFF5D45B  ; XREF OUT: 0xFFF5D45B:loc_FFF5D45B
  FFF5D353  59059E            movu.b  0F8h+var_5A[sp], r5
  FFF5D356  6115              cmp     #1, r5
  FFF5D358  10                beq.s   loc_FFF5D360  ; XREF OUT: 0xFFF5D360:loc_FFF5D360
  FFF5D359  6135              cmp     #3, r5
  FFF5D35B  2069              beq.b   loc_FFF5D3C4  ; XREF OUT: 0xFFF5D3C4:loc_FFF5D3C4
  FFF5D35D  38FE00            bra.w   loc_FFF5D45B  ; XREF OUT: 0xFFF5D45B:loc_FFF5D45B
loc_FFF5D360:
  ; XREF IN: 0xFFF5D358(Code_Near_Jump)
  FFF5D360  72029000          add     #0F8h+var_68, sp, r2
  FFF5D364  710160            add     #0F8h+var_98, sp, r1
  FFF5D367  39D7FC            bsr.w   sub_FFF5D03E  ; XREF OUT: 0xFFF5D03E:sub_FFF5D03E
  FFF5D36A  FBE225160100      mov.l   #byte_11625, r14  ; XREF OUT: 0x00011625:byte_11625
  FFF5D370  58E5              movu.b  [r14], r5
  FFF5D372  6115              cmp     #1, r5
  FFF5D374  18                bne.s   loc_FFF5D37C  ; XREF OUT: 0xFFF5D37C:loc_FFF5D37C
  FFF5D375  710160            add     #0F8h+var_98, sp, r1
  FFF5D378  EF92              mov.l   r9, r2
  FFF5D37A  2E22              bra.b   loc_FFF5D39C  ; XREF OUT: 0xFFF5D39C:loc_FFF5D39C
loc_FFF5D37C:
  ; XREF IN: 0xFFF5D374(Code_Near_Jump)
  FFF5D37C  6125              cmp     #2, r5
  FFF5D37E  18                bne.s   loc_FFF5D386  ; XREF OUT: 0xFFF5D386:loc_FFF5D386
  FFF5D37F  710160            add     #0F8h+var_98, sp, r1
  FFF5D382  EF72              mov.l   r7, r2
  FFF5D384  2E18              bra.b   loc_FFF5D39C  ; XREF OUT: 0xFFF5D39C:loc_FFF5D39C
loc_FFF5D386:
  ; XREF IN: 0xFFF5D37E(Code_Near_Jump)
  FFF5D386  6135              cmp     #3, r5
  FFF5D388  18                bne.s   loc_FFF5D390  ; XREF OUT: 0xFFF5D390:loc_FFF5D390
  FFF5D389  710160            add     #0F8h+var_98, sp, r1
  FFF5D38C  EF82              mov.l   r8, r2
  FFF5D38E  2E0E              bra.b   loc_FFF5D39C  ; XREF OUT: 0xFFF5D39C:loc_FFF5D39C
loc_FFF5D390:
  ; XREF IN: 0xFFF5D388(Code_Near_Jump)
  FFF5D390  6155              cmp     #5, r5
  FFF5D392  15                beq.s   loc_FFF5D397  ; XREF OUT: 0xFFF5D397:loc_FFF5D397
  FFF5D393  6165              cmp     #6, r5
  FFF5D395  2110              bne.b   loc_FFF5D3A5  ; XREF OUT: 0xFFF5D3A5:loc_FFF5D3A5
loc_FFF5D397:
  ; XREF IN: 0xFFF5D392(Code_Near_Jump)
  FFF5D397  710160            add     #0F8h+var_98, sp, r1
  FFF5D39A  EFA2              mov.l   r10, r2
loc_FFF5D39C:
  ; XREF IN: 0xFFF5D37A(Code_Near_Jump), 0xFFF5D384(Code_Near_Jump), 0xFFF5D38E(Code_Near_Jump)
  FFF5D39C  590374            movu.b  0F8h+var_84[sp], r3
  FFF5D39F  393AFE            bsr.w   sub_FFF5D1D9  ; XREF OUT: 0xFFF5D1D9:sub_FFF5D1D9
  FFF5D3A2  EF15              mov.l   r1, r5
  FFF5D3A4  0B                bra.s   loc_FFF5D3A7  ; XREF OUT: 0xFFF5D3A7:loc_FFF5D3A7
loc_FFF5D3A5:
  ; XREF IN: 0xFFF5D395(Code_Near_Jump)
  FFF5D3A5  6615              mov.l   #1, r5
loc_FFF5D3A7:
  ; XREF IN: 0xFFF5D3A4(Code_Near_Jump)
  FFF5D3A7  6105              cmp     #0, r5
  FFF5D3A9  3AB200            beq.w   loc_FFF5D45B  ; XREF OUT: 0xFFF5D45B:loc_FFF5D45B
  FFF5D3AC  EFD5              mov.l   r13, r5
  FFF5D3AE  FB1260130000      mov.l   #byte_1360, r1  ; XREF OUT: 0x00001360:byte_1360
  FFF5D3B4  751530            mul     #30h, r5 ; '0'
  FFF5D3B7  4B51              add     r5, r1
  FFF5D3B9  710260            add     #0F8h+var_98, sp, r2
  FFF5D3BC  754330            mov.l   #30h, r3 ; '0'
  FFF5D3BF  7F8F              smovf
  FFF5D3C1  389400            bra.w   loc_FFF5D455  ; XREF OUT: 0xFFF5D455:loc_FFF5D455
loc_FFF5D3C4:
  ; XREF IN: 0xFFF5D35B(Code_Near_Jump)
  FFF5D3C4  E500303C          mov.l   0F8h+var_38[sp], 0F8h+var_8[sp]
  FFF5D3C8  FBB2A0140000      mov.l   #byte_14A0, r11  ; XREF OUT: 0x000014A0:byte_14A0
  FFF5D3CE  ECB1              mov.l   [r11], r1
  FFF5D3D0  F9056814          mov.w   #14h, 0F8h+var_28[sp]
  FFF5D3D4  7202C400          add     #0F8h+var_34, sp, r2
  FFF5D3D8  399E40            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5D3DB  3932FB            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D3DE  711B00            add     #0, r1, r11
  FFF5D3E1  217A              bne.b   loc_FFF5D45B  ; XREF OUT: 0xFFF5D45B:loc_FFF5D45B
  FFF5D3E3  5905D2            movu.b  0F8h+var_26[sp], r5
  FFF5D3E6  6115              cmp     #1, r5
  FFF5D3E8  2173              bne.b   loc_FFF5D45B  ; XREF OUT: 0xFFF5D45B:loc_FFF5D45B
  FFF5D3EA  7202C400          add     #0F8h+var_34, sp, r2
  FFF5D3EE  710160            add     #0F8h+var_98, sp, r1
  FFF5D3F1  394DFC            bsr.w   sub_FFF5D03E  ; XREF OUT: 0xFFF5D03E:sub_FFF5D03E
  FFF5D3F4  FBE225160100      mov.l   #byte_11625, r14  ; XREF OUT: 0x00011625:byte_11625
  FFF5D3FA  58E5              movu.b  [r14], r5
  FFF5D3FC  6115              cmp     #1, r5
  FFF5D3FE  18                bne.s   loc_FFF5D406  ; XREF OUT: 0xFFF5D406:loc_FFF5D406
  FFF5D3FF  710160            add     #0F8h+var_98, sp, r1
  FFF5D402  EF92              mov.l   r9, r2
  FFF5D404  2E22              bra.b   loc_FFF5D426  ; XREF OUT: 0xFFF5D426:loc_FFF5D426
loc_FFF5D406:
  ; XREF IN: 0xFFF5D3FE(Code_Near_Jump)
  FFF5D406  6125              cmp     #2, r5
  FFF5D408  18                bne.s   loc_FFF5D410  ; XREF OUT: 0xFFF5D410:loc_FFF5D410
  FFF5D409  710160            add     #0F8h+var_98, sp, r1
  FFF5D40C  EF72              mov.l   r7, r2
  FFF5D40E  2E18              bra.b   loc_FFF5D426  ; XREF OUT: 0xFFF5D426:loc_FFF5D426
loc_FFF5D410:
  ; XREF IN: 0xFFF5D408(Code_Near_Jump)
  FFF5D410  6135              cmp     #3, r5
  FFF5D412  18                bne.s   loc_FFF5D41A  ; XREF OUT: 0xFFF5D41A:loc_FFF5D41A
  FFF5D413  710160            add     #0F8h+var_98, sp, r1
  FFF5D416  EF82              mov.l   r8, r2
  FFF5D418  2E0E              bra.b   loc_FFF5D426  ; XREF OUT: 0xFFF5D426:loc_FFF5D426
loc_FFF5D41A:
  ; XREF IN: 0xFFF5D412(Code_Near_Jump)
  FFF5D41A  6155              cmp     #5, r5
  FFF5D41C  15                beq.s   loc_FFF5D421  ; XREF OUT: 0xFFF5D421:loc_FFF5D421
  FFF5D41D  6165              cmp     #6, r5
  FFF5D41F  2110              bne.b   loc_FFF5D42F  ; XREF OUT: 0xFFF5D42F:loc_FFF5D42F
loc_FFF5D421:
  ; XREF IN: 0xFFF5D41C(Code_Near_Jump)
  FFF5D421  710160            add     #0F8h+var_98, sp, r1
  FFF5D424  EFA2              mov.l   r10, r2
loc_FFF5D426:
  ; XREF IN: 0xFFF5D404(Code_Near_Jump), 0xFFF5D40E(Code_Near_Jump), 0xFFF5D418(Code_Near_Jump)
  FFF5D426  590374            movu.b  0F8h+var_84[sp], r3
  FFF5D429  39B0FD            bsr.w   sub_FFF5D1D9  ; XREF OUT: 0xFFF5D1D9:sub_FFF5D1D9
  FFF5D42C  EF15              mov.l   r1, r5
  FFF5D42E  0B                bra.s   loc_FFF5D431  ; XREF OUT: 0xFFF5D431:loc_FFF5D431
loc_FFF5D42F:
  ; XREF IN: 0xFFF5D41F(Code_Near_Jump)
  FFF5D42F  6615              mov.l   #1, r5
loc_FFF5D431:
  ; XREF IN: 0xFFF5D42E(Code_Near_Jump)
  FFF5D431  6105              cmp     #0, r5
  FFF5D433  2028              beq.b   loc_FFF5D45B  ; XREF OUT: 0xFFF5D45B:loc_FFF5D45B
  FFF5D435  EFD5              mov.l   r13, r5
  FFF5D437  FB6260130000      mov.l   #byte_1360, r6  ; XREF OUT: 0x00001360:byte_1360
  FFF5D43D  751530            mul     #30h, r5 ; '0'
  FFF5D440  4B56              add     r5, r6
  FFF5D442  710260            add     #0F8h+var_98, sp, r2
  FFF5D445  EF61              mov.l   r6, r1
  FFF5D447  754330            mov.l   #30h, r3 ; '0'
  FFF5D44A  7F8F              smovf
  FFF5D44C  EF61              mov.l   r6, r1
  FFF5D44E  72029000          add     #0F8h+var_68, sp, r2
  FFF5D452  397EFC            bsr.w   sub_FFF5D0D0  ; XREF OUT: 0xFFF5D0D0:sub_FFF5D0D0
loc_FFF5D455:
  ; XREF IN: 0xFFF5D3C1(Code_Near_Jump)
  FFF5D455  621D              add     #1, r13
  FFF5D457  5BDD              movu.b  r13, r13
  FFF5D459  EFD6              mov.l   r13, r6
loc_FFF5D45B:
  ; XREF IN: 0xFFF5D350(Code_Near_Jump), 0xFFF5D35D(Code_Near_Jump), 0xFFF5D3A9(Code_Near_Jump), 0xFFF5D3E1(Code_Near_Jump), 0xFFF5D3E8(Code_Near_Jump), 0xFFF5D433(Code_Near_Jump)
  FFF5D45B  FB5294140000      mov.l   #byte_1494, r5  ; XREF OUT: 0x00001494:byte_1494
  FFF5D461  EC53              mov.l   [r5], r3
  FFF5D463  6213              add     #1, r3
  FFF5D465  E353              mov.l   r3, [r5]
  FFF5D467  47C6              cmp     r12, r6
  FFF5D469  11                beq.s   loc_FFF5D472  ; XREF OUT: 0xFFF5D472:loc_FFF5D472
  FFF5D46A  388AFE            bra.w   loc_FFF5D2F4  ; XREF OUT: 0xFFF5D2F4:loc_FFF5D2F4
loc_FFF5D46D:
  ; XREF IN: 0xFFF5D346(Code_Near_Jump)
  FFF5D46D  760B7EB9          cmp     #-4682h, r11
  FFF5D471  1B                bne.s   loc_FFF5D474  ; XREF OUT: 0xFFF5D474:loc_FFF5D474
loc_FFF5D472:
  ; XREF IN: 0xFFF5D469(Code_Near_Jump)
  FFF5D472  660B              mov.l   #0, r11
loc_FFF5D474:
  ; XREF IN: 0xFFF5D267(Code_Near_Jump), 0xFFF5D277(Code_Near_Jump), 0xFFF5D2FF(Code_Near_Jump), 0xFFF5D471(Code_Near_Jump)
  FFF5D474  754244            mov.l   #44h, r2 ; 'D'
  FFF5D477  EFB1              mov.l   r11, r1
  FFF5D479  39EAF9            bsr.w   sub_FFF5CE63  ; XREF OUT: 0xFFF5CE63:sub_FFF5CE63
  FFF5D47C  3F6D46            rtsd    #118h, r6-r13
