; ============================================================================
; Function: sub_FFF5F3E3
; Address:  0xFFF5F3E3 - 0xFFF5F525 (size=322 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F731 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF61476 (sub_FFF61476) [Code_Near_Call]
;   -> 0xFFF5CF0D (sub_FFF5CF0D) [Code_Near_Call]
;   -> 0xFFF5D03E (sub_FFF5D03E) [Code_Near_Call]
;   -> 0xFFF5D1D9 (sub_FFF5D1D9) [Code_Near_Call]
;   -> 0xFFF1AF4C (sub_FFF1AF4C) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1AF11 (sub_FFF1AF11) [Code_Near_Call]
;   -> 0xFFF1AD00 (sub_FFF1AD00) [Code_Near_Call]
; ============================================================================

sub_FFF5F3E3:
  ; XREF IN: 0xFFF5F731(Code_Near_Call)
  FFF5F3E3  6E6C              pushm   r6-r12
  FFF5F3E5  720064FF          add     #-9Ch, sp, sp
  FFF5F3E9  FBB290140000      mov.l   #byte_1490, r11  ; XREF OUT: 0x00001490:byte_1490
  FFF5F3EF  6609              mov.l   #0, r9
  FFF5F3F1  ECB1              mov.l   [r11], r1
  FFF5F3F3  C70998            mov.b   r9, 9Ch+var_4[sp]
  FFF5F3F6  66F3              mov.l   #0Fh, r3
  FFF5F3F8  754220            mov.l   #20h, r2 ; ' '
  FFF5F3FB  7F88              sstr.b
  FFF5F3FD  EF01              mov.l   sp, r1
  FFF5F3FF  ECB8              mov.l   [r11], r8
  FFF5F401  05A97100          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF5F405  FB2249F0F9FF      mov.l   #aSet, r2; "SET"  ; XREF OUT: 0xFFF9F049:aSet
  FFF5F40B  6633              mov.l   #3, r3
  FFF5F40D  EF81              mov.l   r8, r1
  FFF5F40F  7F8F              smovf
  FFF5F411  6238              add     #3, r8
  FFF5F413  FB424DF0F9FF      mov.l   #a20_2, r4; "20"  ; XREF OUT: 0xFFF9F04D:a20_2
  FFF5F419  D048              mov.w   [r4], [r8]
  FFF5F41B  6228              add     #2, r8
  FFF5F41D  EF02              mov.l   sp, r2
  FFF5F41F  6633              mov.l   #3, r3
  FFF5F421  EF81              mov.l   r8, r1
  FFF5F423  05AFB8FB          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF5F427  6268              add     #6, r8
  FFF5F429  710508            add     #9Ch+var_94, sp, r5
  FFF5F42C  A68D              mov.l   r5, 9Ch+var_30[sp]
  FFF5F42E  E70925            mov.l   r9, 9Ch+var_8[sp]
  FFF5F431  FBA284EFF9FF      mov.l   #unk_FFF9EF84, r10  ; XREF OUT: 0xFFF9EF84:unk_FFF9EF84
  FFF5F437  FBC2A0140000      mov.l   #byte_14A0, r12  ; XREF OUT: 0x000014A0:byte_14A0
loc_FFF5F43D:
  ; XREF IN: 0xFFF5F45A(Code_Near_Jump), 0xFFF5F47F(Code_Near_Jump), 0xFFF5F484(Code_Near_Jump), 0xFFF5F48B(Code_Near_Jump), 0xFFF5F4A3(Code_Near_Jump), 0xFFF5F4C4(Code_Near_Jump), 0xFFF5F4D5(Code_Near_Jump), 0xFFF5F4E2(Code_Near_Jump)
  FFF5F43D  E5002524          mov.l   9Ch+var_8[sp], 9Ch+var_C[sp]
  FFF5F441  ECC1              mov.l   [r12], r1
  FFF5F443  F9053814          mov.w   #14h, 9Ch+var_2C[sp]
  FFF5F447  710264            add     #9Ch+var_38, sp, r2
  FFF5F44A  392C20            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5F44D  39C0DA            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5F450  6101              cmp     #0, r1
  FFF5F452  3B9300            bne.w   loc_FFF5F4E5  ; XREF OUT: 0xFFF5F4E5:loc_FFF5F4E5
  FFF5F455  590572            movu.b  9Ch+var_2A[sp], r5
  FFF5F458  6135              cmp     #3, r5
  FFF5F45A  21E3              bne.b   loc_FFF5F43D  ; XREF OUT: 0xFFF5F43D:loc_FFF5F43D
  FFF5F45C  71014C            add     #9Ch+var_50, sp, r1
  FFF5F45F  710208            add     #9Ch+var_94, sp, r2
  FFF5F462  754314            mov.l   #14h, r3
  FFF5F465  7F8F              smovf
  FFF5F467  710264            add     #9Ch+var_38, sp, r2
  FFF5F46A  E5002524          mov.l   9Ch+var_8[sp], 9Ch+var_C[sp]
  FFF5F46E  ECC1              mov.l   [r12], r1
  FFF5F470  DD0638            mov.w   9Ch+var_2C[sp], r6
  FFF5F473  F9053814          mov.w   #14h, 9Ch+var_2C[sp]
  FFF5F477  39FF1F            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5F47A  3993DA            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5F47D  6101              cmp     #0, r1
  FFF5F47F  21BE              bne.b   loc_FFF5F43D  ; XREF OUT: 0xFFF5F43D:loc_FFF5F43D
  FFF5F481  755612            cmp     #12h, r6
  FFF5F484  21B9              bne.b   loc_FFF5F43D  ; XREF OUT: 0xFFF5F43D:loc_FFF5F43D
  FFF5F486  590572            movu.b  9Ch+var_2A[sp], r5
  FFF5F489  6115              cmp     #1, r5
  FFF5F48B  21B2              bne.b   loc_FFF5F43D  ; XREF OUT: 0xFFF5F43D:loc_FFF5F43D
  FFF5F48D  710264            add     #9Ch+var_38, sp, r2
  FFF5F490  71011C            add     #9Ch+var_80, sp, r1
  FFF5F493  39ABDB            bsr.w   sub_FFF5D03E  ; XREF OUT: 0xFFF5D03E:sub_FFF5D03E
  FFF5F496  590330            movu.b  9Ch+var_6C[sp], r3
  FFF5F499  71011C            add     #9Ch+var_80, sp, r1
  FFF5F49C  EFA2              mov.l   r10, r2
  FFF5F49E  393BDD            bsr.w   sub_FFF5D1D9  ; XREF OUT: 0xFFF5D1D9:sub_FFF5D1D9
  FFF5F4A1  6101              cmp     #0, r1
  FFF5F4A3  209A              beq.b   loc_FFF5F43D  ; XREF OUT: 0xFFF5F43D:loc_FFF5F43D
  FFF5F4A5  66B7              mov.l   #0Bh, r7
  FFF5F4A7  71064C            add     #9Ch+var_50, sp, r6
loc_FFF5F4AA:
  ; XREF IN: 0xFFF5F4B5(Code_Near_Jump)
  FFF5F4AA  5861              movu.b  [r6], r1
  FFF5F4AC  05A0BAFB          bsr.a   sub_FFF1AF4C  ; XREF OUT: 0xFFF1AF4C:sub_FFF1AF4C
  FFF5F4B0  FD2061            mov.b   r1, [r6+]
  FFF5F4B3  6017              sub     #1, r7
  FFF5F4B5  21F5              bne.b   loc_FFF5F4AA  ; XREF OUT: 0xFFF5F4AA:loc_FFF5F4AA
  FFF5F4B7  ECB1              mov.l   [r11], r1
  FFF5F4B9  66B3              mov.l   #0Bh, r3
  FFF5F4BB  71024C            add     #9Ch+var_50, sp, r2
  FFF5F4BE  053DC101          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5F4C2  6101              cmp     #0, r1
  FFF5F4C4  3B79FF            bne.w   loc_FFF5F43D  ; XREF OUT: 0xFFF5F43D:loc_FFF5F43D
  FFF5F4C7  6623              mov.l   #2, r3
  FFF5F4C9  710160            add     #9Ch+var_3C, sp, r1
  FFF5F4CC  710258            add     #9Ch+var_44, sp, r2
  FFF5F4CF  0542BAFB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF5F4D3  6101              cmp     #0, r1
  FFF5F4D5  3B68FF            bne.w   loc_FFF5F43D  ; XREF OUT: 0xFFF5F43D:loc_FFF5F43D
  FFF5F4D8  590398            movu.b  9Ch+var_4[sp], r3
  FFF5F4DB  FC110360          max     9Ch+var_3C[sp], r3
  FFF5F4DF  C70398            mov.b   r3, 9Ch+var_4[sp]
  FFF5F4E2  385BFF            bra.w   loc_FFF5F43D  ; XREF OUT: 0xFFF5F43D:loc_FFF5F43D
loc_FFF5F4E5:
  ; XREF IN: 0xFFF5F452(Code_Near_Jump)
  FFF5F4E5  76017EB9          cmp     #-4682h, r1
  FFF5F4E9  14                beq.s   loc_FFF5F4ED  ; XREF OUT: 0xFFF5F4ED:loc_FFF5F4ED
  FFF5F4EA  FB96ED            mov.l   #-13h, r9
loc_FFF5F4ED:
  ; XREF IN: 0xFFF5F4E9(Code_Near_Jump)
  FFF5F4ED  76017EB9          cmp     #-4682h, r1
  FFF5F4F1  212F              bne.b   loc_FFF5F520  ; XREF OUT: 0xFFF5F520:loc_FFF5F520
  FFF5F4F3  ECB1              mov.l   [r11], r1
  FFF5F4F5  FB2250F0F9FF      mov.l   #aSet_0, r2; "Set"  ; XREF OUT: 0xFFF9F050:aSet_0
  FFF5F4FB  6633              mov.l   #3, r3
  FFF5F4FD  7F8F              smovf
  FFF5F4FF  590598            movu.b  9Ch+var_4[sp], r5
  FFF5F502  755563            cmp     #63h, r5 ; 'c'
  FFF5F505  16                beq.s   loc_FFF5F50B  ; XREF OUT: 0xFFF5F50B:loc_FFF5F50B
  FFF5F506  6215              add     #1, r5
  FFF5F508  C70598            mov.b   r5, 9Ch+var_4[sp]
loc_FFF5F50B:
  ; XREF IN: 0xFFF5F505(Code_Near_Jump)
  FFF5F50B  FB4254F0F9FF      mov.l   #asc_FFF9F054, r4; "_"  ; XREF OUT: 0xFFF9F054:asc_FFF9F054
  FFF5F511  C048              mov.b   [r4], [r8]
  FFF5F513  72029800          add     #9Ch+var_4, sp, r2
  FFF5F517  718101            add     #1, r8, r1
  FFF5F51A  6613              mov.l   #1, r3
  FFF5F51C  05E4B7FB          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
loc_FFF5F520:
  ; XREF IN: 0xFFF5F4F1(Code_Near_Jump)
  FFF5F520  EF91              mov.l   r9, r1
  FFF5F522  3F6C2E            rtsd    #0B8h, r6-r12
