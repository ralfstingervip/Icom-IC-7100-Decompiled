; ============================================================================
; Function: sub_FFF05910
; Address:  0xFFF05910 - 0xFFF05B26 (size=534 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF05B26 (sub_FFF05B26) [Code_Near_Jump]
; Callees (14):
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF10C0D (sub_FFF10C0D) [Code_Near_Call]
;   -> 0xFFF0E49F (sub_FFF0E49F) [Code_Near_Call]
;   -> 0xFFF0F81C (sub_FFF0F81C) [Code_Near_Call]
;   -> 0xFFF0589D (sub_FFF0589D) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0F82B (sub_FFF0F82B) [Code_Near_Call]
;   -> 0xFFF0E4D1 (sub_FFF0E4D1) [Code_Near_Call]
;   -> 0xFFF10BE0 (sub_FFF10BE0) [Code_Near_Call]
;   -> 0xFFF0E55D (sub_FFF0E55D) [Code_Near_Call]
;   -> 0xFFF3EEC4 (sub_FFF3EEC4) [Code_Near_Call]
;   -> 0xFFF058BA (sub_FFF058BA) [Code_Near_Call]
; ============================================================================

sub_FFF05910:
  ; XREF IN: 0xFFF05B26(Code_Near_Jump)
  FFF05910  6E6A              pushm   r6-r10
  FFF05912  6040              sub     #4, sp
  FFF05914  FB8284020000      mov.l   #byte_284, r8  ; XREF OUT: 0x00000284:byte_284
  FFF0591A  5885              movu.b  [r8], r5
  FFF0591C  6105              cmp     #0, r5
  FFF0591E  3A0502            beq.w   loc_FFF05B23  ; XREF OUT: 0xFFF05B23:loc_FFF05B23
  FFF05921  598501            movu.b  1[r8], r5
  FFF05924  6105              cmp     #0, r5
  FFF05926  2019              beq.b   loc_FFF0593F  ; XREF OUT: 0xFFF0593F:loc_FFF0593F
  FFF05928  FB5224DA0000      mov.l   #byte_DA24, r5  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF0592E  5854              movu.b  [r5], r4
  FFF05930  45840E            cmp     0Eh[r8], r4
  FFF05933  2805              bge.b   loc_FFF05938  ; XREF OUT: 0xFFF05938:loc_FFF05938
  FFF05935  38EE01            bra.w   loc_FFF05B23  ; XREF OUT: 0xFFF05B23:loc_FFF05B23
loc_FFF05938:
  ; XREF IN: 0xFFF05933(Code_Near_Jump)
  FFF05938  6612              mov.l   #1, r2
  FFF0593A  6601              mov.l   #0, r1
  FFF0593C  38D001            bra.w   loc_FFF05B0C  ; XREF OUT: 0xFFF05B0C:loc_FFF05B0C
loc_FFF0593F:
  ; XREF IN: 0xFFF05926(Code_Near_Jump)
  FFF0593F  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF05945  F457              btst    #7, [r5].b
  FFF05947  3BDC01            bne.w   loc_FFF05B23  ; XREF OUT: 0xFFF05B23:loc_FFF05B23
  FFF0594A  FBF224DA0000      mov.l   #byte_DA24, r15  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF05950  58F4              movu.b  [r15], r4
  FFF05952  45840E            cmp     0Eh[r8], r4
  FFF05955  2805              bge.b   loc_FFF0595A  ; XREF OUT: 0xFFF0595A:loc_FFF0595A
  FFF05957  38CC01            bra.w   loc_FFF05B23  ; XREF OUT: 0xFFF05B23:loc_FFF05B23
loc_FFF0595A:
  ; XREF IN: 0xFFF05955(Code_Near_Jump)
  FFF0595A  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF05960  F457              btst    #7, [r5].b
  FFF05962  3BB001            bne.w   loc_FFF05B12  ; XREF OUT: 0xFFF05B12:loc_FFF05B12
  FFF05965  F456              btst    #6, [r5].b
  FFF05967  3BAB01            bne.w   loc_FFF05B12  ; XREF OUT: 0xFFF05B12:loc_FFF05B12
  FFF0596A  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF05970  F457              btst    #7, [r5].b
  FFF05972  3BA001            bne.w   loc_FFF05B12  ; XREF OUT: 0xFFF05B12:loc_FFF05B12
  FFF05975  ED8404            mov.l   10h[r8], r4
  FFF05978  FB32BFD30000      mov.l   #byte_D3BF, r3  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF0597E  068434            cmp     [r3].l, r4
  FFF05981  3B9101            bne.w   loc_FFF05B12  ; XREF OUT: 0xFFF05B12:loc_FFF05B12
  FFF05984  598602            movu.b  2[r8], r6
  FFF05987  05D7BC01          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF0598B  4716              cmp     r1, r6
  FFF0598D  3B8501            bne.w   loc_FFF05B12  ; XREF OUT: 0xFFF05B12:loc_FFF05B12
  FFF05990  598502            movu.b  2[r8], r5
  FFF05993  6105              cmp     #0, r5
  FFF05995  200E              beq.b   loc_FFF059A3  ; XREF OUT: 0xFFF059A3:loc_FFF059A3
  FFF05997  DD860A            mov.w   14h[r8], r6
  FFF0599A  0573B200          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF0599E  4716              cmp     r1, r6
  FFF059A0  3B7201            bne.w   loc_FFF05B12  ; XREF OUT: 0xFFF05B12:loc_FFF05B12
loc_FFF059A3:
  ; XREF IN: 0xFFF05995(Code_Near_Jump)
  FFF059A3  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF059A9  B059              movu.b  1[r5], r1
  FFF059AB  59860B            movu.b  0Bh[r8], r6
  FFF059AE  64F1              and     #0Fh, r1
  FFF059B0  05EF8A00          bsr.a   sub_FFF0E49F  ; XREF OUT: 0xFFF0E49F:sub_FFF0E49F
  FFF059B4  4716              cmp     r1, r6
  FFF059B6  3B5C01            bne.w   loc_FFF05B12  ; XREF OUT: 0xFFF05B12:loc_FFF05B12
  FFF059B9  59850A            movu.b  0Ah[r8], r5
  FFF059BC  FB625E82F8FF      mov.l   #unk_FFF8825E, r6  ; XREF OUT: 0xFFF8825E:unk_FFF8825E
  FFF059C2  6365              mul     #6, r5
  FFF059C4  FB422C040000      mov.l   #byte_42C, r4  ; XREF OUT: 0x0000042C:byte_42C
  FFF059CA  4B56              add     r5, r6
  FFF059CC  9BCD              mov.w   1Eh[r4], r5
  FFF059CE  FDD653            shll    #16h, r5, r3
  FFF059D1  6B63              shar    #16h, r3
  FFF059D3  4C63              mul     [r6], r3
  FFF059D5  DF3A              mov.w   r3, r10
  FFF059D7  F5471E            btst    #7, 1Eh[r4].b
  FFF059DA  211B              bne.b   loc_FFF059F5  ; XREF OUT: 0xFFF059F5:loc_FFF059F5
  FFF059DC  59850D            movu.b  0Dh[r8], r5
  FFF059DF  6215              add     #1, r5
  FFF059E1  C7850D            mov.b   r5, 0Dh[r8]
  FFF059E4  5B55              movu.b  r5, r5
  FFF059E6  755528            cmp     #28h, r5 ; '('
  FFF059E9  2905              blt.b   loc_FFF059EE  ; XREF OUT: 0xFFF059EE:loc_FFF059EE
  FFF059EB  381D01            bra.w   loc_FFF05B08  ; XREF OUT: 0xFFF05B08:loc_FFF05B08
loc_FFF059EE:
  ; XREF IN: 0xFFF059E9(Code_Near_Jump)
  FFF059EE  F9840E05          mov.b   #5, 0Eh[r8]
  FFF059F2  382801            bra.w   loc_FFF05B1A  ; XREF OUT: 0xFFF05B1A:loc_FFF05B1A
loc_FFF059F5:
  ; XREF IN: 0xFFF059DA(Code_Near_Jump)
  FFF059F5  59850C            movu.b  0Ch[r8], r5
  FFF059F8  B161              movu.b  4[r6], r1
  FFF059FA  6215              add     #1, r5
  FFF059FC  C7850C            mov.b   r5, 0Ch[r8]
  FFF059FF  051D9E00          bsr.a   sub_FFF0F81C  ; XREF OUT: 0xFFF0F81C:sub_FFF0F81C
  FFF05A03  FC0FA4            abs     r10, r4
  FFF05A06  5F15              movu.w  r1, r5
  FFF05A08  5F47              movu.w  r4, r7
  FFF05A0A  6A15              shar    #1, r5
  FFF05A0C  4757              cmp     r5, r7
  FFF05A0E  2A17              bgt.b   loc_FFF05A25  ; XREF OUT: 0xFFF05A25:loc_FFF05A25
  FFF05A10  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF05A16  F84400            mov.b   #0, [r4]
  FFF05A19  3984FE            bsr.w   sub_FFF0589D  ; XREF OUT: 0xFFF0589D:sub_FFF0589D
  FFF05A1C  6631              mov.l   #3, r1
  FFF05A1E  05B20100          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF05A22  3F6A06            rtsd    #18h, r6-r10
loc_FFF05A25:
  ; XREF IN: 0xFFF05A0E(Code_Near_Jump)
  FFF05A25  59850C            movu.b  0Ch[r8], r5
  FFF05A28  755532            cmp     #32h, r5 ; '2'
  FFF05A2B  2905              blt.b   loc_FFF05A30  ; XREF OUT: 0xFFF05A30:loc_FFF05A30
  FFF05A2D  38DB00            bra.w   loc_FFF05B08  ; XREF OUT: 0xFFF05B08:loc_FFF05B08
loc_FFF05A30:
  ; XREF IN: 0xFFF05A2B(Code_Near_Jump)
  FFF05A30  05048F03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF05A34  05DE8F03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF05A38  06C56701          cmp     2[r6].uw, r7
  FFF05A3C  2805              bge.b   loc_FFF05A41  ; XREF OUT: 0xFFF05A41:loc_FFF05A41
  FFF05A3E  B165              movu.b  4[r6], r5
  FFF05A40  0B                bra.s   loc_FFF05A43  ; XREF OUT: 0xFFF05A43:loc_FFF05A43
loc_FFF05A41:
  ; XREF IN: 0xFFF05A3C(Code_Near_Jump)
  FFF05A41  B16D              movu.b  5[r6], r5
loc_FFF05A43:
  ; XREF IN: 0xFFF05A40(Code_Near_Jump)
  FFF05A43  EF51              mov.l   r5, r1
  FFF05A45  EF59              mov.l   r5, r9
  FFF05A47  05D59D00          bsr.a   sub_FFF0F81C  ; XREF OUT: 0xFFF0F81C:sub_FFF0F81C
  FFF05A4B  598502            movu.b  2[r8], r5
  FFF05A4E  EF17              mov.l   r1, r7
  FFF05A50  6105              cmp     #0, r5
  FFF05A52  200E              beq.b   loc_FFF05A60  ; XREF OUT: 0xFFF05A60:loc_FFF05A60
  FFF05A54  05B9B100          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF05A58  731540420F        add     #0F4240h, r1, r5
  FFF05A5D  E305              mov.l   r5, 4+var_4[sp]
  FFF05A5F  09                bra.s   loc_FFF05A68  ; XREF OUT: 0xFFF05A68:loc_FFF05A68
loc_FFF05A60:
  ; XREF IN: 0xFFF05A52(Code_Near_Jump)
  FFF05A60  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF05A66  E040              mov.l   [r4], 4+var_4[sp]
loc_FFF05A68:
  ; XREF IN: 0xFFF05A5F(Code_Near_Jump)
  FFF05A68  610A              cmp     #0, r10
  FFF05A6A  FCDB58            scge.l  r5
  FFF05A6D  EF56              mov.l   r5, r6
  FFF05A6F  59850B            movu.b  0Bh[r8], r5
  FFF05A72  6125              cmp     #2, r5
  FFF05A74  18                bne.s   loc_FFF05A7C  ; XREF OUT: 0xFFF05A7C:loc_FFF05A7C
  FFF05A75  6106              cmp     #0, r6
  FFF05A77  FCDB50            sceq.l  r5
  FFF05A7A  EF56              mov.l   r5, r6
loc_FFF05A7C:
  ; XREF IN: 0xFFF05A74(Code_Near_Jump)
  FFF05A7C  EF01              mov.l   sp, r1
  FFF05A7E  EF92              mov.l   r9, r2
  FFF05A80  05AB9D00          bsr.a   sub_FFF0F82B  ; XREF OUT: 0xFFF0F82B:sub_FFF0F82B
  FFF05A84  6101              cmp     #0, r1
  FFF05A86  10                beq.s   loc_FFF05A8E  ; XREF OUT: 0xFFF05A8E:loc_FFF05A8E
  FFF05A87  5B66              movu.b  r6, r6
  FFF05A89  6106              cmp     #0, r6
  FFF05A8B  1B                bne.s   loc_FFF05A8E  ; XREF OUT: 0xFFF05A8E:loc_FFF05A8E
  FFF05A8C  6607              mov.l   #0, r7
loc_FFF05A8E:
  ; XREF IN: 0xFFF05A86(Code_Near_Jump), 0xFFF05A8B(Code_Near_Jump)
  FFF05A8E  EF01              mov.l   sp, r1
  FFF05A90  EF72              mov.l   r7, r2
  FFF05A92  5B63              movu.b  r6, r3
  FFF05A94  053D8A00          bsr.a   sub_FFF0E4D1  ; XREF OUT: 0xFFF0E4D1:sub_FFF0E4D1
  FFF05A98  598502            movu.b  2[r8], r5
  FFF05A9B  6105              cmp     #0, r5
  FFF05A9D  202F              beq.b   loc_FFF05ACC  ; XREF OUT: 0xFFF05ACC:loc_FFF05ACC
  FFF05A9F  EC05              mov.l   4+var_4[sp], r5
  FFF05AA1  FB1AF1D8          mov.l   #-270Fh, r1
  FFF05AA5  7705311B0F        cmp     #0F1B31h, r5
  FFF05AAA  2314              bltu.b  loc_FFF05ABE  ; XREF OUT: 0xFFF05ABE:loc_FFF05ABE
  FFF05AAC  FB1A0F27          mov.l   #270Fh, r1
  FFF05AB0  77054F690F        cmp     #0F694Fh, r5
  FFF05AB5  2409              bgtu.b  loc_FFF05ABE  ; XREF OUT: 0xFFF05ABE:loc_FFF05ABE
  FFF05AB7  7351C0BDF0        add     #-0F4240h, r5, r1
  FFF05ABC  DF11              mov.w   r1, r1
loc_FFF05ABE:
  ; XREF IN: 0xFFF05AAA(Code_Near_Jump), 0xFFF05AB5(Code_Near_Jump)
  FFF05ABE  0522B100          bsr.a   sub_FFF10BE0  ; XREF OUT: 0xFFF10BE0:sub_FFF10BE0
  FFF05AC2  FB62ABD50000      mov.l   #byte_D5AB, r6  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF05AC8  F067              bset    #7, [r6].b
  FFF05ACA  2E22              bra.b   loc_FFF05AEC  ; XREF OUT: 0xFFF05AEC:loc_FFF05AEC
loc_FFF05ACC:
  ; XREF IN: 0xFFF05A9D(Code_Near_Jump)
  FFF05ACC  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF05AD2  E004              mov.l   4+var_4[sp], [r4]
  FFF05AD4  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF05ADA  6603              mov.l   #0, r3
  FFF05ADC  5B62              movu.b  r6, r2
  FFF05ADE  057F8A00          bsr.a   sub_FFF0E55D  ; XREF OUT: 0xFFF0E55D:sub_FFF0E55D
  FFF05AE2  05E29303          bsr.a   sub_FFF3EEC4  ; XREF OUT: 0xFFF3EEC4:sub_FFF3EEC4
  FFF05AE6  FB62ABD50000      mov.l   #byte_D5AB, r6  ; XREF OUT: 0x0000D5AB:byte_D5AB
loc_FFF05AEC:
  ; XREF IN: 0xFFF05ACA(Code_Near_Jump)
  FFF05AEC  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF05AF2  E44804            mov.l   [r4], 10h[r8]
  FFF05AF5  0518B100          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF05AF9  D7810A            mov.w   r1, 14h[r8]
  FFF05AFC  F064              bset    #4, [r6].b
  FFF05AFE  F9840D00          mov.b   #0, 0Dh[r8]
  FFF05B02  F9840E14          mov.b   #14h, 0Eh[r8]
  FFF05B06  2E14              bra.b   loc_FFF05B1A  ; XREF OUT: 0xFFF05B1A:loc_FFF05B1A
loc_FFF05B08:
  ; XREF IN: 0xFFF059EB(Code_Near_Jump), 0xFFF05A2D(Code_Near_Jump)
  FFF05B08  6612              mov.l   #1, r2
  FFF05B0A  EF21              mov.l   r2, r1
loc_FFF05B0C:
  ; XREF IN: 0xFFF0593C(Code_Near_Jump)
  FFF05B0C  39AEFD            bsr.w   sub_FFF058BA  ; XREF OUT: 0xFFF058BA:sub_FFF058BA
  FFF05B0F  3F6A06            rtsd    #18h, r6-r10
loc_FFF05B12:
  ; XREF IN: 0xFFF05962(Code_Near_Jump), 0xFFF05967(Code_Near_Jump), 0xFFF05972(Code_Near_Jump), 0xFFF05981(Code_Near_Jump), 0xFFF0598D(Code_Near_Jump), 0xFFF059A0(Code_Near_Jump), 0xFFF059B6(Code_Near_Jump)
  FFF05B12  F9840101          mov.b   #1, 1[r8]
  FFF05B16  F9840E64          mov.b   #64h, 0Eh[r8] ; 'd'
loc_FFF05B1A:
  ; XREF IN: 0xFFF059F2(Code_Near_Jump), 0xFFF05B06(Code_Near_Jump)
  FFF05B1A  FBF224DA0000      mov.l   #byte_DA24, r15  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF05B20  F8F400            mov.b   #0, [r15]
loc_FFF05B23:
  ; XREF IN: 0xFFF0591E(Code_Near_Jump), 0xFFF05935(Code_Near_Jump), 0xFFF05947(Code_Near_Jump), 0xFFF05957(Code_Near_Jump)
  FFF05B23  3F6A06            rtsd    #18h, r6-r10
