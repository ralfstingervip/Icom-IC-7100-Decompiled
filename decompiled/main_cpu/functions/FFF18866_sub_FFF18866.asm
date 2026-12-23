; ============================================================================
; Function: sub_FFF18866
; Address:  0xFFF18866 - 0xFFF188B6 (size=456 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF18340 (sub_FFF1832D) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF43A56 (sub_FFF43A56) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF03190 (sub_FFF03190) [Code_Near_Call]
;   -> 0xFFF39841 (sub_FFF39841) [Code_Near_Jump]
;   -> 0xFFF1A4C1 (sub_FFF1A4C1) [Code_Near_Call]
;   -> 0xFFF39A0F (sub_FFF39A0F) [Code_Near_Call]
;   -> 0xFFF03199 (sub_FFF03199) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF18866..0xFFF188B6 ---
sub_FFF18866:
  ; XREF IN: 0xFFF18340(Code_Near_Call)
  FFF18866  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1886C  F457              btst    #7, [r5].b
  FFF1886E  2123              bne.b   loc_FFF18891  ; XREF OUT: 0xFFF18891:loc_FFF18891
  FFF18870  6611              mov.l   #1, r1
  FFF18872  05B8AF02          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF18876  6101              cmp     #0, r1
  FFF18878  2119              bne.b   loc_FFF18891  ; XREF OUT: 0xFFF18891:loc_FFF18891
  FFF1887A  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF18880  F55707            btst    #7, 7[r5].b
  FFF18883  210E              bne.b   loc_FFF18891  ; XREF OUT: 0xFFF18891:loc_FFF18891
  FFF18885  05D1B102          bsr.a   sub_FFF43A56  ; XREF OUT: 0xFFF43A56:sub_FFF43A56
  FFF18889  05F05BFF          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF1888D  6121              cmp     #2, r1
  FFF1888F  200E              beq.b   loc_FFF1889D  ; XREF OUT: 0xFFF1889D:loc_FFF1889D
loc_FFF18891:
  ; XREF IN: 0xFFF1886E(Code_Near_Jump), 0xFFF18878(Code_Near_Jump), 0xFFF18883(Code_Near_Jump)
  FFF18891  05FFA8FE          bsr.a   sub_FFF03190  ; XREF OUT: 0xFFF03190:sub_FFF03190
  FFF18895  6121              cmp     #2, r1
  FFF18897  211E              bne.b   loc_FFF188B5  ; XREF OUT: 0xFFF188B5:loc_FFF188B5
  FFF18899  04A80F02          bra.a   sub_FFF39841  ; XREF OUT: 0xFFF39841:sub_FFF39841
loc_FFF1889D:
  ; XREF IN: 0xFFF1888F(Code_Near_Jump)
  FFF1889D  05F3A8FE          bsr.a   sub_FFF03190  ; XREF OUT: 0xFFF03190:sub_FFF03190
  FFF188A1  6101              cmp     #0, r1
  FFF188A3  12                beq.s   loc_FFF188AD  ; XREF OUT: 0xFFF188AD:loc_FFF188AD
  FFF188A4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF188AA  F055              bset    #5, [r5].b
  FFF188AC  02                rts
loc_FFF188AD:
  ; XREF IN: 0xFFF188A3(Code_Near_Jump)
  FFF188AD  6602              mov.l   #0, r2
  FFF188AF  6621              mov.l   #2, r1
  FFF188B1  04180E02          bra.a   loc_FFF396C9  ; XREF OUT: 0xFFF396C9:loc_FFF396C9
loc_FFF188B5:
  ; XREF IN: 0xFFF18897(Code_Near_Jump)
  FFF188B5  02                rts
; --- Chunk 0xFFF396C9..0xFFF39841 ---
loc_FFF396C9:
  ; XREF IN: 0xFFF188B1(Code_Near_Jump)
  FFF396C9  6E69              pushm   r6-r9
  FFF396CB  7100F0            add     #-10h, sp, sp
  FFF396CE  FB321AD90000      mov.l   #byte_D91A, r3  ; XREF OUT: 0x0000D91A:byte_D91A
  FFF396D4  5835              movu.b  [r3], r5
  FFF396D6  A00A              mov.l   r2, 20h+var_1C[sp]
  FFF396D8  E301              mov.l   r1, 20h+var_20[sp]
  FFF396DA  C301              mov.b   r1, 20h+var_20[sp]
  FFF396DC  8102              mov.b   r2, 20h+var_1C[sp]
  FFF396DE  6105              cmp     #0, r5
  FFF396E0  2012              beq.b   loc_FFF396F2  ; XREF OUT: 0xFFF396F2:loc_FFF396F2
  FFF396E2  B03C              movu.b  1[r3], r4
  FFF396E4  5B11              movu.b  r1, r1
  FFF396E6  4714              cmp     r1, r4
  FFF396E8  1A                bne.s   loc_FFF396F2  ; XREF OUT: 0xFFF396F2:loc_FFF396F2
  FFF396E9  B0B4              movu.b  2[r3], r4
  FFF396EB  5B22              movu.b  r2, r2
  FFF396ED  4724              cmp     r2, r4
  FFF396EF  3A4F01            beq.w   loc_FFF3983E  ; XREF OUT: 0xFFF3983E:loc_FFF3983E
loc_FFF396F2:
  ; XREF IN: 0xFFF396E0(Code_Near_Jump), 0xFFF396E8(Code_Near_Jump)
  FFF396F2  F83401            mov.b   #1, [r3]
  FFF396F5  8039              mov.b   r1, 1[r3]
  FFF396F7  80B2              mov.b   r2, 2[r3]
  FFF396F9  7FB8              clrpsw  i
  FFF396FB  FB82DE350000      mov.l   #byte_35DE, r8  ; XREF OUT: 0x000035DE:byte_35DE
loc_FFF39701:
  ; XREF IN: 0xFFF39706(Code_Near_Jump)
  FFF39701  FD6A05            mvfc    psw, r5
  FFF39704  7D05              btst    #10h, r5
  FFF39706  21FB              bne.b   loc_FFF39701  ; XREF OUT: 0xFFF39701:loc_FFF39701
  FFF39708  FB7E007008        mov.l   #ICU_IR_BASE, r7  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3970D  6601              mov.l   #0, r1
  FFF3970F  F2781002          bclr    #0, 210h[r7].b
  FFF39713  05AE0DFE          bsr.a   sub_FFF1A4C1  ; XREF OUT: 0xFFF1A4C1:sub_FFF1A4C1
  FFF39717  7FA8              setpsw  i
  FFF39719  FB123E350000      mov.l   #byte_353E, r1  ; XREF OUT: 0x0000353E:byte_353E
  FFF3971F  754390            mov.l   #-70h, r3
  FFF39722  6602              mov.l   #0, r2
  FFF39724  7F88              sstr.b
  FFF39726  FB1212D90000      mov.l   #byte_D912, r1  ; XREF OUT: 0x0000D912:byte_D912
  FFF3972C  6633              mov.l   #3, r3
  FFF3972E  6602              mov.l   #0, r2
  FFF39730  7F88              sstr.b
  FFF39732  754910            mov.l   #10h, r9
  FFF39735  FB12CE350000      mov.l   #byte_35CE, r1  ; XREF OUT: 0x000035CE:byte_35CE
  FFF3973B  EF93              mov.l   r9, r3
  FFF3973D  6602              mov.l   #0, r2
  FFF3973F  7F88              sstr.b
  FFF39741  660F              mov.l   #0, r15
  FFF39743  FB4215D90000      mov.l   #byte_D915, r4  ; XREF OUT: 0x0000D915:byte_D915
  FFF39749  C34F              mov.b   r15, [r4]
  FFF3974B  2E2C              bra.b   loc_FFF39777  ; XREF OUT: 0xFFF39777:loc_FFF39777
loc_FFF3974D:
  ; XREF IN: 0xFFF3977E(Code_Near_Jump)
  FFF3974D  EFF5              mov.l   r15, r5
  FFF3974F  751556            mul     #56h, r5 ; 'V'
  FFF39752  FF2685            add     r8, r5, r6
  FFF39755  3D6100            mov.w   #0, 2[r6]
  FFF39758  716104            add     #4, r6, r1
  FFF3975B  754328            mov.l   #28h, r3 ; '('
  FFF3975E  6602              mov.l   #0, r2
  FFF39760  A08E              mov.l   r6, 20h+var_14[sp]
  FFF39762  7F88              sstr.b
  FFF39764  71612C            add     #2Ch, r6, r1 ; ','
  FFF39767  754328            mov.l   #28h, r3 ; '('
  FFF3976A  6602              mov.l   #0, r2
  FFF3976C  7F88              sstr.b
  FFF3976E  590F08            movu.b  20h+var_18[sp], r15
  FFF39771  F9652A00          mov.w   #0, 54h[r6]
  FFF39775  621F              add     #1, r15
loc_FFF39777:
  ; XREF IN: 0xFFF3974B(Code_Near_Jump)
  FFF39777  C70F08            mov.b   r15, 20h+var_18[sp]
  FFF3977A  5BFF              movu.b  r15, r15
  FFF3977C  612F              cmp     #2, r15
  FFF3977E  29CF              blt.b   loc_FFF3974D  ; XREF OUT: 0xFFF3974D:loc_FFF3974D
  FFF39780  6602              mov.l   #0, r2
  FFF39782  FB4216D90000      mov.l   #byte_D916, r4  ; XREF OUT: 0x0000D916:byte_D916
  FFF39788  C342              mov.b   r2, [r4]
  FFF3978A  FB4217D90000      mov.l   #byte_D917, r4  ; XREF OUT: 0x0000D917:byte_D917
  FFF39790  C342              mov.b   r2, [r4]
  FFF39792  FB128A360000      mov.l   #byte_368A, r1  ; XREF OUT: 0x0000368A:byte_368A
  FFF39798  EF93              mov.l   r9, r3
  FFF3979A  7F88              sstr.b
  FFF3979C  6605              mov.l   #0, r5
  FFF3979E  FB4284080000      mov.l   #byte_884, r4  ; XREF OUT: 0x00000884:byte_884
  FFF397A4  E345              mov.l   r5, [r4]
  FFF397A6  FB4218D90000      mov.l   #byte_D918, r4  ; XREF OUT: 0x0000D918:byte_D918
  FFF397AC  C345              mov.b   r5, [r4]
  FFF397AE  FB52A0360000      mov.l   #byte_36A0, r5  ; XREF OUT: 0x000036A0:byte_36A0
  FFF397B4  6603              mov.l   #0, r3
  FFF397B6  5801              movu.b  20h+var_20[sp], r1
  FFF397B8  E353              mov.l   r3, [r5]
  FFF397BA  FB529C360000      mov.l   #byte_369C, r5  ; XREF OUT: 0x0000369C:byte_369C
  FFF397C0  590F04            movu.b  20h+var_1C[sp], r15
  FFF397C3  E353              mov.l   r3, [r5]
  FFF397C5  EF13              mov.l   r1, r3
  FFF397C7  6C3F              shll    #3, r15
  FFF397C9  751318            mul     #18h, r3
  FFF397CC  6C11              shll    #1, r1
  FFF397CE  FB6296CCF8FF      mov.l   #unk_FFF8CC96, r6  ; XREF OUT: 0xFFF8CC96:unk_FFF8CC96
  FFF397D4  FB4219D90000      mov.l   #byte_D919, r4  ; XREF OUT: 0x0000D919:byte_D919
  FFF397DA  FB22D1C9F9FF      mov.l   #off_FFF9C9D1, r2  ; XREF OUT: 0xFFF9C9D1:off_FFF9C9D1
  FFF397E0  4B3F              add     r3, r15
  FFF397E2  4B16              add     r1, r6
  FFF397E4  F84401            mov.b   #1, [r4]
  FFF397E7  FB42A4360000      mov.l   #byte_36A4, r4  ; XREF OUT: 0x000036A4:byte_36A4
  FFF397ED  4BF2              add     r15, r2
  FFF397EF  FB5280080000      mov.l   #byte_880, r5  ; XREF OUT: 0x00000880:byte_880
  FFF397F5  5C61              movu.w  [r6], r1
  FFF397F7  F84500            mov.w   #0, [r4]
  FFF397FA  E352              mov.l   r2, [r5]
  FFF397FC  391302            bsr.w   sub_FFF39A0F  ; XREF OUT: 0xFFF39A0F:sub_FFF39A0F
  FFF397FF  590F04            movu.b  20h+var_1C[sp], r15
  FFF39802  FB229CCCF8FF      mov.l   #unk_FFF8CC9C, r2  ; XREF OUT: 0xFFF8CC9C:unk_FFF8CC9C
  FFF39808  5C63              movu.w  [r6], r3
  FFF3980A  FEDF25            movu.w  [r15, r2], r5
  FFF3980D  D381              mov.w   r1, [r8]
  FFF3980F  4B53              add     r5, r3
  FFF39811  5F31              movu.w  r3, r1
  FFF39813  39FC01            bsr.w   sub_FFF39A0F  ; XREF OUT: 0xFFF39A0F:sub_FFF39A0F
  FFF39816  D7812B            mov.w   r1, 56h[r8]
  FFF39819  7FB8              clrpsw  i
loc_FFF3981B:
  ; XREF IN: 0xFFF39820(Code_Near_Jump)
  FFF3981B  FD6A05            mvfc    psw, r5
  FFF3981E  7D05              btst    #10h, r5
  FFF39820  21FB              bne.b   loc_FFF3981B  ; XREF OUT: 0xFFF3981B:loc_FFF3981B
  FFF39822  FB4E508108        mov.l   #byte_88150, r4  ; XREF OUT: 0x00088150:byte_88150
  FFF39827  B8CD              movu.w  6[r4], r5
  FFF39829  6621              mov.l   #2, r1
  FFF3982B  7255D707          add     #7D7h, r5, r5
  FFF3982F  914D              mov.w   r5, 0Ah[r4]
  FFF39831  F17880            bclr    #0, 80h[r7].b
  FFF39834  F2701002          bset    #0, 210h[r7].b
  FFF39838  056199FC          bsr.a   sub_FFF03199  ; XREF OUT: 0xFFF03199:sub_FFF03199
  FFF3983C  7FA8              setpsw  i
loc_FFF3983E:
  ; XREF IN: 0xFFF396EF(Code_Near_Jump)
  FFF3983E  3F6908            rtsd    #20h, r6-r9 ; ' '
