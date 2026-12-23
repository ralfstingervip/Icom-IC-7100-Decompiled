; ============================================================================
; Function: sub_FFF5CBFC
; Address:  0xFFF5CBFC - 0xFFF5CD2A (size=302 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF264DB (sub_FFF2649D) [Code_Near_Call]
;   <- 0xFFF2CEEA (sub_FFF2CE54) [Code_Near_Call]
;   <- 0xFFF2FFED (sub_FFF2FFAD) [Code_Near_Call]
;   <- 0xFFF30A68 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF310D4 (sub_FFF310B5) [Code_Near_Call]
;   <- 0xFFF44356 (sub_FFF44327) [Code_Near_Call]
;   <- 0xFFF4962F (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF4B4D6 (sub_FFF4B46E) [Code_Near_Call]
;   <- 0xFFF51FA7 (sub_FFF51E7A) [Code_Near_Call]
;   <- 0xFFF51FCE (sub_FFF51E7A) [Code_Near_Call]
;   <- 0xFFF55DF3 (sub_FFF55DAF) [Code_Near_Call]
;   <- 0xFFF55E47 (sub_FFF55E08) [Code_Near_Call]
;   <- 0xFFF6C35F (sub_FFF6C319) [Code_Near_Call]
;   <- 0xFFF6C419 (sub_FFF6C3CA) [Code_Near_Call]
;   <- 0xFFF6CD14 (sub_FFF6CCDE) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF5CD2A (sub_FFF5CD2A) [Code_Near_Call]
;   -> 0xFFF5CD8B (sub_FFF5CD8B) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF5CBFC:
  ; XREF IN: 0xFFF264DB(Code_Near_Call), 0xFFF2CEEA(Code_Near_Call), 0xFFF2FFED(Code_Near_Call), 0xFFF30A68(Code_Near_Call), 0xFFF310D4(Code_Near_Call), 0xFFF44356(Code_Near_Call), 0xFFF4962F(Code_Near_Call), 0xFFF4B4D6(Code_Near_Call), ... (+7)
  FFF5CBFC  6E6D              pushm   r6-r13
  FFF5CBFE  6040              sub     #4, sp
  FFF5CC00  DD0814            mov.w   4+arg_0[sp], r8
  FFF5CC03  EF4C              mov.l   r4, r12
  FFF5CC05  EF36              mov.l   r3, r6
  FFF5CC07  EF2D              mov.l   r2, r13
  FFF5CC09  E301              mov.l   r1, 4+var_4[sp]
  FFF5CC0B  6108              cmp     #0, r8
  FFF5CC0D  3A0C01            beq.w   loc_FFF5CD19  ; XREF OUT: 0xFFF5CD19:loc_FFF5CD19
  FFF5CC10  5865              movu.b  [r6], r5
  FFF5CC12  755599            cmp     #-67h, r5
  FFF5CC15  3A0401            beq.w   loc_FFF5CD19  ; XREF OUT: 0xFFF5CD19:loc_FFF5CD19
  FFF5CC18  58C5              movu.b  [r12], r5
  FFF5CC1A  755599            cmp     #-67h, r5
  FFF5CC1D  3AFC00            beq.w   loc_FFF5CD19  ; XREF OUT: 0xFFF5CD19:loc_FFF5CD19
  FFF5CC20  B0E1              movu.b  2[r6], r1
  FFF5CC22  0536DDFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5CC26  EF19              mov.l   r1, r9
  FFF5CC28  B069              movu.b  1[r6], r1
  FFF5CC2A  052EDDFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5CC2E  EF1B              mov.l   r1, r11
  FFF5CC30  5861              movu.b  [r6], r1
  FFF5CC32  0526DDFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5CC36  EF17              mov.l   r1, r7
  FFF5CC38  58C1              movu.b  [r12], r1
  FFF5CC3A  051EDDFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5CC3E  EF16              mov.l   r1, r6
  FFF5CC40  59C101            movu.b  1[r12], r1
  FFF5CC43  0515DDFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5CC47  4B18              add     r1, r8
  FFF5CC49  728AA005          add     #5A0h, r8, r10
  FFF5CC4D  5FAA              movu.w  r10, r10
  FFF5CC4F  EFA5              mov.l   r10, r5
  FFF5CC51  FD74853C          div     #3Ch, r5 ; '<'
  FFF5CC55  4B65              add     r6, r5
  FFF5CC57  5F58              movu.w  r5, r8
  FFF5CC59  755818            cmp     #18h, r8
  FFF5CC5C  2807              bge.b   loc_FFF5CC63  ; XREF OUT: 0xFFF5CC63:loc_FFF5CC63
  FFF5CC5E  FB66FF            mov.l   #-1, r6
  FFF5CC61  2E12              bra.b   loc_FFF5CC73  ; XREF OUT: 0xFFF5CC73:loc_FFF5CC73
loc_FFF5CC63:
  ; XREF IN: 0xFFF5CC5C(Code_Near_Jump)
  FFF5CC63  755830            cmp     #30h, r8 ; '0'
  FFF5CC66  2808              bge.b   loc_FFF5CC6E  ; XREF OUT: 0xFFF5CC6E:loc_FFF5CC6E
  FFF5CC68  6606              mov.l   #0, r6
  FFF5CC6A  7188E8            add     #-18h, r8, r8
  FFF5CC6D  0E                bra.s   loc_FFF5CC73  ; XREF OUT: 0xFFF5CC73:loc_FFF5CC73
loc_FFF5CC6E:
  ; XREF IN: 0xFFF5CC66(Code_Near_Jump)
  FFF5CC6E  6616              mov.l   #1, r6
  FFF5CC70  7188D0            add     #-30h, r8, r8
loc_FFF5CC73:
  ; XREF IN: 0xFFF5CC61(Code_Near_Jump), 0xFFF5CC6D(Code_Near_Jump)
  FFF5CC73  EFA4              mov.l   r10, r4
  FFF5CC75  FD74843C          div     #3Ch, r4 ; '<'
  FFF5CC79  75143C            mul     #3Ch, r4 ; '<'
  FFF5CC7C  EF91              mov.l   r9, r1
  FFF5CC7E  EFB2              mov.l   r11, r2
  FFF5CC80  EF73              mov.l   r7, r3
  FFF5CC82  434A              sub     r4, r10
  FFF5CC84  39A600            bsr.w   sub_FFF5CD2A  ; XREF OUT: 0xFFF5CD2A:sub_FFF5CD2A
  FFF5CC87  4B61              add     r6, r1
  FFF5CC89  5F16              movu.w  r1, r6
  FFF5CC8B  6116              cmp     #1, r6
  FFF5CC8D  2818              bge.b   loc_FFF5CCA5  ; XREF OUT: 0xFFF5CCA5:loc_FFF5CCA5
  FFF5CC8F  719463            add     #63h, r9, r4 ; 'c'
  FFF5CC92  EF45              mov.l   r4, r5
  FFF5CC94  FD748564          div     #64h, r5 ; 'd'
  FFF5CC98  751564            mul     #64h, r5 ; 'd'
  FFF5CC9B  FF0954            sub     r5, r4, r9
  FFF5CC9E  66C7              mov.l   #0Ch, r7
  FFF5CCA0  75461F            mov.l   #1Fh, r6
  FFF5CCA3  2E3E              bra.b   loc_FFF5CCE1  ; XREF OUT: 0xFFF5CCE1:loc_FFF5CCE1
loc_FFF5CCA5:
  ; XREF IN: 0xFFF5CC8D(Code_Near_Jump)
  FFF5CCA5  75431F            mov.l   #1Fh, r3
  FFF5CCA8  66C2              mov.l   #0Ch, r2
  FFF5CCAA  EF91              mov.l   r9, r1
  FFF5CCAC  397E00            bsr.w   sub_FFF5CD2A  ; XREF OUT: 0xFFF5CD2A:sub_FFF5CD2A
  FFF5CCAF  4761              cmp     r6, r1
  FFF5CCB1  2217              bgeu.b  loc_FFF5CCC8  ; XREF OUT: 0xFFF5CCC8:loc_FFF5CCC8
  FFF5CCB3  719401            add     #1, r9, r4
  FFF5CCB6  EF45              mov.l   r4, r5
  FFF5CCB8  FD748564          div     #64h, r5 ; 'd'
  FFF5CCBC  751564            mul     #64h, r5 ; 'd'
  FFF5CCBF  6617              mov.l   #1, r7
  FFF5CCC1  FF0954            sub     r5, r4, r9
  FFF5CCC4  EF76              mov.l   r7, r6
  FFF5CCC6  2E1B              bra.b   loc_FFF5CCE1  ; XREF OUT: 0xFFF5CCE1:loc_FFF5CCE1
loc_FFF5CCC8:
  ; XREF IN: 0xFFF5CCB1(Code_Near_Jump)
  FFF5CCC8  EF91              mov.l   r9, r1
  FFF5CCCA  EF62              mov.l   r6, r2
  FFF5CCCC  39BF00            bsr.w   sub_FFF5CD8B  ; XREF OUT: 0xFFF5CD8B:sub_FFF5CD8B
  FFF5CCCF  EF15              mov.l   r1, r5
  FFF5CCD1  FD748564          div     #64h, r5 ; 'd'
  FFF5CCD5  751564            mul     #64h, r5 ; 'd'
  FFF5CCD8  FF0651            sub     r5, r1, r6
  FFF5CCDB  FD748164          div     #64h, r1 ; 'd'
  FFF5CCDF  EF17              mov.l   r1, r7
loc_FFF5CCE1:
  ; XREF IN: 0xFFF5CCA3(Code_Near_Jump), 0xFFF5CCC6(Code_Near_Jump)
  FFF5CCE1  C5CD0202          mov.b   2[r12], 2[r13]
  FFF5CCE5  5BA1              movu.b  r10, r1
  FFF5CCE7  05E2DCFB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5CCEB  C7D101            mov.b   r1, 1[r13]
  FFF5CCEE  5B81              movu.b  r8, r1
  FFF5CCF0  05D9DCFB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5CCF4  C3D1              mov.b   r1, [r13]
  FFF5CCF6  5B61              movu.b  r6, r1
  FFF5CCF8  05D1DCFB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5CCFC  EC0F              mov.l   4+var_4[sp], r15
  FFF5CCFE  C3F1              mov.b   r1, [r15]
  FFF5CD00  5B71              movu.b  r7, r1
  FFF5CD02  05C7DCFB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5CD06  EC0F              mov.l   4+var_4[sp], r15
  FFF5CD08  C7F101            mov.b   r1, 1[r15]
  FFF5CD0B  5B91              movu.b  r9, r1
  FFF5CD0D  05BCDCFB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5CD11  EC0F              mov.l   4+var_4[sp], r15
  FFF5CD13  C7F102            mov.b   r1, 2[r15]
  FFF5CD16  3F6D09            rtsd    #24h, r6-r13 ; '$'
loc_FFF5CD19:
  ; XREF IN: 0xFFF5CC0D(Code_Near_Jump), 0xFFF5CC15(Code_Near_Jump), 0xFFF5CC1D(Code_Near_Jump)
  FFF5CD19  6633              mov.l   #3, r3
  FFF5CD1B  EF62              mov.l   r6, r2
  FFF5CD1D  7F8F              smovf
  FFF5CD1F  6633              mov.l   #3, r3
  FFF5CD21  EFD1              mov.l   r13, r1
  FFF5CD23  EFC2              mov.l   r12, r2
  FFF5CD25  7F8F              smovf
  FFF5CD27  3F6D09            rtsd    #24h, r6-r13
