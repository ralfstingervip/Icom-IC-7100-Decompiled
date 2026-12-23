; ============================================================================
; Function: sub_FFF26A6F
; Address:  0xFFF26A6F - 0xFFF26BB9 (size=330 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
;   -> 0xFFF3F656 (sub_FFF3F656) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
; ============================================================================

sub_FFF26A6F:
  ; XREF IN: 0xFFF26AB8(Code_Near_Jump), 0xFFF26ABA(Code_Near_Jump), 0xFFF84728(Data_Offset)
  FFF26A6F  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF26A75  F457              btst    #7, [r5].b
  FFF26A77  212E              bne.b   loc_FFF26AA5  ; XREF OUT: 0xFFF26AA5:loc_FFF26AA5
  FFF26A79  F456              btst    #6, [r5].b
  FFF26A7B  2114              bne.b   loc_FFF26A8F  ; XREF OUT: 0xFFF26A8F:loc_FFF26A8F
  FFF26A7D  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF26A83  B14D              movu.b  5[r4], r5
  FFF26A85  6DD5              shll    #1Dh, r5
  FFF26A87  69E5              shlr    #1Eh, r5
  FFF26A89  5B54              movu.b  r5, r4
  FFF26A8B  6104              cmp     #0, r4
  FFF26A8D  2018              beq.b   loc_FFF26AA5  ; XREF OUT: 0xFFF26AA5:loc_FFF26AA5
loc_FFF26A8F:
  ; XREF IN: 0xFFF26A7B(Code_Near_Jump)
  FFF26A8F  FB4288B20000      mov.l   #byte_B288, r4  ; XREF OUT: 0x0000B288:byte_B288
  FFF26A95  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF26A9B  F84403            mov.b   #3, [r4]
  FFF26A9E  F456              btst    #6, [r5].b
  FFF26AA0  2017              beq.b   loc_FFF26AB7  ; XREF OUT: 0xFFF26AB7:loc_FFF26AB7
  FFF26AA2  388D00            bra.w   loc_FFF26B2F  ; XREF OUT: 0xFFF26B2F:loc_FFF26B2F
loc_FFF26AA5:
  ; XREF IN: 0xFFF26A77(Code_Near_Jump), 0xFFF26A8D(Code_Near_Jump)
  FFF26AA5  0590B2FE          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF26AA9  6101              cmp     #0, r1
  FFF26AAB  FCDB51            scne.l  r5
  FFF26AAE  FB4288B20000      mov.l   #byte_B288, r4  ; XREF OUT: 0x0000B288:byte_B288
  FFF26AB4  86C5              mov.b   r5, 1Ah[r4]
  FFF26AB6  02                rts
loc_FFF26AB7:
  ; XREF IN: 0xFFF26AA0(Code_Near_Jump)
  FFF26AB7  0D                bra.s   loc_FFF26ABC  ; XREF OUT: 0xFFF26ABC:loc_FFF26ABC
loc_FFF26AB8:
  ; XREF IN: 0xFFF84744(Data_Offset)
  FFF26AB8  2EB7              bra.b   sub_FFF26A6F  ; XREF OUT: 0xFFF26A6F:sub_FFF26A6F
loc_FFF26ABA:
  ; XREF IN: 0xFFF84760(Data_Offset)
  FFF26ABA  2EB5              bra.b   sub_FFF26A6F  ; XREF OUT: 0xFFF26A6F:sub_FFF26A6F
loc_FFF26ABC:
  ; XREF IN: 0xFFF26AB7(Code_Near_Jump)
  FFF26ABC  6E67              pushm   r6-r7
  FFF26ABE  FB72A2B20000      mov.l   #byte_B2A2, r7  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF26AC4  F87400            mov.b   #0, [r7]
  FFF26AC7  05E98B01          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF26ACB  FB62A3B20000      mov.l   #byte_B2A3, r6  ; XREF OUT: 0x0000B2A3:byte_B2A3
  FFF26AD1  EF12              mov.l   r1, r2
  FFF26AD3  6040              sub     #4, sp
  FFF26AD5  6604              mov.l   #0, r4
  FFF26AD7  F80400            mov.b   #0, 0Ch+var_C[sp]
  FFF26ADA  EF43              mov.l   r4, r3
  FFF26ADC  EF61              mov.l   r6, r1
  FFF26ADE  39C0E5            bsr.w   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF26AE1  6240              add     #4, sp
  FFF26AE3  6621              mov.l   #2, r1
  FFF26AE5  05718B01          bsr.a   sub_FFF3F656  ; XREF OUT: 0xFFF3F656:sub_FFF3F656
  FFF26AE9  EF15              mov.l   r1, r5
  FFF26AEB  FB32BFD30000      mov.l   #byte_D3BF, r3  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF26AF1  751524            mul     #24h, r5 ; '$'
  FFF26AF4  4B53              add     r5, r3
  FFF26AF6  B134              movu.b  4[r3], r4
  FFF26AF8  FB22C5B6F9FF      mov.l   #unk_FFF9B6C5, r2  ; XREF OUT: 0xFFF9B6C5:unk_FFF9B6C5
  FFF26AFE  64F4              and     #0Fh, r4
  FFF26B00  FEC425            movu.b  [r4, r2], r5
  FFF26B03  FBF2F0B10000      mov.l   #byte_B1F0, r15  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF26B09  59F4BB            movu.b  0BBh[r15], r4
  FFF26B0C  75251F            and     #1Fh, r5
  FFF26B0F  6474              and     #7, r4
  FFF26B11  6C35              shll    #3, r5
  FFF26B13  5754              or      r5, r4
  FFF26B15  C7F4BB            mov.b   r4, 0BBh[r15]
  FFF26B18  F53705            btst    #7, 5[r3].b
  FFF26B1B  FCE9F2BB          bmgeu   #2, -45h[r15].b
  FFF26B1F  0516B2FE          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF26B23  6615              mov.l   #1, r5
  FFF26B25  6101              cmp     #0, r1
  FFF26B27  1B                bne.s   loc_FFF26B2A  ; XREF OUT: 0xFFF26B2A:loc_FFF26B2A
  FFF26B28  6605              mov.l   #0, r5
loc_FFF26B2A:
  ; XREF IN: 0xFFF26B27(Code_Near_Jump)
  FFF26B2A  82F5              mov.b   r5, 0Ah[r7]
  FFF26B2C  3F6702            rtsd    #8, r6-r7
loc_FFF26B2F:
  ; XREF IN: 0xFFF26AA2(Code_Near_Jump)
  FFF26B2F  6E68              pushm   r6-r8
  FFF26B31  6080              sub     #8, sp
  FFF26B33  057D8B01          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF26B37  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF26B3D  EC45              mov.l   [r4], r5
  FFF26B3F  75482B            mov.l   #2Bh, r8 ; '+'
  FFF26B42  FF0651            sub     r5, r1, r6
  FFF26B45  4751              cmp     r5, r1
  FFF26B47  2207              bgeu.b  loc_FFF26B4E  ; XREF OUT: 0xFFF26B4E:loc_FFF26B4E
  FFF26B49  7E16              neg     r6
  FFF26B4B  75482D            mov.l   #2Dh, r8 ; '-'
loc_FFF26B4E:
  ; XREF IN: 0xFFF26B47(Code_Near_Jump)
  FFF26B4E  EF01              mov.l   sp, r1
  FFF26B50  6653              mov.l   #5, r3
  FFF26B52  EF62              mov.l   r6, r2
  FFF26B54  05B63EFF          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF26B58  FB726C46F8FF      mov.l   #unk_FFF8466C, r7  ; XREF OUT: 0xFFF8466C:unk_FFF8466C
  FFF26B5E  0B                bra.s   loc_FFF26B61  ; XREF OUT: 0xFFF26B61:loc_FFF26B61
loc_FFF26B5F:
  ; XREF IN: 0xFFF26B64(Code_Near_Jump)
  FFF26B5F  6287              add     #8, r7
loc_FFF26B61:
  ; XREF IN: 0xFFF26B5E(Code_Near_Jump)
  FFF26B61  068476            cmp     [r7].l, r6
  FFF26B64  23FB              bltu.b  loc_FFF26B5F  ; XREF OUT: 0xFFF26B5F:loc_FFF26B5F
  FFF26B66  FBF2A2B20000      mov.l   #byte_B2A2, r15  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF26B6C  FB62A3B20000      mov.l   #byte_B2A3, r6  ; XREF OUT: 0x0000B2A3:byte_B2A3
  FFF26B72  F8F401            mov.b   #1, [r15]
  FFF26B75  EF61              mov.l   r6, r1
  FFF26B77  6683              mov.l   #8, r3
  FFF26B79  754220            mov.l   #20h, r2 ; ' '
  FFF26B7C  7F88              sstr.b
  FFF26B7E  C368              mov.b   r8, [r6]
  FFF26B80  B1F4              movu.b  6[r7], r4
  FFF26B82  6040              sub     #4, sp
  FFF26B84  6643              mov.l   #4, r3
  FFF26B86  710104            add     #18h+var_14, sp, r1
  FFF26B89  4343              sub     r4, r3
  FFF26B8B  497104            add     4[r7], r1
  FFF26B8E  3C0202            mov.b   #2, 18h+var_16[sp]
  FFF26B91  3C0101            mov.b   #1, 18h+var_17[sp]
  FFF26B94  C303              mov.b   r3, 18h+var_18[sp]
  FFF26B96  B17B              movu.b  5[r7], r3
  FFF26B98  716201            add     #1, r6, r2
  FFF26B9B  39A9E4            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF26B9E  6240              add     #4, sp
  FFF26BA0  C5760706          mov.b   7[r7], 6[r6]
  FFF26BA4  0591B1FE          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF26BA8  6101              cmp     #0, r1
  FFF26BAA  FCDB51            scne.l  r5
  FFF26BAD  FBF2A2B20000      mov.l   #byte_B2A2, r15  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF26BB3  C7F50A            mov.b   r5, 0Ah[r15]
  FFF26BB6  3F6805            rtsd    #14h, r6-r8
