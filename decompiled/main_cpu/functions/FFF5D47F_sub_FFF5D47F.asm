; ============================================================================
; Function: sub_FFF5D47F
; Address:  0xFFF5D47F - 0xFFF5D5D6 (size=343 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5E8F5 (sub_FFF5E8ED) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF5CF0D (sub_FFF5CF0D) [Code_Near_Call]
;   -> 0xFFF61476 (sub_FFF61476) [Code_Near_Call]
;   -> 0xFFF5CFEE (sub_FFF5CFEE) [Code_Near_Call]
;   -> 0xFFF5D0E4 (sub_FFF5D0E4) [Code_Near_Call]
;   -> 0xFFF5CE63 (sub_FFF5CE63) [Code_Near_Call]
; ============================================================================

sub_FFF5D47F:
  ; XREF IN: 0xFFF5E8F5(Code_Near_Call)
  FFF5D47F  6E6C              pushm   r6-r12
  FFF5D481  720038FF          add     #-0C8h, sp, sp
  FFF5D485  EF16              mov.l   r1, r6
  FFF5D487  EF01              mov.l   sp, r1
  FFF5D489  3971F9            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5D48C  FBC2A0140000      mov.l   #byte_14A0, r12  ; XREF OUT: 0x000014A0:byte_14A0
  FFF5D492  ECC5              mov.l   [r12], r5
  FFF5D494  FB4210150000      mov.l   #byte_1510, r4  ; XREF OUT: 0x00001510:byte_1510
  FFF5D49A  6608              mov.l   #0, r8
  FFF5D49C  E44003            mov.l   [r4], 0C8h+var_BC[sp]
  FFF5D49F  7505FF            cmp     #-1, r5
  FFF5D4A2  2118              bne.b   loc_FFF5D4BA  ; XREF OUT: 0xFFF5D4BA:loc_FFF5D4BA
  FFF5D4A4  EF03              mov.l   sp, r3
  FFF5D4A6  FB22A0140000      mov.l   #byte_14A0, r2  ; XREF OUT: 0x000014A0:byte_14A0
  FFF5D4AC  EF61              mov.l   r6, r1
  FFF5D4AE  392F3F            bsr.w   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF5D4B1  395CFA            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D4B4  711800            add     #0, r1, r8
  FFF5D4B7  3B1401            bne.w   loc_FFF5D5CB  ; XREF OUT: 0xFFF5D5CB:loc_FFF5D5CB
loc_FFF5D4BA:
  ; XREF IN: 0xFFF5D4A2(Code_Near_Jump)
  FFF5D4BA  FBA23A150100      mov.l   #byte_1153A, r10  ; XREF OUT: 0x0001153A:byte_1153A
  FFF5D4C0  EFA5              mov.l   r10, r5
  FFF5D4C2  6644              mov.l   #4, r4
loc_FFF5D4C4:
  ; XREF IN: 0xFFF5D4CC(Code_Near_Jump)
  FFF5D4C4  F85400            mov.b   #0, [r5]
  FFF5D4C7  71551E            add     #1Eh, r5, r5
  FFF5D4CA  6014              sub     #1, r4
  FFF5D4CC  21F8              bne.b   loc_FFF5D4C4  ; XREF OUT: 0xFFF5D4C4:loc_FFF5D4C4
  FFF5D4CE  710538            add     #0C8h+var_90, sp, r5
  FFF5D4D1  A685              mov.l   r5, 0C8h+var_60[sp]
  FFF5D4D3  FB5238690000      mov.l   #byte_6938, r5  ; XREF OUT: 0x00006938:byte_6938
  FFF5D4D9  5C54              movu.w  [r5], r4
  FFF5D4DB  6609              mov.l   #0, r9
  FFF5D4DD  6104              cmp     #0, r4
  FFF5D4DF  201A              beq.b   loc_FFF5D4F9  ; XREF OUT: 0xFFF5D4F9:loc_FFF5D4F9
  FFF5D4E1  FB721C77F8FF      mov.l   #unk_FFF8771C, r7  ; XREF OUT: 0xFFF8771C:unk_FFF8771C
  FFF5D4E7  FDC245            shll    #2, r4, r5
  FFF5D4EA  FBB294140000      mov.l   #byte_1494, r11  ; XREF OUT: 0x00001494:byte_1494
  FFF5D4F0  AAFC              mov.l   2Ch[r7], r4
  FFF5D4F2  E3B5              mov.l   r5, [r11]
  FFF5D4F4  068445            cmp     [r4].l, r5
  FFF5D4F7  2912              blt.b   loc_FFF5D509  ; XREF OUT: 0xFFF5D509:loc_FFF5D509
loc_FFF5D4F9:
  ; XREF IN: 0xFFF5D4DF(Code_Near_Jump)
  FFF5D4F9  6605              mov.l   #0, r5
  FFF5D4FB  FBB294140000      mov.l   #byte_1494, r11  ; XREF OUT: 0x00001494:byte_1494
  FFF5D501  E3B5              mov.l   r5, [r11]
  FFF5D503  FB721C77F8FF      mov.l   #unk_FFF8771C, r7  ; XREF OUT: 0xFFF8771C:unk_FFF8771C
loc_FFF5D509:
  ; XREF IN: 0xFFF5D4F7(Code_Near_Jump)
  FFF5D509  71044C            add     #0C8h+var_7C, sp, r4
  FFF5D50C  E70427            mov.l   r4, 0C8h+var_2C[sp]
  FFF5D50F  6606              mov.l   #0, r6
loc_FFF5D511:
  ; XREF IN: 0xFFF5D5C1(Code_Near_Jump)
  FFF5D511  AAFC              mov.l   2Ch[r7], r4
  FFF5D513  068445            cmp     [r4].l, r5
  FFF5D516  2905              blt.b   loc_FFF5D51B  ; XREF OUT: 0xFFF5D51B:loc_FFF5D51B
  FFF5D518  38B300            bra.w   loc_FFF5D5CB  ; XREF OUT: 0xFFF5D5CB:loc_FFF5D5CB
loc_FFF5D51B:
  ; XREF IN: 0xFFF5D516(Code_Near_Jump)
  FFF5D51B  ABF4              mov.l   38h[r7], r4
  FFF5D51D  6C35              shll    #3, r5
  FFF5D51F  4B54              add     r5, r4
  FFF5D521  E44023            mov.l   [r4], 0C8h+var_3C[sp]
  FFF5D524  ECC1              mov.l   [r12], r1
  FFF5D526  F9053614          mov.w   #14h, 0C8h+var_5C[sp]
  FFF5D52A  710260            add     #0C8h+var_68, sp, r2
  FFF5D52D  39493F            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5D530  39DDF9            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D533  711800            add     #0, r1, r8
  FFF5D536  3B8E00            bne.w   loc_FFF5D5C4  ; XREF OUT: 0xFFF5D5C4:loc_FFF5D5C4
  FFF5D539  AE81              mov.l   0C8h+var_60[sp], r1
  FFF5D53B  5815              movu.b  [r1], r5
  FFF5D53D  6105              cmp     #0, r5
  FFF5D53F  2079              beq.b   loc_FFF5D5B8  ; XREF OUT: 0xFFF5D5B8:loc_FFF5D5B8
  FFF5D541  59056E            movu.b  0C8h+var_5A[sp], r5
  FFF5D544  6125              cmp     #2, r5
  FFF5D546  17                beq.s   loc_FFF5D54D  ; XREF OUT: 0xFFF5D54D:loc_FFF5D54D
  FFF5D547  6135              cmp     #3, r5
  FFF5D549  2030              beq.b   loc_FFF5D579  ; XREF OUT: 0xFFF5D579:loc_FFF5D579
  FFF5D54B  2E6D              bra.b   loc_FFF5D5B8  ; XREF OUT: 0xFFF5D5B8:loc_FFF5D5B8
loc_FFF5D54D:
  ; XREF IN: 0xFFF5D546(Code_Near_Jump)
  FFF5D54D  FB2290EFF9FF      mov.l   #unk_FFF9EF90, r2  ; XREF OUT: 0xFFF9EF90:unk_FFF9EF90
  FFF5D553  FB36FF            mov.l   #-1, r3
  FFF5D556  7F83              scmpu
  FFF5D558  2060              beq.b   loc_FFF5D5B8  ; XREF OUT: 0xFFF5D5B8:loc_FFF5D5B8
  FFF5D55A  AE81              mov.l   0C8h+var_60[sp], r1
  FFF5D55C  FB2292EFF9FF      mov.l   #unk_FFF9EF92, r2  ; XREF OUT: 0xFFF9EF92:unk_FFF9EF92
  FFF5D562  FB36FF            mov.l   #-1, r3
  FFF5D565  7F83              scmpu
  FFF5D567  2051              beq.b   loc_FFF5D5B8  ; XREF OUT: 0xFFF5D5B8:loc_FFF5D5B8
  FFF5D569  EF95              mov.l   r9, r5
  FFF5D56B  75151E            mul     #1Eh, r5
  FFF5D56E  FF21A5            add     r10, r5, r1
  FFF5D571  710260            add     #0C8h+var_68, sp, r2
  FFF5D574  397AFA            bsr.w   sub_FFF5CFEE  ; XREF OUT: 0xFFF5CFEE:sub_FFF5CFEE
  FFF5D577  2E3B              bra.b   loc_FFF5D5B2  ; XREF OUT: 0xFFF5D5B2:loc_FFF5D5B2
loc_FFF5D579:
  ; XREF IN: 0xFFF5D549(Code_Near_Jump)
  FFF5D579  E5002430          mov.l   0C8h+var_38[sp], 0C8h+var_8[sp]
  FFF5D57D  ECC1              mov.l   [r12], r1
  FFF5D57F  F9055014          mov.w   #14h, 0C8h+var_28[sp]
  FFF5D583  72029400          add     #0C8h+var_34, sp, r2
  FFF5D587  39EF3E            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5D58A  3983F9            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D58D  711800            add     #0, r1, r8
  FFF5D590  2128              bne.b   loc_FFF5D5B8  ; XREF OUT: 0xFFF5D5B8:loc_FFF5D5B8
  FFF5D592  5905A2            movu.b  0C8h+var_26[sp], r5
  FFF5D595  6125              cmp     #2, r5
  FFF5D597  2121              bne.b   loc_FFF5D5B8  ; XREF OUT: 0xFFF5D5B8:loc_FFF5D5B8
  FFF5D599  EF95              mov.l   r9, r5
  FFF5D59B  75151E            mul     #1Eh, r5
  FFF5D59E  FF26A5            add     r10, r5, r6
  FFF5D5A1  EF61              mov.l   r6, r1
  FFF5D5A3  72029400          add     #0C8h+var_34, sp, r2
  FFF5D5A7  3947FA            bsr.w   sub_FFF5CFEE  ; XREF OUT: 0xFFF5CFEE:sub_FFF5CFEE
  FFF5D5AA  EF61              mov.l   r6, r1
  FFF5D5AC  710260            add     #0C8h+var_68, sp, r2
  FFF5D5AF  3935FB            bsr.w   sub_FFF5D0E4  ; XREF OUT: 0xFFF5D0E4:sub_FFF5D0E4
loc_FFF5D5B2:
  ; XREF IN: 0xFFF5D577(Code_Near_Jump)
  FFF5D5B2  6219              add     #1, r9
  FFF5D5B4  5B99              movu.b  r9, r9
  FFF5D5B6  EF96              mov.l   r9, r6
loc_FFF5D5B8:
  ; XREF IN: 0xFFF5D53F(Code_Near_Jump), 0xFFF5D54B(Code_Near_Jump), 0xFFF5D558(Code_Near_Jump), 0xFFF5D567(Code_Near_Jump), 0xFFF5D590(Code_Near_Jump), 0xFFF5D597(Code_Near_Jump)
  FFF5D5B8  ECB5              mov.l   [r11], r5
  FFF5D5BA  6215              add     #1, r5
  FFF5D5BC  E3B5              mov.l   r5, [r11]
  FFF5D5BE  6146              cmp     #4, r6
  FFF5D5C0  11                beq.s   loc_FFF5D5C9  ; XREF OUT: 0xFFF5D5C9:loc_FFF5D5C9
  FFF5D5C1  3850FF            bra.w   loc_FFF5D511  ; XREF OUT: 0xFFF5D511:loc_FFF5D511
loc_FFF5D5C4:
  ; XREF IN: 0xFFF5D536(Code_Near_Jump)
  FFF5D5C4  76087EB9          cmp     #-4682h, r8
  FFF5D5C8  1B                bne.s   loc_FFF5D5CB  ; XREF OUT: 0xFFF5D5CB:loc_FFF5D5CB
loc_FFF5D5C9:
  ; XREF IN: 0xFFF5D5C0(Code_Near_Jump)
  FFF5D5C9  6608              mov.l   #0, r8
loc_FFF5D5CB:
  ; XREF IN: 0xFFF5D4B7(Code_Near_Jump), 0xFFF5D518(Code_Near_Jump), 0xFFF5D5C8(Code_Near_Jump)
  FFF5D5CB  754244            mov.l   #44h, r2 ; 'D'
  FFF5D5CE  EF81              mov.l   r8, r1
  FFF5D5D0  3993F8            bsr.w   sub_FFF5CE63  ; XREF OUT: 0xFFF5CE63:sub_FFF5CE63
  FFF5D5D3  3F6C39            rtsd    #0E4h, r6-r12
