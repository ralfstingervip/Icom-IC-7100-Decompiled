; ============================================================================
; Function: sub_FFF56295
; Address:  0xFFF56295 - 0xFFF56301 (size=108 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5632F (sub_FFF56322) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF55E94 (sub_FFF55E94) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF56295:
  ; XREF IN: 0xFFF5632F(Code_Near_Jump)
  FFF56295  6E67              pushm   r6-r7
  FFF56297  6040              sub     #4, sp
  FFF56299  5B33              movu.b  r3, r3
  FFF5629B  EF26              mov.l   r2, r6
  FFF5629D  EF17              mov.l   r1, r7
  FFF5629F  6103              cmp     #0, r3
  FFF562A1  2146              bne.b   loc_FFF562E7  ; XREF OUT: 0xFFF562E7:loc_FFF562E7
  FFF562A3  716202            add     #2, r6, r2
  FFF562A6  710102            add     #4+var_2, sp, r1
  FFF562A9  39EBFB            bsr.w   sub_FFF55E94  ; XREF OUT: 0xFFF55E94:sub_FFF55E94
  FFF562AC  6101              cmp     #0, r1
  FFF562AE  2036              beq.b   loc_FFF562E4  ; XREF OUT: 0xFFF562E4:loc_FFF562E4
  FFF562B0  5865              movu.b  [r6], r5
  FFF562B2  7151D0            add     #-30h, r5, r1
  FFF562B5  B06D              movu.b  1[r6], r5
  FFF562B7  63A1              mul     #0Ah, r1
  FFF562B9  7155D0            add     #-30h, r5, r5
  FFF562BC  4B51              add     r5, r1
  FFF562BE  6211              add     #1, r1
  FFF562C0  5B11              movu.b  r1, r1
  FFF562C2  75513C            cmp     #3Ch, r1 ; '<'
  FFF562C5  290A              blt.b   loc_FFF562CF  ; XREF OUT: 0xFFF562CF:loc_FFF562CF
  FFF562C7  75413B            mov.l   #3Bh, r1 ; ';'
  FFF562CA  F909013935        mov.w   #3539h, 4+var_2[sp]
loc_FFF562CF:
  ; XREF IN: 0xFFF562C5(Code_Near_Jump)
  FFF562CF  05FA46FC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF562D3  FD8415            shlr    #4, r1, r5
  FFF562D6  715530            add     #30h, r5, r5 ; '0'
  FFF562D9  64F1              and     #0Fh, r1
  FFF562DB  C305              mov.b   r5, 4+var_4[sp]
  FFF562DD  711530            add     #30h, r1, r5 ; '0'
  FFF562E0  800D              mov.b   r5, 4+var_3[sp]
  FFF562E2  2E0E              bra.b   loc_FFF562F0  ; XREF OUT: 0xFFF562F0:loc_FFF562F0
loc_FFF562E4:
  ; XREF IN: 0xFFF562AE(Code_Near_Jump)
  FFF562E4  D060              mov.w   [r6], 4+var_4[sp]
  FFF562E6  0A                bra.s   loc_FFF562F0  ; XREF OUT: 0xFFF562F0:loc_FFF562F0
loc_FFF562E7:
  ; XREF IN: 0xFFF562A1(Code_Near_Jump)
  FFF562E7  F8722D2D2D2D      mov.l   #2D2D2D2Dh, [r7]
  FFF562ED  3F6703            rtsd    #0Ch, r6-r7
loc_FFF562F0:
  ; XREF IN: 0xFFF562E2(Code_Near_Jump), 0xFFF562E6(Code_Near_Jump)
  FFF562F0  C007              mov.b   4+var_4[sp], [r7]
  FFF562F2  C5070101          mov.b   4+var_3[sp], 1[r7]
  FFF562F6  C5070202          mov.b   4+var_2[sp], 2[r7]
  FFF562FA  C5070303          mov.b   4+var_1[sp], 3[r7]
  FFF562FE  3F6703            rtsd    #0Ch, r6-r7
