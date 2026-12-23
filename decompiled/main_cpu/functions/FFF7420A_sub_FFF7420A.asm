; ============================================================================
; Function: sub_FFF7420A
; Address:  0xFFF7420A - 0xFFF745AD (size=931 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF74FAA (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF75045 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF753D7 (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF754E3 (sub_FFF754AE) [Code_Near_Call]
; Callees (15):
;   -> 0xFFF71DA8 (sub_FFF71DA8) [Code_Near_Call]
;   -> 0xFFF73B60 (sub_FFF73B60) [Code_Near_Call]
;   -> 0xFFF1AF4C (sub_FFF1AF4C) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF73FA3 (sub_FFF73FA3) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
;   -> 0xFFF724C0 (sub_FFF724C0) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF77733 (sub_FFF77733) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF7248E (sub_FFF7248E) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF72526 (sub_FFF72526) [Code_Near_Call]
;   -> 0xFFF724AE (sub_FFF724AE) [Code_Near_Call]
; Strings referenced (6):
;   0xFFF9F7AD: 'IC-7100'
;   0xFFF9F7B5: 'Voice'
;   0xFFF9F7BF: 'RxLog'
;   0xFFF9F7C5: 'QsoLog'
;   0xFFF9F7CC: 'Decode'
;   0xFFF9F7D3: 'Rtty'
; ============================================================================

sub_FFF7420A:
  ; XREF IN: 0xFFF74FAA(Code_Near_Call), 0xFFF75045(Code_Near_Call), 0xFFF753D7(Code_Near_Call), 0xFFF754E3(Code_Near_Call), 0xFFF87E08(Data_Offset)
  FFF7420A  6E6D              pushm   r6-r13
  FFF7420C  72007CFF          add     #-84h, sp, sp
  FFF74210  A704              mov.l   r4, 84h+var_14[sp]
  FFF74212  FB42D42B0000      mov.l   #byte_2BD4, r4  ; XREF OUT: 0x00002BD4:byte_2BD4
  FFF74218  EC45              mov.l   [r4], r5
  FFF7421A  6609              mov.l   #0, r9
  FFF7421C  EF2A              mov.l   r2, r10
  FFF7421E  EF1B              mov.l   r1, r11
  FFF74220  E7091B            mov.l   r9, 84h+var_18[sp]
  FFF74223  FBC6FF            mov.l   #-1, r12
  FFF74226  E7091D            mov.l   r9, 84h+var_10[sp]
  FFF74229  6105              cmp     #0, r5
  FFF7422B  1C                bne.s   loc_FFF7422F  ; XREF OUT: 0xFFF7422F:loc_FFF7422F
  FFF7422C  397CDB            bsr.w   sub_FFF71DA8  ; XREF OUT: 0xFFF71DA8:sub_FFF71DA8
loc_FFF7422F:
  ; XREF IN: 0xFFF7422B(Code_Near_Jump)
  FFF7422F  EF02              mov.l   sp, r2
  FFF74231  EFA1              mov.l   r10, r1
  FFF74233  392DF9            bsr.w   sub_FFF73B60  ; XREF OUT: 0xFFF73B60:sub_FFF73B60
  FFF74236  AF05              mov.l   84h+var_14[sp], r5
  FFF74238  A781              mov.l   r1, 84h+var_C[sp]
  FFF7423A  6105              cmp     #0, r5
  FFF7423C  16                beq.s   loc_FFF74242  ; XREF OUT: 0xFFF74242:loc_FFF74242
  FFF7423D  AF05              mov.l   84h+var_14[sp], r5
  FFF7423F  F85600            mov.l   #0, [r5]
loc_FFF74242:
  ; XREF IN: 0xFFF7423C(Code_Near_Jump)
  FFF74242  6605              mov.l   #0, r5
  FFF74244  A285              mov.l   r5, 84h+var_5C[sp]
  FFF74246  A305              mov.l   r5, 84h+var_54[sp]
  FFF74248  EDB50D            mov.l   34h[r11], r5
  FFF7424B  ED0D2C            mov.l   84h+arg_8[sp], r13
  FFF7424E  E5501E1F          mov.l   78h[r5], 84h+var_8[sp]
  FFF74252  58D5              movu.b  [r13], r5
  FFF74254  6105              cmp     #0, r5
  FFF74256  3B3803            bne.w   loc_FFF7458E  ; XREF OUT: 0xFFF7458E:loc_FFF7458E
  FFF74259  710510            add     #84h+var_74, sp, r5
  FFF7425C  A405              mov.l   r5, 84h+var_44[sp]
  FFF7425E  F9052214          mov.w   #14h, 84h+var_40[sp]
  FFF74262  FB22ADF7F9FF      mov.l   #aIc7100, r2; "IC-7100"  ; XREF OUT: 0xFFF9F7AD:aIc7100
  FFF74268  FB36FF            mov.l   #-1, r3
  FFF7426B  EFA1              mov.l   r10, r1
  FFF7426D  7F83              scmpu
  FFF7426F  18                bne.s   loc_FFF74277  ; XREF OUT: 0xFFF74277:loc_FFF74277
  FFF74270  E5D00519          mov.l   14h[r13], 84h+var_20[sp]
  FFF74274  38FD00            bra.w   locret_FFF74371  ; XREF OUT: 0xFFF74371:locret_FFF74371
loc_FFF74277:
  ; XREF IN: 0xFFF7426F(Code_Near_Jump)
  FFF74277  FB22B5F7F9FF      mov.l   #aVoice, r2; "Voice"  ; XREF OUT: 0xFFF9F7B5:aVoice
  FFF7427D  FB36FF            mov.l   #-1, r3
  FFF74280  EFA1              mov.l   r10, r1
  FFF74282  7F83              scmpu
  FFF74284  18                bne.s   loc_FFF7428C  ; XREF OUT: 0xFFF7428C:loc_FFF7428C
  FFF74285  E5D00719          mov.l   1Ch[r13], 84h+var_20[sp]
  FFF74289  38E800            bra.w   locret_FFF74371  ; XREF OUT: 0xFFF74371:locret_FFF74371
loc_FFF7428C:
  ; XREF IN: 0xFFF74284(Code_Near_Jump)
  FFF7428C  FB22BBF7F9FF      mov.l   #aGps, r2; "Gps"  ; XREF OUT: 0xFFF9F7BB:aGps
  FFF74292  FB36FF            mov.l   #-1, r3
  FFF74295  EFA1              mov.l   r10, r1
  FFF74297  7F83              scmpu
  FFF74299  18                bne.s   loc_FFF742A1  ; XREF OUT: 0xFFF742A1:loc_FFF742A1
  FFF7429A  E5D00619          mov.l   18h[r13], 84h+var_20[sp]
  FFF7429E  38D300            bra.w   locret_FFF74371  ; XREF OUT: 0xFFF74371:locret_FFF74371
loc_FFF742A1:
  ; XREF IN: 0xFFF74299(Code_Near_Jump)
  FFF742A1  FB22BFF7F9FF      mov.l   #aRxlog, r2; "RxLog"  ; XREF OUT: 0xFFF9F7BF:aRxlog
  FFF742A7  FB36FF            mov.l   #-1, r3
  FFF742AA  EFA1              mov.l   r10, r1
  FFF742AC  7F83              scmpu
  FFF742AE  18                bne.s   loc_FFF742B6  ; XREF OUT: 0xFFF742B6:loc_FFF742B6
  FFF742AF  E5D00A19          mov.l   28h[r13], 84h+var_20[sp]
  FFF742B3  38BE00            bra.w   locret_FFF74371  ; XREF OUT: 0xFFF74371:locret_FFF74371
loc_FFF742B6:
  ; XREF IN: 0xFFF742AE(Code_Near_Jump)
  FFF742B6  FB22C5F7F9FF      mov.l   #aQsolog, r2; "QsoLog"  ; XREF OUT: 0xFFF9F7C5:aQsolog
  FFF742BC  FB36FF            mov.l   #-1, r3
  FFF742BF  EFA1              mov.l   r10, r1
  FFF742C1  7F83              scmpu
  FFF742C3  18                bne.s   loc_FFF742CB  ; XREF OUT: 0xFFF742CB:loc_FFF742CB
  FFF742C4  E5D00B19          mov.l   2Ch[r13], 84h+var_20[sp]
  FFF742C8  38A900            bra.w   locret_FFF74371  ; XREF OUT: 0xFFF74371:locret_FFF74371
loc_FFF742CB:
  ; XREF IN: 0xFFF742C3(Code_Near_Jump)
  FFF742CB  FB22CCF7F9FF      mov.l   #aDecode, r2; "Decode"  ; XREF OUT: 0xFFF9F7CC:aDecode
  FFF742D1  FB36FF            mov.l   #-1, r3
  FFF742D4  EFA1              mov.l   r10, r1
  FFF742D6  7F83              scmpu
  FFF742D8  18                bne.s   loc_FFF742E0  ; XREF OUT: 0xFFF742E0:loc_FFF742E0
  FFF742D9  E5D00C19          mov.l   30h[r13], 84h+var_20[sp]
  FFF742DD  389400            bra.w   locret_FFF74371  ; XREF OUT: 0xFFF74371:locret_FFF74371
loc_FFF742E0:
  ; XREF IN: 0xFFF742D8(Code_Near_Jump)
  FFF742E0  FB22D3F7F9FF      mov.l   #aRtty_1, r2; "Rtty"  ; XREF OUT: 0xFFF9F7D3:aRtty_1
  FFF742E6  FB36FF            mov.l   #-1, r3
  FFF742E9  EFA1              mov.l   r10, r1
  FFF742EB  7F83              scmpu
  FFF742ED  18                bne.s   loc_FFF742F5  ; XREF OUT: 0xFFF742F5:loc_FFF742F5
  FFF742EE  E5D00D19          mov.l   34h[r13], 84h+var_20[sp]
  FFF742F2  387F00            bra.w   locret_FFF74371  ; XREF OUT: 0xFFF74371:locret_FFF74371
loc_FFF742F5:
  ; XREF IN: 0xFFF742ED(Code_Near_Jump)
  FFF742F5  EFA1              mov.l   r10, r1
  FFF742F7  6602              mov.l   #0, r2
  FFF742F9  FB36FF            mov.l   #-1, r3
  FFF742FC  7F80              suntil.b
  FFF742FE  FB26FE            mov.l   #-2, r2
  FFF74301  4332              sub     r3, r2
  FFF74303  5B28              movu.b  r2, r8
  FFF74305  6188              cmp     #8, r8
  FFF74307  15                beq.s   loc_FFF7430C  ; XREF OUT: 0xFFF7430C:loc_FFF7430C
  FFF74308  6198              cmp     #9, r8
  FFF7430A  2163              bne.b   loc_FFF7436D  ; XREF OUT: 0xFFF7436D:loc_FFF7436D
loc_FFF7430C:
  ; XREF IN: 0xFFF74307(Code_Near_Jump)
  FFF7430C  6607              mov.l   #0, r7
  FFF7430E  6198              cmp     #9, r8
  FFF74310  1A                bne.s   loc_FFF7431A  ; XREF OUT: 0xFFF7431A:loc_FFF7431A
  FFF74311  59A108            movu.b  8[r10], r1
  FFF74314  05386CFA          bsr.a   sub_FFF1AF4C  ; XREF OUT: 0xFFF1AF4C:sub_FFF1AF4C
  FFF74318  EF17              mov.l   r1, r7
loc_FFF7431A:
  ; XREF IN: 0xFFF74310(Code_Near_Jump)
  FFF7431A  6682              mov.l   #8, r2
  FFF7431C  EFA1              mov.l   r10, r1
  FFF7431E  05526BFA          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF74322  6101              cmp     #0, r1
  FFF74324  2049              beq.b   loc_FFF7436D  ; XREF OUT: 0xFFF7436D:loc_FFF7436D
  FFF74326  58A5              movu.b  [r10], r5
  FFF74328  755532            cmp     #32h, r5 ; '2'
  FFF7432B  2142              bne.b   loc_FFF7436D  ; XREF OUT: 0xFFF7436D:loc_FFF7436D
  FFF7432D  59A501            movu.b  1[r10], r5
  FFF74330  755530            cmp     #30h, r5 ; '0'
  FFF74333  213A              bne.b   loc_FFF7436D  ; XREF OUT: 0xFFF7436D:loc_FFF7436D
  FFF74335  6198              cmp     #9, r8
  FFF74337  210C              bne.b   loc_FFF74343  ; XREF OUT: 0xFFF74343:loc_FFF74343
  FFF74339  755741            cmp     #41h, r7 ; 'A'
  FFF7433C  2931              blt.b   loc_FFF7436D  ; XREF OUT: 0xFFF7436D:loc_FFF7436D
  FFF7433E  75575A            cmp     #5Ah, r7 ; 'Z'
  FFF74341  2A2C              bgt.b   loc_FFF7436D  ; XREF OUT: 0xFFF7436D:loc_FFF7436D
loc_FFF74343:
  ; XREF IN: 0xFFF74337(Code_Near_Jump)
  FFF74343  3E0900            mov.l   #0, 84h+var_60[sp]
  FFF74346  71A202            add     #2, r10, r2
  FFF74349  710124            add     #84h+var_60, sp, r1
  FFF7434C  6663              mov.l   #6, r3
  FFF7434E  056C6BFA          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF74352  6107              cmp     #0, r7
  FFF74354  200D              beq.b   loc_FFF74361  ; XREF OUT: 0xFFF74361:loc_FFF74361
  FFF74356  7175C0            add     #-40h, r7, r5
  FFF74359  AA0B              mov.l   84h+var_60[sp], r3
  FFF7435B  5B55              movu.b  r5, r5
  FFF7435D  4B53              add     r5, r3
  FFF7435F  A20B              mov.l   r3, 84h+var_60[sp]
loc_FFF74361:
  ; XREF IN: 0xFFF74354(Code_Near_Jump)
  FFF74361  AA0B              mov.l   84h+var_60[sp], r3
  FFF74363  0685D309          cmp     24h[r13].l, r3
  FFF74367  1E                bne.s   loc_FFF7436D  ; XREF OUT: 0xFFF7436D:loc_FFF7436D
  FFF74368  E5D00819          mov.l   20h[r13], 84h+var_20[sp]
  FFF7436C  0D                bra.s   locret_FFF74371  ; XREF OUT: 0xFFF74371:locret_FFF74371
loc_FFF7436D:
  ; XREF IN: 0xFFF7430A(Code_Near_Jump), 0xFFF74324(Code_Near_Jump), 0xFFF7432B(Code_Near_Jump), 0xFFF74333(Code_Near_Jump), 0xFFF7433C(Code_Near_Jump), 0xFFF74341(Code_Near_Jump), 0xFFF74367(Code_Near_Jump)
  FFF7436D  E5D00319          mov.l   0Ch[r13], 84h+var_20[sp]
locret_FFF74371:
  ; XREF IN: 0xFFF74274(Code_Near_Jump), 0xFFF74289(Code_Near_Jump), 0xFFF7429E(Code_Near_Jump), 0xFFF742B3(Code_Near_Jump), 0xFFF742C8(Code_Near_Jump), 0xFFF742DD(Code_Near_Jump), 0xFFF742F2(Code_Near_Jump), 0xFFF7436C(Code_Near_Jump)
  FFF74371  AF85              mov.l   84h+var_C[sp], r5
  FFF74373  3E8A00            mov.l   #0, 84h+var_1C[sp]
  FFF74376  6425              and     #2, r5
  FFF74378  E70520            mov.l   r5, 84h+var_4[sp]
  FFF7437B  ED072A            mov.l   84h+arg_0[sp], r7
loc_FFF7437E:
  ; XREF IN: 0xFFF74429(Code_Near_Jump), 0xFFF74585(Code_Near_Jump)
  FFF7437E  EFB1              mov.l   r11, r1
  FFF74380  710228            add     #84h+var_5C, sp, r2
  FFF74383  710338            add     #84h+var_4C, sp, r3
  FFF74386  391DFC            bsr.w   sub_FFF73FA3  ; XREF OUT: 0xFFF73FA3:sub_FFF73FA3
  FFF74389  711800            add     #0, r1, r8
  FFF7438C  2A05              bgt.b   loc_FFF74391  ; XREF OUT: 0xFFF74391:loc_FFF74391
  FFF7438E  38FA01            bra.w   loc_FFF74588  ; XREF OUT: 0xFFF74588:loc_FFF74588
loc_FFF74391:
  ; XREF IN: 0xFFF7438C(Code_Near_Jump)
  FFF74391  6107              cmp     #0, r7
  FFF74393  2011              beq.b   loc_FFF743A4  ; XREF OUT: 0xFFF743A4:loc_FFF743A4
  FFF74395  AE0B              mov.l   84h+var_20[sp], r3
  FFF74397  4393              sub     r9, r3
  FFF74399  4773              cmp     r7, r3
  FFF7439B  2909              blt.b   loc_FFF743A4  ; XREF OUT: 0xFFF743A4:loc_FFF743A4
  FFF7439D  ED052B            mov.l   84h+arg_4[sp], r5
  FFF743A0  6607              mov.l   #0, r7
  FFF743A2  E359              mov.l   r9, [r5]
loc_FFF743A4:
  ; XREF IN: 0xFFF74393(Code_Near_Jump), 0xFFF7439B(Code_Near_Jump)
  FFF743A4  590546            movu.b  84h+var_3E[sp], r5
  FFF743A7  6135              cmp     #3, r5
  FFF743A9  211E              bne.b   loc_FFF743C7  ; XREF OUT: 0xFFF743C7:loc_FFF743C7
  FFF743AB  AF85              mov.l   84h+var_C[sp], r5
  FFF743AD  ED0C19            mov.l   84h+var_20[sp], r12
  FFF743B0  6105              cmp     #0, r5
  FFF743B2  3AC901            beq.w   loc_FFF7457B  ; XREF OUT: 0xFFF7457B:loc_FFF7457B
  FFF743B5  AC01              mov.l   84h+var_44[sp], r1
  FFF743B7  FB36FF            mov.l   #-1, r3
  FFF743BA  EFA2              mov.l   r10, r2
  FFF743BC  7F83              scmpu
  FFF743BE  3BBD01            bne.w   loc_FFF7457B  ; XREF OUT: 0xFFF7457B:loc_FFF7457B
  FFF743C1  E50D1904          mov.l   84h+var_20[sp], 10h[r13]
  FFF743C5  2E1B              bra.b   loc_FFF743E0  ; XREF OUT: 0xFFF743E0:loc_FFF743E0
loc_FFF743C7:
  ; XREF IN: 0xFFF743A9(Code_Near_Jump)
  FFF743C7  6145              cmp     #4, r5
  FFF743C9  3AB201            beq.w   loc_FFF7457B  ; XREF OUT: 0xFFF7457B:loc_FFF7457B
  FFF743CC  ED0520            mov.l   84h+var_4[sp], r5
  FFF743CF  6105              cmp     #0, r5
  FFF743D1  3BA701            bne.w   loc_FFF74578  ; XREF OUT: 0xFFF74578:loc_FFF74578
  FFF743D4  AC01              mov.l   84h+var_44[sp], r1
  FFF743D6  EF02              mov.l   sp, r2
  FFF743D8  FB36FF            mov.l   #-1, r3
  FFF743DB  7F83              scmpu
  FFF743DD  3B9B01            bne.w   loc_FFF74578  ; XREF OUT: 0xFFF74578:loc_FFF74578
loc_FFF743E0:
  ; XREF IN: 0xFFF743C5(Code_Near_Jump)
  FFF743E0  610C              cmp     #0, r12
  FFF743E2  2808              bge.b   loc_FFF743EA  ; XREF OUT: 0xFFF743EA:loc_FFF743EA
  FFF743E4  ED0C19            mov.l   84h+var_20[sp], r12
  FFF743E7  E7DC04            mov.l   r12, 10h[r13]
loc_FFF743EA:
  ; XREF IN: 0xFFF743E2(Code_Near_Jump)
  FFF743EA  590546            movu.b  84h+var_3E[sp], r5
  FFF743ED  6135              cmp     #3, r5
  FFF743EF  213D              bne.b   loc_FFF7442C  ; XREF OUT: 0xFFF7442C:loc_FFF7442C
  FFF743F1  ED091A            mov.l   84h+var_1C[sp], r9
  FFF743F4  F9052214          mov.w   #14h, 84h+var_40[sp]
  FFF743F8  E70919            mov.l   r9, 84h+var_20[sp]
  FFF743FB  EFB1              mov.l   r11, r1
  FFF743FD  710228            add     #84h+var_5C, sp, r2
  FFF74400  710338            add     #84h+var_4C, sp, r3
  FFF74403  AE06              mov.l   84h+var_24[sp], r6
  FFF74405  399EFB            bsr.w   sub_FFF73FA3  ; XREF OUT: 0xFFF73FA3:sub_FFF73FA3
  FFF74408  711800            add     #0, r1, r8
  FFF7440B  3A7D01            beq.w   loc_FFF74588  ; XREF OUT: 0xFFF74588:loc_FFF74588
  FFF7440E  6108              cmp     #0, r8
  FFF74410  2B1C              ble.b   loc_FFF7442C  ; XREF OUT: 0xFFF7442C:loc_FFF7442C
  FFF74412  590546            movu.b  84h+var_3E[sp], r5
  FFF74415  6135              cmp     #3, r5
  FFF74417  200C              beq.b   loc_FFF74423  ; XREF OUT: 0xFFF74423:loc_FFF74423
  FFF74419  06850919          cmp     84h+var_20[sp].l, r9
  FFF7441D  1E                bne.s   loc_FFF74423  ; XREF OUT: 0xFFF74423:loc_FFF74423
  FFF7441E  06850618          cmp     84h+var_24[sp].l, r6
  FFF74422  12                beq.s   loc_FFF7442C  ; XREF OUT: 0xFFF7442C:loc_FFF7442C
loc_FFF74423:
  ; XREF IN: 0xFFF74417(Code_Near_Jump), 0xFFF7441D(Code_Near_Jump)
  FFF74423  710128            add     #84h+var_5C, sp, r1
  FFF74426  3940DC            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF74429  3855FF            bra.w   loc_FFF7437E  ; XREF OUT: 0xFFF7437E:loc_FFF7437E
loc_FFF7442C:
  ; XREF IN: 0xFFF743EF(Code_Near_Jump), 0xFFF74410(Code_Near_Jump), 0xFFF74422(Code_Near_Jump)
  FFF7442C  AA85              mov.l   84h+var_5C[sp], r5
  FFF7442E  6105              cmp     #0, r5
  FFF74430  15                beq.s   loc_FFF74435  ; XREF OUT: 0xFFF74435:loc_FFF74435
  FFF74431  E5000D1D          mov.l   84h+var_50[sp], 84h+var_10[sp]
loc_FFF74435:
  ; XREF IN: 0xFFF74430(Code_Near_Jump)
  FFF74435  710128            add     #84h+var_5C, sp, r1
  FFF74438  392EDC            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF7443B  6108              cmp     #0, r8
  FFF7443D  2805              bge.b   locret_FFF74442  ; XREF OUT: 0xFFF74442:locret_FFF74442
  FFF7443F  386401            bra.w   loc_FFF745A3  ; XREF OUT: 0xFFF745A3:loc_FFF745A3
locret_FFF74442:
  ; XREF IN: 0xFFF7443D(Code_Near_Jump)
  FFF74442  AF05              mov.l   84h+var_14[sp], r5
  FFF74444  6105              cmp     #0, r5
  FFF74446  3A6201            beq.w   loc_FFF745A8  ; XREF OUT: 0xFFF745A8:loc_FFF745A8
  FFF74449  FB22D8F7F9FF      mov.l   #asc_FFF9F7D8, r2; ".."  ; XREF OUT: 0xFFF9F7D8:asc_FFF9F7D8
  FFF7444F  FB36FF            mov.l   #-1, r3
  FFF74452  EFA1              mov.l   r10, r1
  FFF74454  7F83              scmpu
  FFF74456  FCDB70            sceq.l  r7
  FFF74459  AB89              mov.l   84h+var_48[sp], r1
  FFF7445B  6101              cmp     #0, r1
  FFF7445D  2133              bne.b   loc_FFF74490  ; XREF OUT: 0xFFF74490:loc_FFF74490
  FFF7445F  6107              cmp     #0, r7
  FFF74461  2124              bne.b   locret_FFF74485  ; XREF OUT: 0xFFF74485:locret_FFF74485
  FFF74463  590546            movu.b  84h+var_3E[sp], r5
  FFF74466  6115              cmp     #1, r5
  FFF74468  211D              bne.b   locret_FFF74485  ; XREF OUT: 0xFFF74485:locret_FFF74485
  FFF7446A  EDB204            mov.l   10h[r11], r2
  FFF7446D  EDB103            mov.l   0Ch[r11], r1
  FFF74470  AE83              mov.l   84h+var_1C[sp], r3
  FFF74472  71046C            add     #84h+var_18, sp, r4
  FFF74475  394BE0            bsr.w   sub_FFF724C0  ; XREF OUT: 0xFFF724C0:sub_FFF724C0
  FFF74478  A389              mov.l   r1, 84h+var_48[sp]
  FFF7447A  7401FFFFFF7F      cmp     #7FFFFFFFh, r1
  FFF74480  3AC000            beq.w   loc_FFF74540  ; XREF OUT: 0xFFF74540:loc_FFF74540
  FFF74483  2E0D              bra.b   loc_FFF74490  ; XREF OUT: 0xFFF74490:loc_FFF74490
locret_FFF74485:
  ; XREF IN: 0xFFF74461(Code_Near_Jump), 0xFFF74468(Code_Near_Jump)
  FFF74485  AF8C              mov.l   84h+var_8[sp], r4
  FFF74487  AACD              mov.l   2Ch[r4], r5
  FFF74489  6105              cmp     #0, r5
  FFF7448B  15                beq.s   loc_FFF74490  ; XREF OUT: 0xFFF74490:loc_FFF74490
  FFF7448C  EF51              mov.l   r5, r1
  FFF7448E  A38D              mov.l   r5, 84h+var_48[sp]
loc_FFF74490:
  ; XREF IN: 0xFFF7445D(Code_Near_Jump), 0xFFF74483(Code_Near_Jump), 0xFFF7448B(Code_Near_Jump)
  FFF74490  0685B104          cmp     10h[r11].l, r1
  FFF74494  18                bne.s   loc_FFF7449C  ; XREF OUT: 0xFFF7449C:loc_FFF7449C
  FFF74495  AF05              mov.l   84h+var_14[sp], r5
  FFF74497  E35B              mov.l   r11, [r5]
  FFF74499  380F01            bra.w   loc_FFF745A8  ; XREF OUT: 0xFFF745A8:loc_FFF745A8
loc_FFF7449C:
  ; XREF IN: 0xFFF74494(Code_Near_Jump)
  FFF7449C  6107              cmp     #0, r7
  FFF7449E  17                beq.s   loc_FFF744A5  ; XREF OUT: 0xFFF744A5:loc_FFF744A5
  FFF7449F  EFB1              mov.l   r11, r1
  FFF744A1  057A2F00          bsr.a   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
loc_FFF744A5:
  ; XREF IN: 0xFFF7449E(Code_Near_Jump)
  FFF744A5  EDB10D            mov.l   34h[r11], r1
  FFF744A8  AF04              mov.l   84h+var_14[sp], r4
  FFF744AA  AB8A              mov.l   84h+var_48[sp], r2
  FFF744AC  6613              mov.l   #1, r3
  FFF744AE  05853200          bsr.a   sub_FFF77733  ; XREF OUT: 0xFFF77733:sub_FFF77733
  FFF744B2  EF16              mov.l   r1, r6
  FFF744B4  6107              cmp     #0, r7
  FFF744B6  17                beq.s   locret_FFF744BD  ; XREF OUT: 0xFFF744BD:locret_FFF744BD
  FFF744B7  EFB1              mov.l   r11, r1
  FFF744B9  052E2F00          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
locret_FFF744BD:
  ; XREF IN: 0xFFF744B6(Code_Near_Jump)
  FFF744BD  AF05              mov.l   84h+var_14[sp], r5
  FFF744BF  EC57              mov.l   [r5], r7
  FFF744C1  6106              cmp     #0, r6
  FFF744C3  3A8400            beq.w   loc_FFF74547  ; XREF OUT: 0xFFF74547:loc_FFF74547
  FFF744C6  6107              cmp     #0, r7
  FFF744C8  206B              beq.b   loc_FFF74533  ; XREF OUT: 0xFFF74533:loc_FFF74533
  FFF744CA  AE89              mov.l   84h+var_18[sp], r1
  FFF744CC  6101              cmp     #0, r1
  FFF744CE  19                bne.s   loc_FFF744D7  ; XREF OUT: 0xFFF744D7:loc_FFF744D7
  FFF744CF  EDB103            mov.l   0Ch[r11], r1
  FFF744D2  39BCDF            bsr.w   sub_FFF7248E  ; XREF OUT: 0xFFF7248E:sub_FFF7248E
  FFF744D5  A689              mov.l   r1, 84h+var_18[sp]
loc_FFF744D7:
  ; XREF IN: 0xFFF744CE(Code_Near_Jump)
  FFF744D7  6101              cmp     #0, r1
  FFF744D9  210F              bne.b   locret_FFF744E8  ; XREF OUT: 0xFFF744E8:locret_FFF744E8
  FFF744DB  F17002            bset    #0, 2[r7].b
  FFF744DE  6632              mov.l   #3, r2
  FFF744E0  EF71              mov.l   r7, r1
  FFF744E2  05463100          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF744E6  2E4D              bra.b   loc_FFF74533  ; XREF OUT: 0xFFF74533:loc_FFF74533
locret_FFF744E8:
  ; XREF IN: 0xFFF744D9(Code_Near_Jump)
  FFF744E8  AF8C              mov.l   84h+var_8[sp], r4
  FFF744EA  AACD              mov.l   2Ch[r4], r5
  FFF744EC  0685050F          cmp     84h+var_48[sp].l, r5
  FFF744F0  1C                bne.s   loc_FFF744F4  ; XREF OUT: 0xFFF744F4:loc_FFF744F4
  FFF744F1  F17403            bset    #4, 3[r7].b
loc_FFF744F4:
  ; XREF IN: 0xFFF744F0(Code_Near_Jump)
  FFF744F4  E5071305          mov.l   84h+var_38[sp], 14h[r7]
  FFF744F8  E5071406          mov.l   84h+var_34[sp], 18h[r7]
  FFF744FC  E5071507          mov.l   84h+var_30[sp], 1Ch[r7]
  FFF74500  E5071608          mov.l   84h+var_2C[sp], 20h[r7]
  FFF74504  E5071709          mov.l   84h+var_28[sp], 24h[r7]
  FFF74508  C10746            mov.b   84h+var_3E[sp], [r7]
  FFF7450B  E5071201          mov.l   84h+var_3C[sp], 4[r7]
  FFF7450F  AE8C              mov.l   84h+var_18[sp], r4
  FFF74511  714518            add     #18h, r4, r5
  FFF74514  A375              mov.l   r5, 30h[r7]
  FFF74516  AE8C              mov.l   84h+var_18[sp], r4
  FFF74518  E5B40402          mov.l   10h[r11], 8[r4]
  FFF7451C  AE8C              mov.l   84h+var_18[sp], r4
  FFF7451E  E5041D03          mov.l   84h+var_10[sp], 0Ch[r4]
  FFF74522  AE8C              mov.l   84h+var_18[sp], r4
  FFF74524  E74C04            mov.l   r12, 10h[r4]
  FFF74527  AE8C              mov.l   84h+var_18[sp], r4
  FFF74529  E5041A05          mov.l   84h+var_1C[sp], 14h[r4]
  FFF7452D  E5071B0E          mov.l   84h+var_18[sp], 38h[r7]
  FFF74531  2E16              bra.b   loc_FFF74547  ; XREF OUT: 0xFFF74547:loc_FFF74547
loc_FFF74533:
  ; XREF IN: 0xFFF744C8(Code_Near_Jump), 0xFFF744E6(Code_Near_Jump)
  FFF74533  AE89              mov.l   84h+var_18[sp], r1
  FFF74535  6101              cmp     #0, r1
  FFF74537  11                beq.s   loc_FFF74540  ; XREF OUT: 0xFFF74540:loc_FFF74540
  FFF74538  39EEDF            bsr.w   sub_FFF72526  ; XREF OUT: 0xFFF72526:sub_FFF72526
  FFF7453B  AE89              mov.l   84h+var_18[sp], r1
  FFF7453D  3971DF            bsr.w   sub_FFF724AE  ; XREF OUT: 0xFFF724AE:sub_FFF724AE
loc_FFF74540:
  ; XREF IN: 0xFFF74480(Code_Near_Jump), 0xFFF74537(Code_Near_Jump)
  FFF74540  FB1AF7B9          mov.l   #-4609h, r1
  FFF74544  3F6D29            rtsd    #0A4h, r6-r13
loc_FFF74547:
  ; XREF IN: 0xFFF744C3(Code_Near_Jump), 0xFFF74531(Code_Near_Jump)
  FFF74547  EDB404            mov.l   10h[r11], r4
  FFF7454A  06857404          cmp     10h[r7].l, r4
  FFF7454E  2020              beq.b   loc_FFF7456E  ; XREF OUT: 0xFFF7456E:loc_FFF7456E
  FFF74550  FB22D8F7F9FF      mov.l   #asc_FFF9F7D8, r2; ".."  ; XREF OUT: 0xFFF9F7D8:asc_FFF9F7D8
  FFF74556  FB36FF            mov.l   #-1, r3
  FFF74559  EFA1              mov.l   r10, r1
  FFF7455B  7F83              scmpu
  FFF7455D  2011              beq.b   loc_FFF7456E  ; XREF OUT: 0xFFF7456E:loc_FFF7456E
  FFF7455F  EDB501            mov.l   4[r11], r5
  FFF74562  B87C              movu.w  2[r7], r4
  FFF74564  7C75              btst    #7, r5
  FFF74566  1C                bne.s   loc_FFF7456A  ; XREF OUT: 0xFFF7456A:loc_FFF7456A
  FFF74567  7864              bset    #6, r4
  FFF74569  0B                bra.s   loc_FFF7456C  ; XREF OUT: 0xFFF7456C:loc_FFF7456C
loc_FFF7456A:
  ; XREF IN: 0xFFF74566(Code_Near_Jump)
  FFF7456A  7A64              bclr    #6, r4
loc_FFF7456C:
  ; XREF IN: 0xFFF74569(Code_Near_Jump)
  FFF7456C  907C              mov.w   r4, 2[r7]
loc_FFF7456E:
  ; XREF IN: 0xFFF7454E(Code_Near_Jump), 0xFFF7455D(Code_Near_Jump)
  FFF7456E  6622              mov.l   #2, r2
  FFF74570  EFB1              mov.l   r11, r1
  FFF74572  05B63000          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF74576  2E32              bra.b   loc_FFF745A8  ; XREF OUT: 0xFFF745A8:loc_FFF745A8
loc_FFF74578:
  ; XREF IN: 0xFFF743D1(Code_Near_Jump), 0xFFF743DD(Code_Near_Jump)
  FFF74578  FBC6FF            mov.l   #-1, r12
loc_FFF7457B:
  ; XREF IN: 0xFFF743B2(Code_Near_Jump), 0xFFF743BE(Code_Near_Jump), 0xFFF743C9(Code_Near_Jump)
  FFF7457B  ED091A            mov.l   84h+var_1C[sp], r9
  FFF7457E  F9052214          mov.w   #14h, 84h+var_40[sp]
  FFF74582  E70919            mov.l   r9, 84h+var_20[sp]
  FFF74585  38F9FD            bra.w   loc_FFF7437E  ; XREF OUT: 0xFFF7437E:loc_FFF7437E
loc_FFF74588:
  ; XREF IN: 0xFFF7438E(Code_Near_Jump), 0xFFF7440B(Code_Near_Jump)
  FFF74588  E7072A            mov.l   r7, 84h+arg_0[sp]
  FFF7458B  6108              cmp     #0, r8
  FFF7458D  1D                bne.s   loc_FFF74592  ; XREF OUT: 0xFFF74592:loc_FFF74592
loc_FFF7458E:
  ; XREF IN: 0xFFF74256(Code_Near_Jump)
  FFF7458E  FB8AF3B9          mov.l   #-460Dh, r8
loc_FFF74592:
  ; XREF IN: 0xFFF7458D(Code_Near_Jump)
  FFF74592  710128            add     #84h+var_5C, sp, r1
  FFF74595  39D1DA            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF74598  ED072A            mov.l   84h+arg_0[sp], r7
  FFF7459B  6107              cmp     #0, r7
  FFF7459D  16                beq.s   loc_FFF745A3  ; XREF OUT: 0xFFF745A3:loc_FFF745A3
  FFF7459E  ED052B            mov.l   84h+arg_4[sp], r5
  FFF745A1  E359              mov.l   r9, [r5]
loc_FFF745A3:
  ; XREF IN: 0xFFF7443F(Code_Near_Jump), 0xFFF7459D(Code_Near_Jump)
  FFF745A3  EF81              mov.l   r8, r1
  FFF745A5  3F6D29            rtsd    #0A4h, r6-r13
loc_FFF745A8:
  ; XREF IN: 0xFFF74446(Code_Near_Jump), 0xFFF74499(Code_Near_Jump), 0xFFF74576(Code_Near_Jump)
  FFF745A8  6601              mov.l   #0, r1
  FFF745AA  3F6D29            rtsd    #0A4h, r6-r13
