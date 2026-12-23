; ============================================================================
; Function: sub_FFF09D8E
; Address:  0xFFF09D8E - 0xFFF09E05 (size=119 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF0736E (sub_FFF0736E) [Code_Near_Call]
;   -> 0xFFF0749A (sub_FFF0749A) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
; ============================================================================

sub_FFF09D8E:
  ; XREF IN: 0xFFF7DC24(Data_Offset)
  FFF09D8E  6E67              pushm   r6-r7
  FFF09D90  6080              sub     #8, sp
  FFF09D92  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF09D98  5A45B105          movu.b  5B1h[r4], r5
  FFF09D9C  EF17              mov.l   r1, r7
  FFF09D9E  6626              mov.l   #2, r6
  FFF09DA0  6105              cmp     #0, r5
  FFF09DA2  215E              bne.b   loc_FFF09E00  ; XREF OUT: 0xFFF09E00:loc_FFF09E00
  FFF09DA4  05069803          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF09DA8  6101              cmp     #0, r1
  FFF09DAA  2156              bne.b   loc_FFF09E00  ; XREF OUT: 0xFFF09E00:loc_FFF09E00
  FFF09DAC  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF09DB2  F457              btst    #7, [r5].b
  FFF09DB4  214C              bne.b   loc_FFF09E00  ; XREF OUT: 0xFFF09E00:loc_FFF09E00
  FFF09DB6  FB22C6890000      mov.l   #byte_89C6, r2  ; XREF OUT: 0x000089C6:byte_89C6
  FFF09DBC  EF01              mov.l   sp, r1
  FFF09DBE  5B73              movu.b  r7, r3
  FFF09DC0  39AED5            bsr.w   sub_FFF0736E  ; XREF OUT: 0xFFF0736E:sub_FFF0736E
  FFF09DC3  EF01              mov.l   sp, r1
  FFF09DC5  39D5D6            bsr.w   sub_FFF0749A  ; XREF OUT: 0xFFF0749A:sub_FFF0749A
  FFF09DC8  A009              mov.l   r1, 8+var_4[sp]
  FFF09DCA  B105              movu.b  8+var_4[sp], r5
  FFF09DCC  6105              cmp     #0, r5
  FFF09DCE  2132              bne.b   loc_FFF09E00  ; XREF OUT: 0xFFF09E00:loc_FFF09E00
  FFF09DD0  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF09DD6  C5050509          mov.b   8+var_3[sp], 9[r5]
  FFF09DDA  F50006            btst    #0, 8+var_2[sp].b
  FFF09DDD  FCFD5206          bmgeu   #7, 6[r5].b
  FFF09DE1  F50007            btst    #0, 8+var_1[sp].b
  FFF09DE4  FCE15205          bmgeu   #0, 5[r5].b
  FFF09DE8  05105103          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF09DEC  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF09DF2  594532            movu.b  32h[r4], r5
  FFF09DF5  6435              and     #3, r5
  FFF09DF7  6125              cmp     #2, r5
  FFF09DF9  1D                bne.s   loc_FFF09DFE  ; XREF OUT: 0xFFF09DFE:loc_FFF09DFE
  FFF09DFA  05A98503          bsr.a   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
loc_FFF09DFE:
  ; XREF IN: 0xFFF09DF9(Code_Near_Jump)
  FFF09DFE  6606              mov.l   #0, r6
loc_FFF09E00:
  ; XREF IN: 0xFFF09DA2(Code_Near_Jump), 0xFFF09DAA(Code_Near_Jump), 0xFFF09DB4(Code_Near_Jump), 0xFFF09DCE(Code_Near_Jump)
  FFF09E00  EF61              mov.l   r6, r1
  FFF09E02  3F6704            rtsd    #10h, r6-r7
