; ============================================================================
; Function: sub_FFF012C8
; Address:  0xFFF012C8 - 0xFFF01395 (size=205 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00F70 (sub_FFF00F33) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF00A10 (sub_FFF00A10) [Code_Near_Call]
;   -> 0xFFF0093C (sub_FFF0093C) [Code_Near_Call]
;   -> 0xFFF01673 (sub_FFF01673) [Code_Near_Call]
;   -> 0xFFF016DC (sub_FFF016DC) [Code_Near_Call]
; ============================================================================

sub_FFF012C8:
  ; XREF IN: 0xFFF00F70(Code_Near_Call)
  FFF012C8  6E6D              pushm   r6-r13
  FFF012CA  6040              sub     #4, sp
  FFF012CC  5B1D              movu.b  r1, r13
  FFF012CE  FB12B0340100      mov.l   #byte_134B0, r1  ; XREF OUT: 0x000134B0:byte_134B0
  FFF012D4  053CF7FF          bsr.a   sub_FFF00A10  ; XREF OUT: 0xFFF00A10:sub_FFF00A10
  FFF012D8  EF16              mov.l   r1, r6
  FFF012DA  7551FF            cmp     #-1, r1
  FFF012DD  3AB500            beq.w   loc_FFF01392  ; XREF OUT: 0xFFF01392:loc_FFF01392
  FFF012E0  754CFF            mov.l   #-1, r12
  FFF012E3  E30D              mov.l   r13, 4+var_4[sp]
loc_FFF012E5:
  ; XREF IN: 0xFFF0138F(Code_Near_Jump)
  FFF012E5  FBF27C340100      mov.l   #byte_1347C, r15  ; XREF OUT: 0x0001347C:byte_1347C
  FFF012EB  FDC269            shll    #2, r6, r9
  FFF012EE  4BF9              add     r15, r9
  FFF012F0  EC94              mov.l   [r9], r4
  FFF012F2  660B              mov.l   #0, r11
  FFF012F4  EC45              mov.l   [r4], r5
  FFF012F6  6015              sub     #1, r5
  FFF012F8  5B55              movu.b  r5, r5
  FFF012FA  068405            cmp     [sp].l, r5
  FFF012FD  3B7B00            bne.w   loc_FFF01378  ; XREF OUT: 0xFFF01378:loc_FFF01378
  FFF01300  FB8214360100      mov.l   #byte_13614, r8  ; XREF OUT: 0x00013614:byte_13614
  FFF01306  FDC1D5            shll    #1, r13, r5
  FFF01309  4B58              add     r5, r8
  FFF0130B  FDC265            shll    #2, r6, r5
  FFF0130E  4B5F              add     r5, r15
  FFF01310  ECF4              mov.l   [r15], r4
  FFF01312  FB72D3350100      mov.l   #byte_135D3, r7  ; XREF OUT: 0x000135D3:byte_135D3
  FFF01318  A84D              mov.l   4[r4], r5
  FFF0131A  4BD7              add     r13, r7
  FFF0131C  5F5A              movu.w  r5, r10
  FFF0131E  5C85              movu.w  [r8], r5
  FFF01320  53A5              and     r10, r5
  FFF01322  F472              btst    #2, [r7].b
  FFF01324  15                beq.s   loc_FFF01329  ; XREF OUT: 0xFFF01329:loc_FFF01329
  FFF01325  6105              cmp     #0, r5
  FFF01327  1D                bne.s   loc_FFF0132C  ; XREF OUT: 0xFFF0132C:loc_FFF0132C
  FFF01328  0E                bra.s   loc_FFF0132E  ; XREF OUT: 0xFFF0132E:loc_FFF0132E
loc_FFF01329:
  ; XREF IN: 0xFFF01324(Code_Near_Jump)
  FFF01329  47A5              cmp     r10, r5
  FFF0132B  1B                bne.s   loc_FFF0132E  ; XREF OUT: 0xFFF0132E:loc_FFF0132E
loc_FFF0132C:
  ; XREF IN: 0xFFF01327(Code_Near_Jump)
  FFF0132C  661B              mov.l   #1, r11
loc_FFF0132E:
  ; XREF IN: 0xFFF01328(Code_Near_Jump), 0xFFF0132B(Code_Near_Jump)
  FFF0132E  610B              cmp     #0, r11
  FFF01330  2048              beq.b   loc_FFF01378  ; XREF OUT: 0xFFF01378:loc_FFF01378
  FFF01332  716101            add     #1, r6, r1
  FFF01335  754210            mov.l   #10h, r2
  FFF01338  5B11              movu.b  r1, r1
  FFF0133A  0502F6FF          bsr.a   sub_FFF0093C  ; XREF OUT: 0xFFF0093C:sub_FFF0093C
  FFF0133E  5C85              movu.w  [r8], r5
  FFF01340  EC94              mov.l   [r9], r4
  FFF01342  53A5              and     r10, r5
  FFF01344  E345              mov.l   r5, [r4]
  FFF01346  FB12B0340100      mov.l   #byte_134B0, r1  ; XREF OUT: 0x000134B0:byte_134B0
  FFF0134C  EF62              mov.l   r6, r2
  FFF0134E  5BC3              movu.b  r12, r3
  FFF01350  05230300          bsr.a   sub_FFF01673  ; XREF OUT: 0xFFF01673:sub_FFF01673
  FFF01354  F471              btst    #1, [r7].b
  FFF01356  11                beq.s   loc_FFF0135F  ; XREF OUT: 0xFFF0135F:loc_FFF0135F
  FFF01357  F88500            mov.w   #0, [r8]
  FFF0135A  7546FF            mov.l   #-1, r6
  FFF0135D  2E1B              bra.b   loc_FFF01378  ; XREF OUT: 0xFFF01378:loc_FFF01378
loc_FFF0135F:
  ; XREF IN: 0xFFF01356(Code_Near_Jump)
  FFF0135F  5BCC              movu.b  r12, r12
  FFF01361  FB12B0340100      mov.l   #byte_134B0, r1  ; XREF OUT: 0x000134B0:byte_134B0
  FFF01367  755CFF            cmp     #-1, r12
  FFF0136A  1E                bne.s   loc_FFF01370  ; XREF OUT: 0xFFF01370:loc_FFF01370
  FFF0136B  05A5F6FF          bsr.a   sub_FFF00A10  ; XREF OUT: 0xFFF00A10:sub_FFF00A10
  FFF0136F  0F                bra.s   loc_FFF01376  ; XREF OUT: 0xFFF01376:loc_FFF01376
loc_FFF01370:
  ; XREF IN: 0xFFF0136A(Code_Near_Jump)
  FFF01370  EFC2              mov.l   r12, r2
  FFF01372  056A0300          bsr.a   sub_FFF016DC  ; XREF OUT: 0xFFF016DC:sub_FFF016DC
loc_FFF01376:
  ; XREF IN: 0xFFF0136F(Code_Near_Jump)
  FFF01376  EF16              mov.l   r1, r6
loc_FFF01378:
  ; XREF IN: 0xFFF012FD(Code_Near_Jump), 0xFFF01330(Code_Near_Jump), 0xFFF0135D(Code_Near_Jump)
  FFF01378  610B              cmp     #0, r11
  FFF0137A  2112              bne.b   loc_FFF0138C  ; XREF OUT: 0xFFF0138C:loc_FFF0138C
  FFF0137C  FB12B0340100      mov.l   #byte_134B0, r1  ; XREF OUT: 0x000134B0:byte_134B0
  FFF01382  EF62              mov.l   r6, r2
  FFF01384  05580300          bsr.a   sub_FFF016DC  ; XREF OUT: 0xFFF016DC:sub_FFF016DC
  FFF01388  EF6C              mov.l   r6, r12
  FFF0138A  EF16              mov.l   r1, r6
loc_FFF0138C:
  ; XREF IN: 0xFFF0137A(Code_Near_Jump)
  FFF0138C  7556FF            cmp     #-1, r6
  FFF0138F  3B56FF            bne.w   loc_FFF012E5  ; XREF OUT: 0xFFF012E5:loc_FFF012E5
loc_FFF01392:
  ; XREF IN: 0xFFF012DD(Code_Near_Jump)
  FFF01392  3F6D09            rtsd    #24h, r6-r13
