; ============================================================================
; Function: sub_FFF6032E
; Address:  0xFFF6032E - 0xFFF60456 (size=296 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60B12 (sub_FFF60775) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF5D1D9 (sub_FFF5D1D9) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF5D1E4 (sub_FFF5D1E4) [Code_Near_Call]
; ============================================================================

sub_FFF6032E:
  ; XREF IN: 0xFFF60B12(Code_Near_Call)
  FFF6032E  6E69              pushm   r6-r9
  FFF60330  6080              sub     #8, sp
  FFF60332  EF38              mov.l   r3, r8
  FFF60334  B33B              movu.b  0Dh[r3], r3
  FFF60336  EF16              mov.l   r1, r6
  FFF60338  EF27              mov.l   r2, r7
  FFF6033A  FB2280EFF9FF      mov.l   #unk_FFF9EF80, r2  ; XREF OUT: 0xFFF9EF80:unk_FFF9EF80
  FFF60340  EF41              mov.l   r4, r1
  FFF60342  3997CE            bsr.w   sub_FFF5D1D9  ; XREF OUT: 0xFFF5D1D9:sub_FFF5D1D9
  FFF60345  6101              cmp     #0, r1
  FFF60347  3A0C01            beq.w   loc_FFF60453  ; XREF OUT: 0xFFF60453:loc_FFF60453
  FFF6034A  ED090B            mov.l   8+arg_10[sp], r9
  FFF6034D  EC93              mov.l   [r9], r3
  FFF6034F  4763              cmp     r6, r3
  FFF60351  2905              blt.b   loc_FFF60356  ; XREF OUT: 0xFFF60356:loc_FFF60356
  FFF60353  380001            bra.w   loc_FFF60453  ; XREF OUT: 0xFFF60453:loc_FFF60453
loc_FFF60356:
  ; XREF IN: 0xFFF60351(Code_Near_Jump)
  FFF60356  AB85              mov.l   8+arg_1C[sp], r5
  FFF60358  5854              movu.b  [r5], r4
  FFF6035A  5B75              movu.b  r7, r5
  FFF6035C  4754              cmp     r5, r4
  FFF6035E  3BE700            bne.w   loc_FFF60445  ; XREF OUT: 0xFFF60445:loc_FFF60445
  FFF60361  ED0F07            mov.l   8+arg_0[sp], r15
  FFF60364  6C33              shll    #3, r3
  FFF60366  AA04              mov.l   8+arg_4[sp], r4
  FFF60368  4B3F              add     r3, r15
  FFF6036A  E04F              mov.l   [r4], [r15]
  FFF6036C  AB0C              mov.l   8+arg_18[sp], r4
  FFF6036E  F90601FF          mov.l   #-1, 8+var_4[sp]
  FFF60372  EC45              mov.l   [r4], r5
  FFF60374  755513            cmp     #13h, r5
  FFF60377  2955              blt.b   loc_FFF603CC  ; XREF OUT: 0xFFF603CC:loc_FFF603CC
  FFF60379  AC07              mov.l   8+arg_24[sp], r7
  FFF6037B  6662              mov.l   #6, r2
  FFF6037D  717609            add     #9, r7, r6
  FFF60380  EF61              mov.l   r6, r1
  FFF60382  05EEAAFB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF60386  6101              cmp     #0, r1
  FFF60388  2044              beq.b   loc_FFF603CC  ; XREF OUT: 0xFFF603CC:loc_FFF603CC
  FFF6038A  6682              mov.l   #8, r2
  FFF6038C  EF71              mov.l   r7, r1
  FFF6038E  05E2AAFB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF60392  6101              cmp     #0, r1
  FFF60394  2038              beq.b   loc_FFF603CC  ; XREF OUT: 0xFFF603CC:loc_FFF603CC
  FFF60396  5875              movu.b  [r7], r5
  FFF60398  755532            cmp     #32h, r5 ; '2'
  FFF6039B  2131              bne.b   loc_FFF603CC  ; XREF OUT: 0xFFF603CC:loc_FFF603CC
  FFF6039D  B07D              movu.b  1[r7], r5
  FFF6039F  755530            cmp     #30h, r5 ; '0'
  FFF603A2  212A              bne.b   loc_FFF603CC  ; XREF OUT: 0xFFF603CC:loc_FFF603CC
  FFF603A4  F80600            mov.l   #0, 8+var_8[sp]
  FFF603A7  717202            add     #2, r7, r2
  FFF603AA  EF01              mov.l   sp, r1
  FFF603AC  6663              mov.l   #6, r3
  FFF603AE  050CABFB          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF603B2  AA0C              mov.l   8+arg_8[sp], r4
  FFF603B4  EC45              mov.l   [r4], r5
  FFF603B6  068405            cmp     [sp].l, r5
  FFF603B9  2113              bne.b   loc_FFF603CC  ; XREF OUT: 0xFFF603CC:loc_FFF603CC
  FFF603BB  EF62              mov.l   r6, r2
  FFF603BD  710104            add     #8+var_4, sp, r1
  FFF603C0  6663              mov.l   #6, r3
  FFF603C2  05F8AAFB          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF603C6  A80D              mov.l   8+var_4[sp], r5
  FFF603C8  6885              shlr    #8, r5
  FFF603CA  A00D              mov.l   r5, 8+var_4[sp]
loc_FFF603CC:
  ; XREF IN: 0xFFF60377(Code_Near_Jump), 0xFFF60388(Code_Near_Jump), 0xFFF60394(Code_Near_Jump), 0xFFF6039B(Code_Near_Jump), 0xFFF603A2(Code_Near_Jump), 0xFFF603B9(Code_Near_Jump)
  FFF603CC  EC94              mov.l   [r9], r4
  FFF603CE  ED0F07            mov.l   8+arg_0[sp], r15
  FFF603D1  6C34              shll    #3, r4
  FFF603D3  624F              add     #4, r15
  FFF603D5  4B4F              add     r4, r15
  FFF603D7  E10F01            mov.l   8+var_4[sp], [r15]
  FFF603DA  FBF298140000      mov.l   #byte_1498, r15  ; XREF OUT: 0x00001498:byte_1498
  FFF603E0  ECF4              mov.l   [r15], r4
  FFF603E2  5C45              movu.w  [r4], r5
  FFF603E4  7705FFFF00        cmp     #0FFFFh, r5
  FFF603E9  2145              bne.b   loc_FFF6042E  ; XREF OUT: 0xFFF6042E:loc_FFF6042E
  FFF603EB  AB8D              mov.l   8+arg_20[sp], r5
  FFF603ED  AB0C              mov.l   8+arg_18[sp], r4
  FFF603EF  5853              movu.b  [r5], r3
  FFF603F1  713504            add     #4, r3, r5
  FFF603F4  068445            cmp     [r4].l, r5
  FFF603F7  2137              bne.b   loc_FFF6042E  ; XREF OUT: 0xFFF6042E:loc_FFF6042E
  FFF603F9  FB1227160100      mov.l   #byte_11627, r1  ; XREF OUT: 0x00011627:byte_11627
  FFF603FF  6103              cmp     #0, r3
  FFF60401  1D                bne.s   loc_FFF60406  ; XREF OUT: 0xFFF60406:loc_FFF60406
  FFF60402  6604              mov.l   #0, r4
  FFF60404  2E0E              bra.b   loc_FFF60412  ; XREF OUT: 0xFFF60412:loc_FFF60412
loc_FFF60406:
  ; XREF IN: 0xFFF60401(Code_Near_Jump)
  FFF60406  AC02              mov.l   8+arg_24[sp], r2
  FFF60408  7F83              scmpu
  FFF6040A  FCDB42            scgeu.l r4
  FFF6040D  FCDB55            scleu.l r5
  FFF60410  4354              sub     r5, r4
loc_FFF60412:
  ; XREF IN: 0xFFF60404(Code_Near_Jump)
  FFF60412  6104              cmp     #0, r4
  FFF60414  211A              bne.b   loc_FFF6042E  ; XREF OUT: 0xFFF6042E:loc_FFF6042E
  FFF60416  FBF298140000      mov.l   #byte_1498, r15  ; XREF OUT: 0x00001498:byte_1498
  FFF6041C  EC95              mov.l   [r9], r5
  FFF6041E  ECF4              mov.l   [r15], r4
  FFF60420  D345              mov.w   r5, [r4]
  FFF60422  AA04              mov.l   8+arg_4[sp], r4
  FFF60424  EC45              mov.l   [r4], r5
  FFF60426  FB429C140000      mov.l   #byte_149C, r4  ; XREF OUT: 0x0000149C:byte_149C
  FFF6042C  E345              mov.l   r5, [r4]
loc_FFF6042E:
  ; XREF IN: 0xFFF603E9(Code_Near_Jump), 0xFFF603F7(Code_Near_Jump), 0xFFF60414(Code_Near_Jump)
  FFF6042E  AB05              mov.l   8+arg_14[sp], r5
  FFF60430  DD8206            mov.w   0Ch[r8], r2
  FFF60433  EC53              mov.l   [r5], r3
  FFF60435  6042              sub     #4, r2
  FFF60437  ED8102            mov.l   8[r8], r1
  FFF6043A  5B22              movu.b  r2, r2
  FFF6043C  39A8CD            bsr.w   sub_FFF5D1E4  ; XREF OUT: 0xFFF5D1E4:sub_FFF5D1E4
  FFF6043F  AB05              mov.l   8+arg_14[sp], r5
  FFF60441  E351              mov.l   r1, [r5]
  FFF60443  EC93              mov.l   [r9], r3
loc_FFF60445:
  ; XREF IN: 0xFFF6035E(Code_Near_Jump)
  FFF60445  AA84              mov.l   8+arg_C[sp], r4
  FFF60447  6213              add     #1, r3
  FFF60449  E393              mov.l   r3, [r9]
  FFF6044B  EC45              mov.l   [r4], r5
  FFF6044D  06898505          add     14h[r8].l, r5
  FFF60451  E345              mov.l   r5, [r4]
loc_FFF60453:
  ; XREF IN: 0xFFF60347(Code_Near_Jump), 0xFFF60353(Code_Near_Jump)
  FFF60453  3F6906            rtsd    #18h, r6-r9
