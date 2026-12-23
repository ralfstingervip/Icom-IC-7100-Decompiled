; ============================================================================
; Function: sub_FFF299ED
; Address:  0xFFF299ED - 0xFFF29A8D (size=160 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2A5AF (sub_FFF2A5A1) [Code_Near_Call]
;   <- 0xFFF3FAA7 (sub_FFF3F9EA) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF29C03 (sub_FFF29C03) [Code_Near_Call]
;   -> 0xFFF0E55D (sub_FFF0E55D) [Code_Near_Call]
; ============================================================================

sub_FFF299ED:
  ; XREF IN: 0xFFF2A5AF(Code_Near_Call), 0xFFF3FAA7(Code_Near_Call)
  FFF299ED  6E6A              pushm   r6-r10
  FFF299EF  6040              sub     #4, sp
  FFF299F1  EF16              mov.l   r1, r6
  FFF299F3  5B27              movu.b  r2, r7
  FFF299F5  397401            bsr.w   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF299F8  EF14              mov.l   r1, r4
  FFF299FA  751450            mul     #50h, r4 ; 'P'
  FFF299FD  FDC375            shll    #3, r7, r5
  FFF29A00  FB32D451F8FF      mov.l   #unk_FFF851D4, r3  ; XREF OUT: 0xFFF851D4:unk_FFF851D4
  FFF29A06  4B54              add     r5, r4
  FFF29A08  4B43              add     r4, r3
  FFF29A0A  EC31              mov.l   [r3], r1
  FFF29A0C  593A04            movu.b  4[r3], r10
  FFF29A0F  E301              mov.l   r1, 4+var_4[sp]
  FFF29A11  05C45A01          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF29A15  39EE01            bsr.w   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF29A18  FD84A8            shlr    #4, r10, r8
  FFF29A1B  64FA              and     #0Fh, r10
  FFF29A1D  EF19              mov.l   r1, r9
  FFF29A1F  6602              mov.l   #0, r2
  FFF29A21  7C07              btst    #0, r7
  FFF29A23  1B                bne.s   loc_FFF29A26  ; XREF OUT: 0xFFF29A26:loc_FFF29A26
  FFF29A24  6612              mov.l   #1, r2
loc_FFF29A26:
  ; XREF IN: 0xFFF29A23(Code_Near_Jump)
  FFF29A26  EF01              mov.l   sp, r1
  FFF29A28  6613              mov.l   #1, r3
  FFF29A2A  05334BFE          bsr.a   sub_FFF0E55D  ; XREF OUT: 0xFFF0E55D:sub_FFF0E55D
  FFF29A2E  FB2261C1F9FF      mov.l   #(asc_FFF9C150+11h), r2; ""  ; XREF OUT: 0xFFF9C161
  FFF29A34  754359            mov.l   #59h, r3 ; 'Y'
  FFF29A37  EF61              mov.l   r6, r1
  FFF29A39  7F8F              smovf
  FFF29A3B  716525            add     #25h, r6, r5 ; '%'
  FFF29A3E  EC04              mov.l   4+var_4[sp], r4
  FFF29A40  64F8              and     #0Fh, r8
  FFF29A42  E354              mov.l   r4, [r5]
  FFF29A44  716501            add     #1, r6, r5
  FFF29A47  E354              mov.l   r4, [r5]
  FFF29A49  596429            movu.b  29h[r6], r4
  FFF29A4C  6C48              shll    #4, r8
  FFF29A4E  64F4              and     #0Fh, r4
  FFF29A50  5784              or      r8, r4
  FFF29A52  C76429            mov.b   r4, 29h[r6]
  FFF29A55  FD8445            shlr    #4, r4, r5
  FFF29A58  B16C              movu.b  5[r6], r4
  FFF29A5A  64F5              and     #0Fh, r5
  FFF29A5C  64F4              and     #0Fh, r4
  FFF29A5E  6C45              shll    #4, r5
  FFF29A60  5754              or      r5, r4
  FFF29A62  816C              mov.b   r4, 5[r6]
  FFF29A64  596529            movu.b  29h[r6], r5
  FFF29A67  64FA              and     #0Fh, r10
  FFF29A69  7625F000          and     #0F0h, r5
  FFF29A6D  FF545A            or      r5, r10, r4
  FFF29A70  C76429            mov.b   r4, 29h[r6]
  FFF29A73  B16D              movu.b  5[r6], r5
  FFF29A75  64F4              and     #0Fh, r4
  FFF29A77  7625F000          and     #0F0h, r5
  FFF29A7B  64F4              and     #0Fh, r4
  FFF29A7D  5745              or      r4, r5
  FFF29A7F  816D              mov.b   r5, 5[r6]
  FFF29A81  71652F            add     #2Fh, r6, r5 ; '/'
  FFF29A84  62B6              add     #0Bh, r6
  FFF29A86  E359              mov.l   r9, [r5]
  FFF29A88  E369              mov.l   r9, [r6]
  FFF29A8A  3F6A06            rtsd    #18h, r6-r10
