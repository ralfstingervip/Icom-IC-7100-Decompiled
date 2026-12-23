; ============================================================================
; Function: sub_FFF62DB2
; Address:  0xFFF62DB2 - 0xFFF62F32 (size=384 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63A44 (sub_FFF639A5) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF651DE (sub_FFF651DE) [Code_Near_Call]
;   -> 0xFFF614C6 (sub_FFF614C6) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF63147 (sub_FFF63147) [Code_Near_Call]
;   -> 0xFFF6522B (sub_FFF6522B) [Code_Near_Call]
;   -> 0xFFF5EB27 (sub_FFF5EB27) [Code_Near_Call]
;   -> 0xFFF5E2C9 (sub_FFF5E2C9) [Code_Near_Call]
;   -> 0xFFF61566 (sub_FFF61566) [Code_Near_Call]
; ============================================================================

sub_FFF62DB2:
  ; XREF IN: 0xFFF63A44(Code_Near_Call)
  FFF62DB2  6E6D              pushm   r6-r13
  FFF62DB4  60C0              sub     #0Ch, sp
  FFF62DB6  FBC2D0190000      mov.l   #byte_19D0, r12  ; XREF OUT: 0x000019D0:byte_19D0
  FFF62DBC  EF19              mov.l   r1, r9
  FFF62DBE  EFC1              mov.l   r12, r1
  FFF62DC0  EF3D              mov.l   r3, r13
  FFF62DC2  EF2B              mov.l   r2, r11
  FFF62DC4  5B48              movu.b  r4, r8
  FFF62DC6  0534A0FF          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF62DCA  FBF20D1A0100      mov.l   #byte_11A0D, r15  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF62DD0  58F5              movu.b  [r15], r5
  FFF62DD2  6115              cmp     #1, r5
  FFF62DD4  3AF900            beq.w   loc_FFF62ECD  ; XREF OUT: 0xFFF62ECD:loc_FFF62ECD
  FFF62DD7  6125              cmp     #2, r5
  FFF62DD9  3AF400            beq.w   loc_FFF62ECD  ; XREF OUT: 0xFFF62ECD:loc_FFF62ECD
  FFF62DDC  FB721C78F8FF      mov.l   #unk_FFF8781C, r7  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF62DE2  A974              mov.l   10h[r7], r4
  FFF62DE4  EC45              mov.l   [r4], r5
  FFF62DE6  0685750F          cmp     3Ch[r7].l, r5
  FFF62DEA  2905              blt.b   loc_FFF62DEF  ; XREF OUT: 0xFFF62DEF:loc_FFF62DEF
  FFF62DEC  38DC00            bra.w   loc_FFF62EC8  ; XREF OUT: 0xFFF62EC8:loc_FFF62EC8
loc_FFF62DEF:
  ; XREF IN: 0xFFF62DEA(Code_Near_Jump)
  FFF62DEF  6108              cmp     #0, r8
  FFF62DF1  3AB000            beq.w   loc_FFF62EA1  ; XREF OUT: 0xFFF62EA1:loc_FFF62EA1
  FFF62DF4  A9FC              mov.l   1Ch[r7], r4
  FFF62DF6  EC45              mov.l   [r4], r5
  FFF62DF8  6105              cmp     #0, r5
  FFF62DFA  2805              bge.b   loc_FFF62DFF  ; XREF OUT: 0xFFF62DFF:loc_FFF62DFF
  FFF62DFC  38CC00            bra.w   loc_FFF62EC8  ; XREF OUT: 0xFFF62EC8:loc_FFF62EC8
loc_FFF62DFF:
  ; XREF IN: 0xFFF62DFA(Code_Near_Jump)
  FFF62DFF  77053F420F        cmp     #0F423Fh, r5
  FFF62E04  2505              bleu.b  loc_FFF62E09  ; XREF OUT: 0xFFF62E09:loc_FFF62E09
  FFF62E06  38C200            bra.w   loc_FFF62EC8  ; XREF OUT: 0xFFF62EC8:loc_FFF62EC8
loc_FFF62E09:
  ; XREF IN: 0xFFF62E04(Code_Near_Jump)
  FFF62E09  6606              mov.l   #0, r6
  FFF62E0B  AA79              mov.l   24h[r7], r1
  FFF62E0D  EF62              mov.l   r6, r2
  FFF62E0F  05CF2300          bsr.a   sub_FFF651DE  ; XREF OUT: 0xFFF651DE:sub_FFF651DE
  FFF62E13  FBF2D0190000      mov.l   #byte_19D0, r15  ; XREF OUT: 0x000019D0:byte_19D0
  FFF62E19  A9FD              mov.l   1Ch[r7], r5
  FFF62E1B  C3F8              mov.b   r8, [r15]
  FFF62E1D  E45F01            mov.l   [r5], 4[r15]
  FFF62E20  EF1A              mov.l   r1, r10
  FFF62E22  E7F102            mov.l   r1, 8[r15]
  FFF62E25  EFC3              mov.l   r12, r3
  FFF62E27  EF62              mov.l   r6, r2
  FFF62E29  EF91              mov.l   r9, r1
  FFF62E2B  059BE6FF          bsr.a   sub_FFF614C6  ; XREF OUT: 0xFFF614C6:sub_FFF614C6
  FFF62E2F  754246            mov.l   #46h, r2 ; 'F'
  FFF62E32  39E5F9            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF62E35  711500            add     #0, r1, r5
  FFF62E38  3BF500            bne.w   loc_FFF62F2D  ; XREF OUT: 0xFFF62F2D:loc_FFF62F2D
  FFF62E3B  A9FC              mov.l   1Ch[r7], r4
  FFF62E3D  EC45              mov.l   [r4], r5
  FFF62E3F  6215              add     #1, r5
  FFF62E41  E345              mov.l   r5, [r4]
  FFF62E43  6108              cmp     #0, r8
  FFF62E45  202F              beq.b   loc_FFF62E74  ; XREF OUT: 0xFFF62E74:loc_FFF62E74
  FFF62E47  71B209            add     #9, r11, r2
  FFF62E4A  EF01              mov.l   sp, r1
  FFF62E4C  6663              mov.l   #6, r3
  FFF62E4E  056C80FB          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF62E52  EC05              mov.l   0Ch+var_C[sp], r5
  FFF62E54  E70A01            mov.l   r10, 0Ch+var_8[sp]
  FFF62E57  6885              shlr    #8, r5
  FFF62E59  E305              mov.l   r5, 0Ch+var_C[sp]
  FFF62E5B  A085              mov.l   r5, 0Ch+var_4[sp]
  FFF62E5D  6040              sub     #4, sp
  FFF62E5F  A975              mov.l   10h[r7], r5
  FFF62E61  A883              mov.l   10h+var_8[sp], r3
  FFF62E63  A88C              mov.l   10h+var_4[sp], r4
  FFF62E65  EC52              mov.l   [r5], r2
  FFF62E67  ABF1              mov.l   38h[r7], r1
  FFF62E69  F809B004          mov.w   #4B0h, 10h+var_10[sp]
  FFF62E6D  39DA02            bsr.w   sub_FFF63147  ; XREF OUT: 0xFFF63147:sub_FFF63147
  FFF62E70  6240              add     #4, sp
  FFF62E72  EF16              mov.l   r1, r6
loc_FFF62E74:
  ; XREF IN: 0xFFF62E45(Code_Near_Jump)
  FFF62E74  AA79              mov.l   24h[r7], r1
  FFF62E76  6602              mov.l   #0, r2
  FFF62E78  05B32300          bsr.a   sub_FFF6522B  ; XREF OUT: 0xFFF6522B:sub_FFF6522B
  FFF62E7C  A974              mov.l   10h[r7], r4
  FFF62E7E  EFC1              mov.l   r12, r1
  FFF62E80  EC45              mov.l   [r4], r5
  FFF62E82  6215              add     #1, r5
  FFF62E84  E345              mov.l   r5, [r4]
  FFF62E86  05749FFF          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF62E8A  FBF2D0190000      mov.l   #byte_19D0, r15  ; XREF OUT: 0x000019D0:byte_19D0
  FFF62E90  A975              mov.l   10h[r7], r5
  FFF62E92  E7FA03            mov.l   r10, 0Ch[r15]
  FFF62E95  5873              movu.b  [r7], r3
  FFF62E97  EC52              mov.l   [r5], r2
  FFF62E99  EF61              mov.l   r6, r1
  FFF62E9B  058CBCFF          bsr.a   sub_FFF5EB27  ; XREF OUT: 0xFFF5EB27:sub_FFF5EB27
  FFF62E9F  2E19              bra.b   loc_FFF62EB8  ; XREF OUT: 0xFFF62EB8:loc_FFF62EB8
loc_FFF62EA1:
  ; XREF IN: 0xFFF62DF1(Code_Near_Jump)
  FFF62EA1  EF91              mov.l   r9, r1
  FFF62EA3  0526B4FF          bsr.a   sub_FFF5E2C9  ; XREF OUT: 0xFFF5E2C9:sub_FFF5E2C9
  FFF62EA7  711500            add     #0, r1, r5
  FFF62EAA  3B8300            bne.w   loc_FFF62F2D  ; XREF OUT: 0xFFF62F2D:loc_FFF62F2D
  FFF62EAD  AB05              mov.l   0Ch+arg_0[sp], r5
  FFF62EAF  FBF2D0190000      mov.l   #byte_19D0, r15  ; XREF OUT: 0x000019D0:byte_19D0
  FFF62EB5  E7F503            mov.l   r5, 0Ch[r15]
loc_FFF62EB8:
  ; XREF IN: 0xFFF62E9F(Code_Near_Jump)
  FFF62EB8  EFC4              mov.l   r12, r4
  FFF62EBA  FB2A0104          mov.l   #401h, r2
  FFF62EBE  EF91              mov.l   r9, r1
  FFF62EC0  EFD3              mov.l   r13, r3
  FFF62EC2  05A4E6FF          bsr.a   sub_FFF61566  ; XREF OUT: 0xFFF61566:sub_FFF61566
  FFF62EC6  2E5F              bra.b   loc_FFF62F25  ; XREF OUT: 0xFFF62F25:loc_FFF62F25
loc_FFF62EC8:
  ; XREF IN: 0xFFF62DEC(Code_Near_Jump), 0xFFF62DFC(Code_Near_Jump), 0xFFF62E06(Code_Near_Jump)
  FFF62EC8  FB56F5            mov.l   #-0Bh, r5
  FFF62ECB  2E62              bra.b   loc_FFF62F2D  ; XREF OUT: 0xFFF62F2D:loc_FFF62F2D
loc_FFF62ECD:
  ; XREF IN: 0xFFF62DD4(Code_Near_Jump), 0xFFF62DD9(Code_Near_Jump)
  FFF62ECD  EFC3              mov.l   r12, r3
  FFF62ECF  6602              mov.l   #0, r2
  FFF62ED1  EF91              mov.l   r9, r1
  FFF62ED3  05F3E5FF          bsr.a   sub_FFF614C6  ; XREF OUT: 0xFFF614C6:sub_FFF614C6
  FFF62ED7  754246            mov.l   #46h, r2 ; 'F'
  FFF62EDA  393DF9            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF62EDD  EF15              mov.l   r1, r5
  FFF62EDF  7501FA            cmp     #-6, r1
  FFF62EE2  19                bne.s   loc_FFF62EEB  ; XREF OUT: 0xFFF62EEB:loc_FFF62EEB
  FFF62EE3  EF91              mov.l   r9, r1
  FFF62EE5  05E4B3FF          bsr.a   sub_FFF5E2C9  ; XREF OUT: 0xFFF5E2C9:sub_FFF5E2C9
  FFF62EE9  EF15              mov.l   r1, r5
loc_FFF62EEB:
  ; XREF IN: 0xFFF62EE2(Code_Near_Jump)
  FFF62EEB  6105              cmp     #0, r5
  FFF62EED  2140              bne.b   loc_FFF62F2D  ; XREF OUT: 0xFFF62F2D:loc_FFF62F2D
  FFF62EEF  EFC4              mov.l   r12, r4
  FFF62EF1  FB2A0104          mov.l   #401h, r2
  FFF62EF5  EF91              mov.l   r9, r1
  FFF62EF7  EFD3              mov.l   r13, r3
  FFF62EF9  056DE6FF          bsr.a   sub_FFF61566  ; XREF OUT: 0xFFF61566:sub_FFF61566
  FFF62EFD  FBF20D1A0100      mov.l   #byte_11A0D, r15  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF62F03  58F5              movu.b  [r15], r5
  FFF62F05  6125              cmp     #2, r5
  FFF62F07  211E              bne.b   loc_FFF62F25  ; XREF OUT: 0xFFF62F25:loc_FFF62F25
  FFF62F09  FB42461C0100      mov.l   #byte_11C46, r4  ; XREF OUT: 0x00011C46:byte_11C46
  FFF62F0F  5844              movu.b  [r4], r4
  FFF62F11  FB52BC170000      mov.l   #byte_17BC, r5  ; XREF OUT: 0x000017BC:byte_17BC
  FFF62F17  751418            mul     #18h, r4
  FFF62F1A  4B45              add     r4, r5
  FFF62F1C  FBF2D0190000      mov.l   #byte_19D0, r15  ; XREF OUT: 0x000019D0:byte_19D0
  FFF62F22  E1F504            mov.l   10h[r15], [r5]
loc_FFF62F25:
  ; XREF IN: 0xFFF62EC6(Code_Near_Jump), 0xFFF62F07(Code_Near_Jump)
  FFF62F25  754246            mov.l   #46h, r2 ; 'F'
  FFF62F28  39EFF8            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF62F2B  EF15              mov.l   r1, r5
loc_FFF62F2D:
  ; XREF IN: 0xFFF62E38(Code_Near_Jump), 0xFFF62EAA(Code_Near_Jump), 0xFFF62ECB(Code_Near_Jump), 0xFFF62EED(Code_Near_Jump)
  FFF62F2D  EF51              mov.l   r5, r1
  FFF62F2F  3F6D0B            rtsd    #2Ch, r6-r13
