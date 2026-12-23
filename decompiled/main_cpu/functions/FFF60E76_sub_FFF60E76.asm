; ============================================================================
; Function: sub_FFF60E76
; Address:  0xFFF60E76 - 0xFFF6104A (size=468 bytes, chunks=1)
; Callees (11):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF796BD (sub_FFF796BD) [Code_Near_Call]
;   -> 0xFFF78653 (sub_FFF78653) [Code_Near_Call]
;   -> 0xFFF7A265 (sub_FFF7A265) [Code_Near_Call]
;   -> 0xFFF7A315 (sub_FFF7A315) [Code_Near_Call]
;   -> 0xFFF71742 (sub_FFF71742) [Code_Near_Call]
;   -> 0xFFF7A1B8 (sub_FFF7A1B8) [Code_Near_Call]
;   -> 0xFFF76841 (sub_FFF76841) [Code_Near_Call]
;   -> 0xFFF76584 (sub_FFF76584) [Code_Near_Call]
;   -> 0xFFF7A680 (sub_FFF7A680) [Code_Near_Call]
;   -> 0xFFF79CED (sub_FFF79CED) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F066: 'sd0*'
; ============================================================================

sub_FFF60E76:
  ; XREF IN: 0xFFF87700(Data_Offset)
  FFF60E76  6E69              pushm   r6-r9
  FFF60E78  7200E0FC          add     #-320h, sp, sp
  FFF60E7C  FB2266F0F9FF      mov.l   #aSd0_1, r2; "sd0*"  ; XREF OUT: 0xFFF9F066:aSd0_1
  FFF60E82  EF01              mov.l   sp, r1
  FFF60E84  6653              mov.l   #5, r3
  FFF60E86  7F8F              smovf
  FFF60E88  6608              mov.l   #0, r8
  FFF60E8A  ED09CF            mov.l   320h+arg_8[sp], r9
  FFF60E8D  EF91              mov.l   r9, r1
  FFF60E8F  05726F01          bsr.a   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF60E93  EF17              mov.l   r1, r7
  FFF60E95  710208            add     #320h+var_318, sp, r2
  FFF60E98  EF91              mov.l   r9, r1
  FFF60E9A  05238801          bsr.a   sub_FFF796BD  ; XREF OUT: 0xFFF796BD:sub_FFF796BD
  FFF60E9E  711600            add     #0, r1, r6
  FFF60EA1  210E              bne.b   loc_FFF60EAF  ; XREF OUT: 0xFFF60EAF:loc_FFF60EAF
  FFF60EA3  6618              mov.l   #1, r8
  FFF60EA5  EF82              mov.l   r8, r2
  FFF60EA7  EF91              mov.l   r9, r1
  FFF60EA9  05AA7701          bsr.a   sub_FFF78653  ; XREF OUT: 0xFFF78653:sub_FFF78653
  FFF60EAD  2E79              bra.b   loc_FFF60F26  ; XREF OUT: 0xFFF60F26:loc_FFF60F26
loc_FFF60EAF:
  ; XREF IN: 0xFFF60EA1(Code_Near_Jump)
  FFF60EAF  7606FAB9          cmp     #-4606h, r6
  FFF60EB3  2175              bne.b   loc_FFF60F28  ; XREF OUT: 0xFFF60F28:loc_FFF60F28
  FFF60EB5  8885              mov.b   320h+var_31E[sp], r5
  FFF60EB7  72018800          add     #320h+var_298, sp, r1
  FFF60EBB  4B75              add     r7, r5
  FFF60EBD  8085              mov.b   r5, 320h+var_31E[sp]
  FFF60EBF  754350            mov.l   #50h, r3 ; 'P'
  FFF60EC2  6602              mov.l   #0, r2
  FFF60EC4  7F88              sstr.b
  FFF60EC6  72028800          add     #320h+var_298, sp, r2
  FFF60ECA  EF01              mov.l   sp, r1
  FFF60ECC  05999301          bsr.a   sub_FFF7A265  ; XREF OUT: 0xFFF7A265:sub_FFF7A265
  FFF60ED0  711600            add     #0, r1, r6
  FFF60ED3  213B              bne.b   loc_FFF60F0E  ; XREF OUT: 0xFFF60F0E:loc_FFF60F0E
  FFF60ED5  6643              mov.l   #4, r3
  FFF60ED7  72048900          add     #320h+var_297, sp, r4
loc_FFF60EDB:
  ; XREF IN: 0xFFF60F0B(Code_Near_Jump)
  FFF60EDB  5845              movu.b  [r4], r5
  FFF60EDD  6115              cmp     #1, r5
  FFF60EDF  2027              beq.b   loc_FFF60F06  ; XREF OUT: 0xFFF60F06:loc_FFF60F06
  FFF60EE1  6145              cmp     #4, r5
  FFF60EE3  2023              beq.b   loc_FFF60F06  ; XREF OUT: 0xFFF60F06:loc_FFF60F06
  FFF60EE5  6165              cmp     #6, r5
  FFF60EE7  201F              beq.b   loc_FFF60F06  ; XREF OUT: 0xFFF60F06:loc_FFF60F06
  FFF60EE9  61C5              cmp     #0Ch, r5
  FFF60EEB  201B              beq.b   loc_FFF60F06  ; XREF OUT: 0xFFF60F06:loc_FFF60F06
  FFF60EED  61B5              cmp     #0Bh, r5
  FFF60EEF  2017              beq.b   loc_FFF60F06  ; XREF OUT: 0xFFF60F06:loc_FFF60F06
  FFF60EF1  61E5              cmp     #0Eh, r5
  FFF60EF3  2013              beq.b   loc_FFF60F06  ; XREF OUT: 0xFFF60F06:loc_FFF60F06
  FFF60EF5  75551B            cmp     #1Bh, r5
  FFF60EF8  200E              beq.b   loc_FFF60F06  ; XREF OUT: 0xFFF60F06:loc_FFF60F06
  FFF60EFA  75551C            cmp     #1Ch, r5
  FFF60EFD  11                beq.s   loc_FFF60F06  ; XREF OUT: 0xFFF60F06:loc_FFF60F06
  FFF60EFE  75551E            cmp     #1Eh, r5
  FFF60F01  15                beq.s   loc_FFF60F06  ; XREF OUT: 0xFFF60F06:loc_FFF60F06
  FFF60F02  FB6A7BB9          mov.l   #-4685h, r6
loc_FFF60F06:
  ; XREF IN: 0xFFF60EDF(Code_Near_Jump), 0xFFF60EE3(Code_Near_Jump), 0xFFF60EE7(Code_Near_Jump), 0xFFF60EEB(Code_Near_Jump), 0xFFF60EEF(Code_Near_Jump), 0xFFF60EF3(Code_Near_Jump), 0xFFF60EF8(Code_Near_Jump), 0xFFF60EFD(Code_Near_Jump), ... (+1)
  FFF60F06  714414            add     #14h, r4, r4
  FFF60F09  6013              sub     #1, r3
  FFF60F0B  21D0              bne.b   loc_FFF60EDB  ; XREF OUT: 0xFFF60EDB:loc_FFF60EDB
  FFF60F0D  0F                bra.s   loc_FFF60F14  ; XREF OUT: 0xFFF60F14:loc_FFF60F14
loc_FFF60F0E:
  ; XREF IN: 0xFFF60ED3(Code_Near_Jump)
  FFF60F0E  7606FDB9          cmp     #-4603h, r6
  FFF60F12  201B              beq.b   loc_FFF60F2D  ; XREF OUT: 0xFFF60F2D:loc_FFF60F2D
loc_FFF60F14:
  ; XREF IN: 0xFFF60F0D(Code_Near_Jump)
  FFF60F14  76067BB9          cmp     #-4685h, r6
  FFF60F18  2110              bne.b   loc_FFF60F28  ; XREF OUT: 0xFFF60F28:loc_FFF60F28
  FFF60F1A  72038800          add     #320h+var_298, sp, r3
  FFF60F1E  EF01              mov.l   sp, r1
  FFF60F20  6612              mov.l   #1, r2
  FFF60F22  05F39301          bsr.a   sub_FFF7A315  ; XREF OUT: 0xFFF7A315:sub_FFF7A315
loc_FFF60F26:
  ; XREF IN: 0xFFF60EAD(Code_Near_Jump)
  FFF60F26  EF16              mov.l   r1, r6
loc_FFF60F28:
  ; XREF IN: 0xFFF60EB3(Code_Near_Jump), 0xFFF60F18(Code_Near_Jump)
  FFF60F28  6106              cmp     #0, r6
  FFF60F2A  3B1B01            bne.w   loc_FFF61045  ; XREF OUT: 0xFFF61045:loc_FFF61045
loc_FFF60F2D:
  ; XREF IN: 0xFFF60F12(Code_Near_Jump)
  FFF60F2D  7201D800          add     #320h+var_248, sp, r1
  FFF60F31  754334            mov.l   #34h, r3 ; '4'
  FFF60F34  6602              mov.l   #0, r2
  FFF60F36  7F88              sstr.b
  FFF60F38  6040              sub     #4, sp
  FFF60F3A  6602              mov.l   #0, r2
  FFF60F3C  F80400            mov.b   #0, 324h+var_324[sp]
  FFF60F3F  72041001          add     #324h+var_214, sp, r4
  FFF60F43  6613              mov.l   #1, r3
  FFF60F45  EF21              mov.l   r2, r1
  FFF60F47  05FB0701          bsr.a   sub_FFF71742  ; XREF OUT: 0xFFF71742:sub_FFF71742
  FFF60F4B  6240              add     #4, sp
  FFF60F4D  72028800          add     #320h+var_298, sp, r2
  FFF60F51  72010C01          add     #320h+var_214, sp, r1
  FFF60F55  05639201          bsr.a   sub_FFF7A1B8  ; XREF OUT: 0xFFF7A1B8:sub_FFF7A1B8
  FFF60F59  ED0526            mov.l   320h+var_288[sp], r5
  FFF60F5C  7705000040        cmp     #400000h, r5
  FFF60F61  2235              bgeu.b  loc_FFF60F96  ; XREF OUT: 0xFFF60F96:loc_FFF60F96
  FFF60F63  6627              mov.l   #2, r7
  FFF60F65  ED02D1            mov.l   320h+arg_10[sp], r2
  FFF60F68  C707D8            mov.b   r7, 320h+var_248[sp]
  FFF60F6B  7201D900          add     #320h+var_247, sp, r1
  FFF60F6F  66B3              mov.l   #0Bh, r3
  FFF60F71  7F8F              smovf
  FFF60F73  72010C03          add     #320h+var_14, sp, r1
  FFF60F77  754314            mov.l   #14h, r3
  FFF60F7A  6602              mov.l   #0, r2
  FFF60F7C  7F88              sstr.b
  FFF60F7E  72050C03          add     #320h+var_14, sp, r5
  FFF60F82  7EA5              push.l  r5
  FFF60F84  6602              mov.l   #0, r2
  FFF60F86  7204DC00          add     #324h+var_248, sp, r4
  FFF60F8A  EF23              mov.l   r2, r3
  FFF60F8C  EF91              mov.l   r9, r1
  FFF60F8E  05B35801          bsr.a   sub_FFF76841  ; XREF OUT: 0xFFF76841:sub_FFF76841
  FFF60F92  6240              add     #4, sp
  FFF60F94  2E7C              bra.b   loc_FFF61010  ; XREF OUT: 0xFFF61010:loc_FFF61010
loc_FFF60F96:
  ; XREF IN: 0xFFF60F61(Code_Near_Jump)
  FFF60F96  6637              mov.l   #3, r7
  FFF60F98  C707D8            mov.b   r7, 320h+var_248[sp]
  FFF60F9B  6603              mov.l   #0, r3
  FFF60F9D  0F                bra.s   loc_FFF60FA4  ; XREF OUT: 0xFFF60FA4:loc_FFF60FA4
loc_FFF60F9E:
  ; XREF IN: 0xFFF60FB5(Code_Near_Jump)
  FFF60F9E  4754              cmp     r5, r4
  FFF60FA0  2217              bgeu.b  loc_FFF60FB7  ; XREF OUT: 0xFFF60FB7:loc_FFF60FB7
  FFF60FA2  6213              add     #1, r3
loc_FFF60FA4:
  ; XREF IN: 0xFFF60F9D(Code_Near_Jump)
  FFF60FA4  5B33              movu.b  r3, r3
  FFF60FA6  FB22AC77F8FF      mov.l   #unk_FFF877AC, r2  ; XREF OUT: 0xFFF877AC:unk_FFF877AC
  FFF60FAC  FDC334            shll    #3, r3, r4
  FFF60FAF  4B42              add     r4, r2
  FFF60FB1  EC24              mov.l   [r2], r4
  FFF60FB3  6104              cmp     #0, r4
  FFF60FB5  21E9              bne.b   loc_FFF60F9E  ; XREF OUT: 0xFFF60F9E:loc_FFF60F9E
loc_FFF60FB7:
  ; XREF IN: 0xFFF60FA0(Code_Near_Jump)
  FFF60FB7  B125              movu.b  4[r2], r5
  FFF60FB9  7201D900          add     #320h+var_247, sp, r1
  FFF60FBD  E70539            mov.l   r5, 320h+var_23C[sp]
  FFF60FC0  B12D              movu.b  5[r2], r5
  FFF60FC2  ED02D1            mov.l   320h+arg_10[sp], r2
  FFF60FC5  E7053C            mov.l   r5, 320h+var_230[sp]
  FFF60FC8  66B3              mov.l   #0Bh, r3
  FFF60FCA  7F8F              smovf
  FFF60FCC  72010C03          add     #320h+var_14, sp, r1
  FFF60FD0  754314            mov.l   #14h, r3
  FFF60FD3  6602              mov.l   #0, r2
  FFF60FD5  7F88              sstr.b
  FFF60FD7  6603              mov.l   #0, r3
  FFF60FD9  ED0426            mov.l   320h+var_288[sp], r4
  FFF60FDC  0F                bra.s   loc_FFF60FE3  ; XREF OUT: 0xFFF60FE3:loc_FFF60FE3
loc_FFF60FDD:
  ; XREF IN: 0xFFF60FF4(Code_Near_Jump)
  FFF60FDD  4745              cmp     r4, r5
  FFF60FDF  2217              bgeu.b  loc_FFF60FF6  ; XREF OUT: 0xFFF60FF6:loc_FFF60FF6
  FFF60FE1  6213              add     #1, r3
loc_FFF60FE3:
  ; XREF IN: 0xFFF60FDC(Code_Near_Jump)
  FFF60FE3  5B33              movu.b  r3, r3
  FFF60FE5  FB22D477F8FF      mov.l   #unk_FFF877D4, r2  ; XREF OUT: 0xFFF877D4:unk_FFF877D4
  FFF60FEB  FDC335            shll    #3, r3, r5
  FFF60FEE  4B52              add     r5, r2
  FFF60FF0  EC25              mov.l   [r2], r5
  FFF60FF2  6105              cmp     #0, r5
  FFF60FF4  21E9              bne.b   loc_FFF60FDD  ; XREF OUT: 0xFFF60FDD:loc_FFF60FDD
loc_FFF60FF6:
  ; XREF IN: 0xFFF60FDF(Code_Near_Jump)
  FFF60FF6  B12D              movu.b  5[r2], r5
  FFF60FF8  72030C03          add     #320h+var_14, sp, r3
  FFF60FFC  DB058A01          mov.w   r5, 320h+var_C[sp]
  FFF61000  B125              movu.b  4[r2], r5
  FFF61002  7202D800          add     #320h+var_248, sp, r2
  FFF61006  DB058B01          mov.w   r5, 320h+var_A[sp]
  FFF6100A  EF91              mov.l   r9, r1
  FFF6100C  05785501          bsr.a   sub_FFF76584  ; XREF OUT: 0xFFF76584:sub_FFF76584
loc_FFF61010:
  ; XREF IN: 0xFFF60F94(Code_Near_Jump)
  FFF61010  EF16              mov.l   r1, r6
  FFF61012  4771              cmp     r7, r1
  FFF61014  211E              bne.b   loc_FFF61032  ; XREF OUT: 0xFFF61032:loc_FFF61032
  FFF61016  6602              mov.l   #0, r2
  FFF61018  EF91              mov.l   r9, r1
  FFF6101A  05669601          bsr.a   sub_FFF7A680  ; XREF OUT: 0xFFF7A680:sub_FFF7A680
  FFF6101E  711600            add     #0, r1, r6
  FFF61021  2111              bne.b   loc_FFF61032  ; XREF OUT: 0xFFF61032:loc_FFF61032
  FFF61023  6108              cmp     #0, r8
  FFF61025  2120              bne.b   loc_FFF61045  ; XREF OUT: 0xFFF61045:loc_FFF61045
  FFF61027  FB32A4170000      mov.l   #byte_17A4, r3  ; XREF OUT: 0x000017A4:byte_17A4
  FFF6102D  F83601            mov.l   #1, [r3]
  FFF61030  2E15              bra.b   loc_FFF61045  ; XREF OUT: 0xFFF61045:loc_FFF61045
loc_FFF61032:
  ; XREF IN: 0xFFF61014(Code_Near_Jump), 0xFFF61021(Code_Near_Jump)
  FFF61032  05BB8C01          bsr.a   sub_FFF79CED  ; XREF OUT: 0xFFF79CED:sub_FFF79CED
  FFF61036  6101              cmp     #0, r1
  FFF61038  FCDB51            scne.l  r5
  FFF6103B  7E15              neg     r5
  FFF6103D  FB32A4170000      mov.l   #byte_17A4, r3  ; XREF OUT: 0x000017A4:byte_17A4
  FFF61043  E335              mov.l   r5, [r3]
loc_FFF61045:
  ; XREF IN: 0xFFF60F2A(Code_Near_Jump), 0xFFF61025(Code_Near_Jump), 0xFFF61030(Code_Near_Jump)
  FFF61045  EF61              mov.l   r6, r1
  FFF61047  3F69CC            rtsd    #330h, r6-r9
