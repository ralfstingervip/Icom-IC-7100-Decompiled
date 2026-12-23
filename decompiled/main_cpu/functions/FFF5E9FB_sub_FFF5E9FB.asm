; ============================================================================
; Function: sub_FFF5E9FB
; Address:  0xFFF5E9FB - 0xFFF5EA8C (size=145 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5ED8E (sub_FFF5ED70) [Code_Near_Call]
;   <- 0xFFF5EDEB (sub_FFF5ED70) [Code_Near_Call]
;   <- 0xFFF63398 (sub_FFF63319) [Code_Near_Call]
;   <- 0xFFF63546 (sub_FFF634B1) [Code_Near_Call]
; ============================================================================

sub_FFF5E9FB:
  ; XREF IN: 0xFFF5ED8E(Code_Near_Call), 0xFFF5EDEB(Code_Near_Call), 0xFFF63398(Code_Near_Call), 0xFFF63546(Code_Near_Call)
  FFF5E9FB  6E6D              pushm   r6-r13
  FFF5E9FD  7100E8            add     #-18h, sp, sp
  FFF5EA00  EF1B              mov.l   r1, r11
  FFF5EA02  6607              mov.l   #0, r7
  FFF5EA04  6241              add     #4, r1
  FFF5EA06  A101              mov.l   r1, 18h+var_8[sp]
  FFF5EA08  EF7A              mov.l   r7, r10
  FFF5EA0A  EF2C              mov.l   r2, r12
loc_FFF5EA0C:
  ; XREF IN: 0xFFF5EA31(Code_Near_Jump)
  FFF5EA0C  47C7              cmp     r12, r7
  FFF5EA0E  287B              bge.b   loc_FFF5EA89  ; XREF OUT: 0xFFF5EA89:loc_FFF5EA89
  FFF5EA10  A905              mov.l   18h+var_8[sp], r5
  FFF5EA12  FF2DAB            add     r10, r11, r13
  FFF5EA15  4BA5              add     r10, r5
  FFF5EA17  E70A02            mov.l   r10, 18h+var_10[sp]
  FFF5EA1A  EF5A              mov.l   r5, r10
  FFF5EA1C  717601            add     #1, r7, r6
  FFF5EA1F  A10E              mov.l   r6, 18h+var_4[sp]
  FFF5EA21  FDC368            shll    #3, r6, r8
  FFF5EA24  A08D              mov.l   r5, 18h+var_C[sp]
loc_FFF5EA26:
  ; XREF IN: 0xFFF5EA87(Code_Near_Jump)
  FFF5EA26  47C6              cmp     r12, r6
  FFF5EA28  290B              blt.b   loc_FFF5EA33  ; XREF OUT: 0xFFF5EA33:loc_FFF5EA33
  FFF5EA2A  ED0A02            mov.l   18h+var_10[sp], r10
  FFF5EA2D  A90F              mov.l   18h+var_4[sp], r7
  FFF5EA2F  628A              add     #8, r10
  FFF5EA31  2EDB              bra.b   loc_FFF5EA0C  ; XREF OUT: 0xFFF5EA0C:loc_FFF5EA0C
loc_FFF5EA33:
  ; XREF IN: 0xFFF5EA28(Code_Near_Jump)
  FFF5EA33  A904              mov.l   18h+var_8[sp], r4
  FFF5EA35  ECA3              mov.l   [r10], r3
  FFF5EA37  4B84              add     r8, r4
  FFF5EA39  068443            cmp     [r4].l, r3
  FFF5EA3C  2547              bleu.b  loc_FFF5EA83  ; XREF OUT: 0xFFF5EA83:loc_FFF5EA83
  FFF5EA3E  FBE298140000      mov.l   #byte_1498, r14  ; XREF OUT: 0x00001498:byte_1498
  FFF5EA44  ECE3              mov.l   [r14], r3
  FFF5EA46  FF29B8            add     r11, r8, r9
  FFF5EA49  6103              cmp     #0, r3
  FFF5EA4B  2020              beq.b   loc_FFF5EA6B  ; XREF OUT: 0xFFF5EA6B:loc_FFF5EA6B
  FFF5EA4D  5C35              movu.w  [r3], r5
  FFF5EA4F  7705FFFF00        cmp     #0FFFFh, r5
  FFF5EA54  2017              beq.b   loc_FFF5EA6B  ; XREF OUT: 0xFFF5EA6B:loc_FFF5EA6B
  FFF5EA56  FBE29C140000      mov.l   #byte_149C, r14  ; XREF OUT: 0x0000149C:byte_149C
  FFF5EA5C  ECE4              mov.l   [r14], r4
  FFF5EA5E  068494            cmp     [r9].l, r4
  FFF5EA61  10                beq.s   loc_FFF5EA69  ; XREF OUT: 0xFFF5EA69:loc_FFF5EA69
  FFF5EA62  0684D4            cmp     [r13].l, r4
  FFF5EA65  1E                bne.s   loc_FFF5EA6B  ; XREF OUT: 0xFFF5EA6B:loc_FFF5EA6B
  FFF5EA66  D336              mov.w   r6, [r3]
  FFF5EA68  0B                bra.s   loc_FFF5EA6B  ; XREF OUT: 0xFFF5EA6B:loc_FFF5EA6B
loc_FFF5EA69:
  ; XREF IN: 0xFFF5EA61(Code_Near_Jump)
  FFF5EA69  D337              mov.w   r7, [r3]
loc_FFF5EA6B:
  ; XREF IN: 0xFFF5EA4B(Code_Near_Jump), 0xFFF5EA54(Code_Near_Jump), 0xFFF5EA65(Code_Near_Jump), 0xFFF5EA68(Code_Near_Jump)
  FFF5EA6B  EFD2              mov.l   r13, r2
  FFF5EA6D  EF01              mov.l   sp, r1
  FFF5EA6F  6683              mov.l   #8, r3
  FFF5EA71  7F8F              smovf
  FFF5EA73  EF92              mov.l   r9, r2
  FFF5EA75  EFD1              mov.l   r13, r1
  FFF5EA77  6683              mov.l   #8, r3
  FFF5EA79  7F8F              smovf
  FFF5EA7B  EF02              mov.l   sp, r2
  FFF5EA7D  EF91              mov.l   r9, r1
  FFF5EA7F  6683              mov.l   #8, r3
  FFF5EA81  7F8F              smovf
loc_FFF5EA83:
  ; XREF IN: 0xFFF5EA3C(Code_Near_Jump)
  FFF5EA83  6216              add     #1, r6
  FFF5EA85  6288              add     #8, r8
  FFF5EA87  2E9F              bra.b   loc_FFF5EA26  ; XREF OUT: 0xFFF5EA26:loc_FFF5EA26
loc_FFF5EA89:
  ; XREF IN: 0xFFF5EA0E(Code_Near_Jump)
  FFF5EA89  3F6D0E            rtsd    #38h, r6-r13
