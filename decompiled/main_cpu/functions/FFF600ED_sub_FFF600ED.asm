; ============================================================================
; Function: sub_FFF600ED
; Address:  0xFFF600ED - 0xFFF601AA (size=189 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6093A (sub_FFF60775) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5D1D9 (sub_FFF5D1D9) [Code_Near_Call]
;   -> 0xFFF5D1E4 (sub_FFF5D1E4) [Code_Near_Call]
; ============================================================================

sub_FFF600ED:
  ; XREF IN: 0xFFF6093A(Code_Near_Call)
  FFF600ED  6E69              pushm   r6-r9
  FFF600EF  EF38              mov.l   r3, r8
  FFF600F1  B33B              movu.b  0Dh[r3], r3
  FFF600F3  EF16              mov.l   r1, r6
  FFF600F5  EF27              mov.l   r2, r7
  FFF600F7  FB2280EFF9FF      mov.l   #unk_FFF9EF80, r2  ; XREF OUT: 0xFFF9EF80:unk_FFF9EF80
  FFF600FD  EF41              mov.l   r4, r1
  FFF600FF  39DAD0            bsr.w   sub_FFF5D1D9  ; XREF OUT: 0xFFF5D1D9:sub_FFF5D1D9
  FFF60102  6101              cmp     #0, r1
  FFF60104  3AA300            beq.w   loc_FFF601A7  ; XREF OUT: 0xFFF601A7:loc_FFF601A7
  FFF60107  ED0907            mov.l   arg_8[sp], r9
  FFF6010A  EC93              mov.l   [r9], r3
  FFF6010C  4763              cmp     r6, r3
  FFF6010E  2905              blt.b   loc_FFF60113  ; XREF OUT: 0xFFF60113:loc_FFF60113
  FFF60110  389700            bra.w   loc_FFF601A7  ; XREF OUT: 0xFFF601A7:loc_FFF601A7
loc_FFF60113:
  ; XREF IN: 0xFFF6010E(Code_Near_Jump)
  FFF60113  AA0C              mov.l   arg_10[sp], r4
  FFF60115  5845              movu.b  [r4], r5
  FFF60117  5B74              movu.b  r7, r4
  FFF60119  4745              cmp     r4, r5
  FFF6011B  217E              bne.b   loc_FFF60199  ; XREF OUT: 0xFFF60199:loc_FFF60199
  FFF6011D  A90D              mov.l   arg_0[sp], r5
  FFF6011F  6C33              shll    #3, r3
  FFF60121  4B53              add     r5, r3
  FFF60123  E1830B            mov.l   2Ch[r8], [r3]
  FFF60126  EC94              mov.l   [r9], r4
  FFF60128  6245              add     #4, r5
  FFF6012A  6C34              shll    #3, r4
  FFF6012C  4B45              add     r4, r5
  FFF6012E  F856FF            mov.l   #-1, [r5]
  FFF60131  FBF298140000      mov.l   #byte_1498, r15  ; XREF OUT: 0x00001498:byte_1498
  FFF60137  ECF4              mov.l   [r15], r4
  FFF60139  5C45              movu.w  [r4], r5
  FFF6013B  7705FFFF00        cmp     #0FFFFh, r5
  FFF60140  2142              bne.b   loc_FFF60182  ; XREF OUT: 0xFFF60182:loc_FFF60182
  FFF60142  AA85              mov.l   arg_14[sp], r5
  FFF60144  5853              movu.b  [r5], r3
  FFF60146  713504            add     #4, r3, r5
  FFF60149  06458506          cmp     0Ch[r8].w, r5
  FFF6014D  2135              bne.b   loc_FFF60182  ; XREF OUT: 0xFFF60182:loc_FFF60182
  FFF6014F  FB1227160100      mov.l   #byte_11627, r1  ; XREF OUT: 0x00011627:byte_11627
  FFF60155  ED8202            mov.l   8[r8], r2
  FFF60158  6103              cmp     #0, r3
  FFF6015A  1D                bne.s   loc_FFF6015F  ; XREF OUT: 0xFFF6015F:loc_FFF6015F
  FFF6015B  6604              mov.l   #0, r4
  FFF6015D  2E0C              bra.b   loc_FFF60169  ; XREF OUT: 0xFFF60169:loc_FFF60169
loc_FFF6015F:
  ; XREF IN: 0xFFF6015A(Code_Near_Jump)
  FFF6015F  7F83              scmpu
  FFF60161  FCDB42            scgeu.l r4
  FFF60164  FCDB55            scleu.l r5
  FFF60167  4354              sub     r5, r4
loc_FFF60169:
  ; XREF IN: 0xFFF6015D(Code_Near_Jump)
  FFF60169  6104              cmp     #0, r4
  FFF6016B  2117              bne.b   loc_FFF60182  ; XREF OUT: 0xFFF60182:loc_FFF60182
  FFF6016D  FBF298140000      mov.l   #byte_1498, r15  ; XREF OUT: 0x00001498:byte_1498
  FFF60173  EC95              mov.l   [r9], r5
  FFF60175  ECF4              mov.l   [r15], r4
  FFF60177  D345              mov.w   r5, [r4]
  FFF60179  FB429C140000      mov.l   #byte_149C, r4  ; XREF OUT: 0x0000149C:byte_149C
  FFF6017F  E1840B            mov.l   2Ch[r8], [r4]
loc_FFF60182:
  ; XREF IN: 0xFFF60140(Code_Near_Jump), 0xFFF6014D(Code_Near_Jump), 0xFFF6016B(Code_Near_Jump)
  FFF60182  AA04              mov.l   arg_C[sp], r4
  FFF60184  DD8506            mov.w   0Ch[r8], r5
  FFF60187  EC43              mov.l   [r4], r3
  FFF60189  6045              sub     #4, r5
  FFF6018B  ED8102            mov.l   8[r8], r1
  FFF6018E  5B52              movu.b  r5, r2
  FFF60190  3954D0            bsr.w   sub_FFF5D1E4  ; XREF OUT: 0xFFF5D1E4:sub_FFF5D1E4
  FFF60193  AA04              mov.l   arg_C[sp], r4
  FFF60195  E341              mov.l   r1, [r4]
  FFF60197  EC93              mov.l   [r9], r3
loc_FFF60199:
  ; XREF IN: 0xFFF6011B(Code_Near_Jump)
  FFF60199  A984              mov.l   arg_4[sp], r4
  FFF6019B  6213              add     #1, r3
  FFF6019D  E393              mov.l   r3, [r9]
  FFF6019F  EC45              mov.l   [r4], r5
  FFF601A1  06898505          add     14h[r8].l, r5
  FFF601A5  E345              mov.l   r5, [r4]
loc_FFF601A7:
  ; XREF IN: 0xFFF60104(Code_Near_Jump), 0xFFF60110(Code_Near_Jump)
  FFF601A7  3F6904            rtsd    #10h, r6-r9
