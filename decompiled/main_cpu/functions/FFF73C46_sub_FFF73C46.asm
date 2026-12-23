; ============================================================================
; Function: sub_FFF73C46
; Address:  0xFFF73C46 - 0xFFF73D10 (size=202 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF74F31 (sub_FFF74EB4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF73AF6 (sub_FFF73AF6) [Code_Near_Call]
;   -> 0xFFF7A5BE (sub_FFF7A5BE) [Code_Near_Call]
; ============================================================================

sub_FFF73C46:
  ; XREF IN: 0xFFF74F31(Code_Near_Call)
  FFF73C46  6E69              pushm   r6-r9
  FFF73C48  6040              sub     #4, sp
  FFF73C4A  EF28              mov.l   r2, r8
  FFF73C4C  EF16              mov.l   r1, r6
  FFF73C4E  F80600            mov.l   #0, 4+var_4[sp]
  FFF73C51  0E                bra.s   loc_FFF73C57  ; XREF OUT: 0xFFF73C57:loc_FFF73C57
loc_FFF73C52:
  ; XREF IN: 0xFFF73C5C(Code_Near_Jump)
  FFF73C52  F80602            mov.l   #2, 4+var_4[sp]
  FFF73C55  6216              add     #1, r6
loc_FFF73C57:
  ; XREF IN: 0xFFF73C51(Code_Near_Jump)
  FFF73C57  5865              movu.b  [r6], r5
  FFF73C59  75552E            cmp     #2Eh, r5 ; '.'
  FFF73C5C  20F6              beq.b   loc_FFF73C52  ; XREF OUT: 0xFFF73C52:loc_FFF73C52
  FFF73C5E  718708            add     #8, r8, r7
  FFF73C61  2E27              bra.b   loc_FFF73C88  ; XREF OUT: 0xFFF73C88:loc_FFF73C88
loc_FFF73C63:
  ; XREF IN: 0xFFF73C8A(Code_Near_Jump)
  FFF73C63  75552E            cmp     #2Eh, r5 ; '.'
  FFF73C66  2026              beq.b   loc_FFF73C8C  ; XREF OUT: 0xFFF73C8C:loc_FFF73C8C
  FFF73C68  4778              cmp     r7, r8
  FFF73C6A  2222              bgeu.b  loc_FFF73C8C  ; XREF OUT: 0xFFF73C8C:loc_FFF73C8C
  FFF73C6C  755520            cmp     #20h, r5 ; ' '
  FFF73C6F  18                bne.s   loc_FFF73C77  ; XREF OUT: 0xFFF73C77:loc_FFF73C77
  FFF73C70  6216              add     #1, r6
  FFF73C72  F80602            mov.l   #2, 4+var_4[sp]
  FFF73C75  2E11              bra.b   loc_FFF73C86  ; XREF OUT: 0xFFF73C86:loc_FFF73C86
loc_FFF73C77:
  ; XREF IN: 0xFFF73C6F(Code_Near_Jump)
  FFF73C77  EF61              mov.l   r6, r1
  FFF73C79  EF82              mov.l   r8, r2
  FFF73C7B  EF73              mov.l   r7, r3
  FFF73C7D  EF04              mov.l   sp, r4
  FFF73C7F  3977FE            bsr.w   sub_FFF73AF6  ; XREF OUT: 0xFFF73AF6:sub_FFF73AF6
  FFF73C82  4B16              add     r1, r6
  FFF73C84  4B18              add     r1, r8
loc_FFF73C86:
  ; XREF IN: 0xFFF73C75(Code_Near_Jump)
  FFF73C86  5865              movu.b  [r6], r5
loc_FFF73C88:
  ; XREF IN: 0xFFF73C61(Code_Near_Jump)
  FFF73C88  6105              cmp     #0, r5
  FFF73C8A  21D9              bne.b   loc_FFF73C63  ; XREF OUT: 0xFFF73C63:loc_FFF73C63
loc_FFF73C8C:
  ; XREF IN: 0xFFF73C66(Code_Near_Jump), 0xFFF73C6A(Code_Near_Jump)
  FFF73C8C  4778              cmp     r7, r8
  FFF73C8E  2504              bleu.b  loc_FFF73C92  ; XREF OUT: 0xFFF73C92:loc_FFF73C92
  FFF73C90  EF78              mov.l   r7, r8
loc_FFF73C92:
  ; XREF IN: 0xFFF73C8E(Code_Near_Jump)
  FFF73C92  75552E            cmp     #2Eh, r5 ; '.'
  FFF73C95  11                beq.s   loc_FFF73C9E  ; XREF OUT: 0xFFF73C9E:loc_FFF73C9E
  FFF73C96  6105              cmp     #0, r5
  FFF73C98  16                beq.s   loc_FFF73C9E  ; XREF OUT: 0xFFF73C9E:loc_FFF73C9E
  FFF73C99  F80602            mov.l   #2, 4+var_4[sp]
  FFF73C9C  5865              movu.b  [r6], r5
loc_FFF73C9E:
  ; XREF IN: 0xFFF73C95(Code_Near_Jump), 0xFFF73C98(Code_Near_Jump)
  FFF73C9E  EF69              mov.l   r6, r9
  FFF73CA0  EF67              mov.l   r6, r7
  FFF73CA2  2E15              bra.b   loc_FFF73CB7  ; XREF OUT: 0xFFF73CB7:loc_FFF73CB7
loc_FFF73CA4:
  ; XREF IN: 0xFFF73CB9(Code_Near_Jump)
  FFF73CA4  75552E            cmp     #2Eh, r5 ; '.'
  FFF73CA7  1E                bne.s   loc_FFF73CAD  ; XREF OUT: 0xFFF73CAD:loc_FFF73CAD
  FFF73CA8  EF67              mov.l   r6, r7
  FFF73CAA  6216              add     #1, r6
  FFF73CAC  09                bra.s   loc_FFF73CB5  ; XREF OUT: 0xFFF73CB5:loc_FFF73CB5
loc_FFF73CAD:
  ; XREF IN: 0xFFF73CA7(Code_Near_Jump)
  FFF73CAD  EF61              mov.l   r6, r1
  FFF73CAF  050F6900          bsr.a   sub_FFF7A5BE  ; XREF OUT: 0xFFF7A5BE:sub_FFF7A5BE
  FFF73CB3  4B16              add     r1, r6
loc_FFF73CB5:
  ; XREF IN: 0xFFF73CAC(Code_Near_Jump)
  FFF73CB5  5865              movu.b  [r6], r5
loc_FFF73CB7:
  ; XREF IN: 0xFFF73CA2(Code_Near_Jump)
  FFF73CB7  6105              cmp     #0, r5
  FFF73CB9  21EB              bne.b   loc_FFF73CA4  ; XREF OUT: 0xFFF73CA4:loc_FFF73CA4
  FFF73CBB  4797              cmp     r9, r7
  FFF73CBD  14                beq.s   loc_FFF73CC1  ; XREF OUT: 0xFFF73CC1:loc_FFF73CC1
  FFF73CBE  F80602            mov.l   #2, 4+var_4[sp]
loc_FFF73CC1:
  ; XREF IN: 0xFFF73CBD(Code_Near_Jump)
  FFF73CC1  5875              movu.b  [r7], r5
  FFF73CC3  75552E            cmp     #2Eh, r5 ; '.'
  FFF73CC6  213A              bne.b   loc_FFF73D00  ; XREF OUT: 0xFFF73D00:loc_FFF73D00
  FFF73CC8  75452E            mov.l   #2Eh, r5 ; '.'
  FFF73CCB  FD2085            mov.b   r5, [r8+]
  FFF73CCE  718903            add     #3, r8, r9
  FFF73CD1  717601            add     #1, r7, r6
loc_FFF73CD4:
  ; XREF IN: 0xFFF73CE7(Code_Near_Jump), 0xFFF73CF8(Code_Near_Jump)
  FFF73CD4  5865              movu.b  [r6], r5
  FFF73CD6  6105              cmp     #0, r5
  FFF73CD8  2022              beq.b   loc_FFF73CFA  ; XREF OUT: 0xFFF73CFA:loc_FFF73CFA
  FFF73CDA  4798              cmp     r9, r8
  FFF73CDC  221E              bgeu.b  loc_FFF73CFA  ; XREF OUT: 0xFFF73CFA:loc_FFF73CFA
  FFF73CDE  755520            cmp     #20h, r5 ; ' '
  FFF73CE1  18                bne.s   loc_FFF73CE9  ; XREF OUT: 0xFFF73CE9:loc_FFF73CE9
  FFF73CE2  6216              add     #1, r6
  FFF73CE4  F80602            mov.l   #2, 4+var_4[sp]
  FFF73CE7  2EED              bra.b   loc_FFF73CD4  ; XREF OUT: 0xFFF73CD4:loc_FFF73CD4
loc_FFF73CE9:
  ; XREF IN: 0xFFF73CE1(Code_Near_Jump)
  FFF73CE9  EF61              mov.l   r6, r1
  FFF73CEB  EF82              mov.l   r8, r2
  FFF73CED  EF04              mov.l   sp, r4
  FFF73CEF  EF93              mov.l   r9, r3
  FFF73CF1  3905FE            bsr.w   sub_FFF73AF6  ; XREF OUT: 0xFFF73AF6:sub_FFF73AF6
  FFF73CF4  4B16              add     r1, r6
  FFF73CF6  4B18              add     r1, r8
  FFF73CF8  2EDC              bra.b   loc_FFF73CD4  ; XREF OUT: 0xFFF73CD4:loc_FFF73CD4
loc_FFF73CFA:
  ; XREF IN: 0xFFF73CD8(Code_Near_Jump), 0xFFF73CDC(Code_Near_Jump)
  FFF73CFA  4798              cmp     r9, r8
  FFF73CFC  2504              bleu.b  loc_FFF73D00  ; XREF OUT: 0xFFF73D00:loc_FFF73D00
  FFF73CFE  EF98              mov.l   r9, r8
loc_FFF73D00:
  ; XREF IN: 0xFFF73CC6(Code_Near_Jump), 0xFFF73CFC(Code_Near_Jump)
  FFF73D00  F88400            mov.b   #0, [r8]
  FFF73D03  5865              movu.b  [r6], r5
  FFF73D05  6105              cmp     #0, r5
  FFF73D07  14                beq.s   loc_FFF73D0B  ; XREF OUT: 0xFFF73D0B:loc_FFF73D0B
  FFF73D08  F80602            mov.l   #2, 4+var_4[sp]
loc_FFF73D0B:
  ; XREF IN: 0xFFF73D07(Code_Near_Jump)
  FFF73D0B  EC01              mov.l   4+var_4[sp], r1
  FFF73D0D  3F6905            rtsd    #14h, r6-r9
