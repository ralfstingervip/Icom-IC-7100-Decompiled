; ============================================================================
; Function: sub_FFF5B74F
; Address:  0xFFF5B74F - 0xFFF5B846 (size=247 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF55E76 (sub_FFF55E6A) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF56576 (sub_FFF56576) [Code_Near_Call]
;   -> 0xFFF5C2BF (sub_FFF5C2BF) [Code_Near_Call]
;   -> 0xFFF5BFA4 (sub_FFF5BFA4) [Code_Near_Call]
;   -> 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Call]
;   -> 0xFFF56582 (sub_FFF56582) [Code_Near_Call]
;   -> 0xFFF54D2B (sub_FFF54D2B) [Code_Near_Call]
; ============================================================================

sub_FFF5B74F:
  ; XREF IN: 0xFFF55E76(Code_Near_Call)
  FFF5B74F  6E6C              pushm   r6-r12
  FFF5B751  7100EC            add     #-14h, sp, sp
  FFF5B754  5B1C              movu.b  r1, r12
  FFF5B756  EF28              mov.l   r2, r8
  FFF5B758  EF37              mov.l   r3, r7
  FFF5B75A  EF03              mov.l   sp, r3
  FFF5B75C  710204            add     #14h+var_10, sp, r2
  FFF5B75F  710108            add     #14h+var_C, sp, r1
  FFF5B762  05C1ADFF          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF5B766  71020C            add     #14h+var_8, sp, r2
  FFF5B769  710110            add     #14h+var_4, sp, r1
  FFF5B76C  FBA260D10000      mov.l   #byte_D160, r10  ; XREF OUT: 0x0000D160:byte_D160
  FFF5B772  0504AEFF          bsr.a   sub_FFF56576  ; XREF OUT: 0xFFF56576:sub_FFF56576
  FFF5B776  4BCA              add     r12, r10
  FFF5B778  58A5              movu.b  [r10], r5
  FFF5B77A  FB221EFF0000      mov.l   #byte_FF1E, r2  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5B780  4B57              add     r5, r7
  FFF5B782  5B77              movu.b  r7, r7
  FFF5B784  FC15270D          min     0Dh[r2], r7
  FFF5B788  4B58              add     r5, r8
  FFF5B78A  5B88              movu.b  r8, r8
  FFF5B78C  FB92FCD00000      mov.l   #byte_D0FC, r9  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5B792  FF2498            add     r9, r8, r4
  FFF5B795  5B77              movu.b  r7, r7
  FFF5B797  584B              movu.b  [r4], r11
  FFF5B799  4778              cmp     r7, r8
  FFF5B79B  1D                bne.s   loc_FFF5B7A0  ; XREF OUT: 0xFFF5B7A0:loc_FFF5B7A0
  FFF5B79C  EF86              mov.l   r8, r6
  FFF5B79E  2E55              bra.b   loc_FFF5B7F3  ; XREF OUT: 0xFFF5B7F3:loc_FFF5B7F3
loc_FFF5B7A0:
  ; XREF IN: 0xFFF5B79B(Code_Near_Jump)
  FFF5B7A0  4787              cmp     r8, r7
  FFF5B7A2  2828              bge.b   loc_FFF5B7CA  ; XREF OUT: 0xFFF5B7CA:loc_FFF5B7CA
  FFF5B7A4  4B79              add     r7, r9
  FFF5B7A6  719501            add     #1, r9, r5
  FFF5B7A9  FF0378            sub     r7, r8, r3
  FFF5B7AC  4795              cmp     r9, r5
  FFF5B7AE  2A0A              bgt.b   loc_FFF5B7B8  ; XREF OUT: 0xFFF5B7B8:loc_FFF5B7B8
  FFF5B7B0  EF51              mov.l   r5, r1
  FFF5B7B2  EF92              mov.l   r9, r2
  FFF5B7B4  7F8F              smovf
  FFF5B7B6  2E0E              bra.b   loc_FFF5B7C4  ; XREF OUT: 0xFFF5B7C4:loc_FFF5B7C4
loc_FFF5B7B8:
  ; XREF IN: 0xFFF5B7AE(Code_Near_Jump)
  FFF5B7B8  FF2153            add     r5, r3, r1
  FFF5B7BB  FF2293            add     r9, r3, r2
  FFF5B7BE  6011              sub     #1, r1
  FFF5B7C0  6012              sub     #1, r2
  FFF5B7C2  7F8B              smovb
loc_FFF5B7C4:
  ; XREF IN: 0xFFF5B7B6(Code_Near_Jump)
  FFF5B7C4  EF76              mov.l   r7, r6
  FFF5B7C6  C39B              mov.b   r11, [r9]
  FFF5B7C8  2E29              bra.b   loc_FFF5B7F1  ; XREF OUT: 0xFFF5B7F1:loc_FFF5B7F1
loc_FFF5B7CA:
  ; XREF IN: 0xFFF5B7A2(Code_Near_Jump)
  FFF5B7CA  714501            add     #1, r4, r5
  FFF5B7CD  FF0387            sub     r8, r7, r3
  FFF5B7D0  6013              sub     #1, r3
  FFF5B7D2  4754              cmp     r5, r4
  FFF5B7D4  2A0A              bgt.b   loc_FFF5B7DE  ; XREF OUT: 0xFFF5B7DE:loc_FFF5B7DE
  FFF5B7D6  EF41              mov.l   r4, r1
  FFF5B7D8  EF52              mov.l   r5, r2
  FFF5B7DA  7F8F              smovf
  FFF5B7DC  2E0E              bra.b   loc_FFF5B7EA  ; XREF OUT: 0xFFF5B7EA:loc_FFF5B7EA
loc_FFF5B7DE:
  ; XREF IN: 0xFFF5B7D4(Code_Near_Jump)
  FFF5B7DE  FF2143            add     r4, r3, r1
  FFF5B7E1  FF2253            add     r5, r3, r2
  FFF5B7E4  6011              sub     #1, r1
  FFF5B7E6  6012              sub     #1, r2
  FFF5B7E8  7F8B              smovb
loc_FFF5B7EA:
  ; XREF IN: 0xFFF5B7DC(Code_Near_Jump)
  FFF5B7EA  6017              sub     #1, r7
  FFF5B7EC  5B76              movu.b  r7, r6
  FFF5B7EE  FE069B            mov.b   r11, [r6, r9]
loc_FFF5B7F1:
  ; XREF IN: 0xFFF5B7C8(Code_Near_Jump)
  FFF5B7F1  58A5              movu.b  [r10], r5
loc_FFF5B7F3:
  ; XREF IN: 0xFFF5B79E(Code_Near_Jump)
  FFF5B7F3  4358              sub     r5, r8
  FFF5B7F5  4356              sub     r5, r6
  FFF5B7F7  B205              movu.b  14h+var_C[sp], r5
  FFF5B7F9  5B88              movu.b  r8, r8
  FFF5B7FB  6135              cmp     #3, r5
  FFF5B7FD  2122              bne.b   loc_FFF5B81F  ; XREF OUT: 0xFFF5B81F:loc_FFF5B81F
  FFF5B7FF  6040              sub     #4, sp
  FFF5B801  C306              mov.b   r6, 18h+var_18[sp]
  FFF5B803  710204            add     #18h+var_14, sp, r2
  FFF5B806  710108            add     #18h+var_10, sp, r1
  FFF5B809  EFC3              mov.l   r12, r3
  FFF5B80B  EF84              mov.l   r8, r4
  FFF5B80D  39B20A            bsr.w   sub_FFF5C2BF  ; XREF OUT: 0xFFF5C2BF:sub_FFF5C2BF
  FFF5B810  6240              add     #4, sp
  FFF5B812  5803              movu.b  14h+var_14[sp], r3
  FFF5B814  B102              movu.b  14h+var_10[sp], r2
  FFF5B816  B201              movu.b  14h+var_C[sp], r1
  FFF5B818  398C07            bsr.w   sub_FFF5BFA4  ; XREF OUT: 0xFFF5BFA4:sub_FFF5BFA4
  FFF5B81B  050095FF          bsr.a   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B
loc_FFF5B81F:
  ; XREF IN: 0xFFF5B7FD(Code_Near_Jump)
  FFF5B81F  6040              sub     #4, sp
  FFF5B821  C306              mov.b   r6, 18h+var_18[sp]
  FFF5B823  710210            add     #18h+var_8, sp, r2
  FFF5B826  710114            add     #18h+var_4, sp, r1
  FFF5B829  EFC3              mov.l   r12, r3
  FFF5B82B  EF84              mov.l   r8, r4
  FFF5B82D  39920A            bsr.w   sub_FFF5C2BF  ; XREF OUT: 0xFFF5C2BF:sub_FFF5C2BF
  FFF5B830  6240              add     #4, sp
  FFF5B832  B302              movu.b  14h+var_8[sp], r2
  FFF5B834  B401              movu.b  14h+var_4[sp], r1
  FFF5B836  054CADFF          bsr.a   sub_FFF56582  ; XREF OUT: 0xFFF56582:sub_FFF56582
  FFF5B83A  7541FF            mov.l   #-1, r1
  FFF5B83D  05EE94FF          bsr.a   sub_FFF54D2B  ; XREF OUT: 0xFFF54D2B:sub_FFF54D2B
  FFF5B841  5B61              movu.b  r6, r1
  FFF5B843  3F6C0C            rtsd    #30h, r6-r12
