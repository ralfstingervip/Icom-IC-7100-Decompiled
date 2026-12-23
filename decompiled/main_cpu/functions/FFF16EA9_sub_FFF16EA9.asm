; ============================================================================
; Function: sub_FFF16EA9
; Address:  0xFFF16EA9 - 0xFFF16F66 (size=189 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF16B5D (sub_FFF16B2A) [Code_Near_Call]
;   <- 0xFFF17004 (sub_FFF16F90) [Code_Near_Call]
;   <- 0xFFF23D9A (sub_FFF23D86) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1705B (sub_FFF1705B) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF16EA9:
  ; XREF IN: 0xFFF16B5D(Code_Near_Call), 0xFFF17004(Code_Near_Call), 0xFFF23D9A(Code_Near_Call)
  FFF16EA9  6E69              pushm   r6-r9
  FFF16EAB  FBF248060000      mov.l   #byte_648, r15  ; XREF OUT: 0x00000648:byte_648
  FFF16EB1  59F506            movu.b  6[r15], r5
  FFF16EB4  5B18              movu.b  r1, r8
  FFF16EB6  6647              mov.l   #4, r7
  FFF16EB8  6612              mov.l   #1, r2
  FFF16EBA  6105              cmp     #0, r5
  FFF16EBC  1D                bne.s   loc_FFF16EC1  ; XREF OUT: 0xFFF16EC1:loc_FFF16EC1
  FFF16EBD  F9F40601          mov.b   #1, 6[r15]
loc_FFF16EC1:
  ; XREF IN: 0xFFF16EBC(Code_Near_Jump)
  FFF16EC1  59F305            movu.b  5[r15], r3
  FFF16EC4  ECF4              mov.l   [r15], r4
  FFF16EC6  59F904            movu.b  4[r15], r9
  FFF16EC9  59F509            movu.b  9[r15], r5
  FFF16ECC  FF2643            add     r4, r3, r6
  FFF16ECF  4B49              add     r4, r9
  FFF16ED1  6125              cmp     #2, r5
  FFF16ED3  2406              bgtu.b  loc_FFF16ED9  ; XREF OUT: 0xFFF16ED9:loc_FFF16ED9
  FFF16ED5  6123              cmp     #2, r3
  FFF16ED7  2010              beq.b   loc_FFF16EE7  ; XREF OUT: 0xFFF16EE7:loc_FFF16EE7
loc_FFF16ED9:
  ; XREF IN: 0xFFF16ED3(Code_Near_Jump)
  FFF16ED9  6135              cmp     #3, r5
  FFF16EDB  1C                bne.s   loc_FFF16EDF  ; XREF OUT: 0xFFF16EDF:loc_FFF16EDF
  FFF16EDC  6133              cmp     #3, r3
  FFF16EDE  11                beq.s   loc_FFF16EE7  ; XREF OUT: 0xFFF16EE7:loc_FFF16EE7
loc_FFF16EDF:
  ; XREF IN: 0xFFF16EDB(Code_Near_Jump)
  FFF16EDF  6155              cmp     #5, r5
  FFF16EE1  2110              bne.b   loc_FFF16EF1  ; XREF OUT: 0xFFF16EF1:loc_FFF16EF1
  FFF16EE3  6113              cmp     #1, r3
  FFF16EE5  210C              bne.b   loc_FFF16EF1  ; XREF OUT: 0xFFF16EF1:loc_FFF16EF1
loc_FFF16EE7:
  ; XREF IN: 0xFFF16ED7(Code_Near_Jump), 0xFFF16EDE(Code_Near_Jump)
  FFF16EE7  EF81              mov.l   r8, r1
  FFF16EE9  397201            bsr.w   sub_FFF1705B  ; XREF OUT: 0xFFF1705B:sub_FFF1705B
  FFF16EEC  6101              cmp     #0, r1
  FFF16EEE  FCDB21            scne.l  r2
loc_FFF16EF1:
  ; XREF IN: 0xFFF16EE1(Code_Near_Jump), 0xFFF16EE5(Code_Near_Jump)
  FFF16EF1  FBF248060000      mov.l   #byte_648, r15  ; XREF OUT: 0x00000648:byte_648
  FFF16EF7  59F109            movu.b  9[r15], r1
  FFF16EFA  6181              cmp     #8, r1
  FFF16EFC  18                bne.s   loc_FFF16F04  ; XREF OUT: 0xFFF16F04:loc_FFF16F04
  FFF16EFD  59F507            movu.b  7[r15], r5
  FFF16F00  6105              cmp     #0, r5
  FFF16F02  205B              beq.b   loc_FFF16F5D  ; XREF OUT: 0xFFF16F5D:loc_FFF16F5D
loc_FFF16F04:
  ; XREF IN: 0xFFF16EFC(Code_Near_Jump)
  FFF16F04  6102              cmp     #0, r2
  FFF16F06  2057              beq.b   loc_FFF16F5D  ; XREF OUT: 0xFFF16F5D:loc_FFF16F5D
  FFF16F08  6121              cmp     #2, r1
  FFF16F0A  2409              bgtu.b  loc_FFF16F13  ; XREF OUT: 0xFFF16F13:loc_FFF16F13
  FFF16F0C  59F505            movu.b  5[r15], r5
  FFF16F0F  6125              cmp     #2, r5
  FFF16F11  2520              bleu.b  loc_FFF16F31  ; XREF OUT: 0xFFF16F31:loc_FFF16F31
loc_FFF16F13:
  ; XREF IN: 0xFFF16F0A(Code_Near_Jump)
  FFF16F13  6131              cmp     #3, r1
  FFF16F15  18                bne.s   loc_FFF16F1D  ; XREF OUT: 0xFFF16F1D:loc_FFF16F1D
  FFF16F16  59F505            movu.b  5[r15], r5
  FFF16F19  6135              cmp     #3, r5
  FFF16F1B  2516              bleu.b  loc_FFF16F31  ; XREF OUT: 0xFFF16F31:loc_FFF16F31
loc_FFF16F1D:
  ; XREF IN: 0xFFF16F15(Code_Near_Jump)
  FFF16F1D  6151              cmp     #5, r1
  FFF16F1F  18                bne.s   loc_FFF16F27  ; XREF OUT: 0xFFF16F27:loc_FFF16F27
  FFF16F20  59F505            movu.b  5[r15], r5
  FFF16F23  6115              cmp     #1, r5
  FFF16F25  250C              bleu.b  loc_FFF16F31  ; XREF OUT: 0xFFF16F31:loc_FFF16F31
loc_FFF16F27:
  ; XREF IN: 0xFFF16F1F(Code_Near_Jump)
  FFF16F27  6181              cmp     #8, r1
  FFF16F29  10                beq.s   loc_FFF16F31  ; XREF OUT: 0xFFF16F31:loc_FFF16F31
  FFF16F2A  5865              movu.b  [r6], r5
  FFF16F2C  755520            cmp     #20h, r5 ; ' '
  FFF16F2F  202E              beq.b   loc_FFF16F5D  ; XREF OUT: 0xFFF16F5D:loc_FFF16F5D
loc_FFF16F31:
  ; XREF IN: 0xFFF16F11(Code_Near_Jump), 0xFFF16F1B(Code_Near_Jump), 0xFFF16F25(Code_Near_Jump), 0xFFF16F29(Code_Near_Jump)
  FFF16F31  59F204            movu.b  4[r15], r2
  FFF16F34  59F305            movu.b  5[r15], r3
  FFF16F37  6012              sub     #1, r2
  FFF16F39  4723              cmp     r2, r3
  FFF16F3B  2822              bge.b   loc_FFF16F5D  ; XREF OUT: 0xFFF16F5D:loc_FFF16F5D
  FFF16F3D  6213              add     #1, r3
  FFF16F3F  C7F305            mov.b   r3, 5[r15]
  FFF16F42  6216              add     #1, r6
  FFF16F44  6637              mov.l   #3, r7
  FFF16F46  6151              cmp     #5, r1
  FFF16F48  2506              bleu.b  loc_FFF16F4E  ; XREF OUT: 0xFFF16F4E:loc_FFF16F4E
  FFF16F4A  6181              cmp     #8, r1
  FFF16F4C  2111              bne.b   loc_FFF16F5D  ; XREF OUT: 0xFFF16F5D:loc_FFF16F5D
loc_FFF16F4E:
  ; XREF IN: 0xFFF16F48(Code_Near_Jump)
  FFF16F4E  6108              cmp     #0, r8
  FFF16F50  200D              beq.b   loc_FFF16F5D  ; XREF OUT: 0xFFF16F5D:loc_FFF16F5D
  FFF16F52  754520            mov.l   #20h, r5 ; ' '
  FFF16F55  0C                bra.s   loc_FFF16F59  ; XREF OUT: 0xFFF16F59:loc_FFF16F59
loc_FFF16F56:
  ; XREF IN: 0xFFF16F5B(Code_Near_Jump)
  FFF16F56  FD2065            mov.b   r5, [r6+]
loc_FFF16F59:
  ; XREF IN: 0xFFF16F55(Code_Near_Jump)
  FFF16F59  4796              cmp     r9, r6
  FFF16F5B  23FB              bltu.b  loc_FFF16F56  ; XREF OUT: 0xFFF16F56:loc_FFF16F56
loc_FFF16F5D:
  ; XREF IN: 0xFFF16F02(Code_Near_Jump), 0xFFF16F06(Code_Near_Jump), 0xFFF16F2F(Code_Near_Jump), 0xFFF16F3B(Code_Near_Jump), 0xFFF16F4C(Code_Near_Jump), 0xFFF16F50(Code_Near_Jump)
  FFF16F5D  05AB6E03          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF16F61  EF71              mov.l   r7, r1
  FFF16F63  3F6904            rtsd    #10h, r6-r9
