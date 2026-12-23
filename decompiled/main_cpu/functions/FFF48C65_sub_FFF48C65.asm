; ============================================================================
; Function: sub_FFF48C65
; Address:  0xFFF48C65 - 0xFFF48D34 (size=207 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF48D8B (sub_FFF48D34) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
;   -> 0xFFF48A73 (sub_FFF48A73) [Code_Near_Call]
; ============================================================================

sub_FFF48C65:
  ; XREF IN: 0xFFF48D8B(Code_Near_Call)
  FFF48C65  6E6A              pushm   r6-r10
  FFF48C67  60C0              sub     #0Ch, sp
  FFF48C69  EF26              mov.l   r2, r6
  FFF48C6B  EF1A              mov.l   r1, r10
  FFF48C6D  6642              mov.l   #4, r2
  FFF48C6F  EF61              mov.l   r6, r1
  FFF48C71  39B6F9            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF48C74  7551FF            cmp     #-1, r1
  FFF48C77  3ABA00            beq.w   loc_FFF48D31  ; XREF OUT: 0xFFF48D31:loc_FFF48D31
  FFF48C7A  6211              add     #1, r1
  FFF48C7C  4B16              add     r1, r6
  FFF48C7E  6649              mov.l   #4, r9
  FFF48C80  6608              mov.l   #0, r8
loc_FFF48C82:
  ; XREF IN: 0xFFF48D2E(Code_Near_Jump)
  FFF48C82  5865              movu.b  [r6], r5
  FFF48C84  6617              mov.l   #1, r7
  FFF48C86  75552C            cmp     #2Ch, r5 ; ','
  FFF48C89  1F                bne.s   loc_FFF48C90  ; XREF OUT: 0xFFF48C90:loc_FFF48C90
  FFF48C8A  6607              mov.l   #0, r7
  FFF48C8C  6216              add     #1, r6
  FFF48C8E  2E1A              bra.b   loc_FFF48CA8  ; XREF OUT: 0xFFF48CA8:loc_FFF48CA8
loc_FFF48C90:
  ; XREF IN: 0xFFF48C89(Code_Near_Jump)
  FFF48C90  EF01              mov.l   sp, r1
  FFF48C92  754363            mov.l   #63h, r3 ; 'c'
  FFF48C95  EF62              mov.l   r6, r2
  FFF48C97  39DCFD            bsr.w   sub_FFF48A73  ; XREF OUT: 0xFFF48A73:sub_FFF48A73
  FFF48C9A  7701FFFF00        cmp     #0FFFFh, r1
  FFF48C9F  3A9200            beq.w   loc_FFF48D31  ; XREF OUT: 0xFFF48D31:loc_FFF48D31
  FFF48CA2  5C05              movu.w  0Ch+var_C[sp], r5
  FFF48CA4  4B16              add     r1, r6
  FFF48CA6  8105              mov.b   r5, 0Ch+var_8[sp]
loc_FFF48CA8:
  ; XREF IN: 0xFFF48C8E(Code_Near_Jump)
  FFF48CA8  5865              movu.b  [r6], r5
  FFF48CAA  75552C            cmp     #2Ch, r5 ; ','
  FFF48CAD  1F                bne.s   loc_FFF48CB4  ; XREF OUT: 0xFFF48CB4:loc_FFF48CB4
  FFF48CAE  6607              mov.l   #0, r7
  FFF48CB0  6216              add     #1, r6
  FFF48CB2  2E19              bra.b   loc_FFF48CCB  ; XREF OUT: 0xFFF48CCB:loc_FFF48CCB
loc_FFF48CB4:
  ; XREF IN: 0xFFF48CAD(Code_Near_Jump)
  FFF48CB4  EF01              mov.l   sp, r1
  FFF48CB6  75435A            mov.l   #5Ah, r3 ; 'Z'
  FFF48CB9  EF62              mov.l   r6, r2
  FFF48CBB  39B8FD            bsr.w   sub_FFF48A73  ; XREF OUT: 0xFFF48A73:sub_FFF48A73
  FFF48CBE  7701FFFF00        cmp     #0FFFFh, r1
  FFF48CC3  206E              beq.b   loc_FFF48D31  ; XREF OUT: 0xFFF48D31:loc_FFF48D31
  FFF48CC5  5C05              movu.w  0Ch+var_C[sp], r5
  FFF48CC7  4B16              add     r1, r6
  FFF48CC9  818D              mov.b   r5, 0Ch+var_5[sp]
loc_FFF48CCB:
  ; XREF IN: 0xFFF48CB2(Code_Near_Jump)
  FFF48CCB  5865              movu.b  [r6], r5
  FFF48CCD  75552C            cmp     #2Ch, r5 ; ','
  FFF48CD0  1F                bne.s   loc_FFF48CD7  ; XREF OUT: 0xFFF48CD7:loc_FFF48CD7
  FFF48CD1  6607              mov.l   #0, r7
  FFF48CD3  6216              add     #1, r6
  FFF48CD5  2E23              bra.b   loc_FFF48CF8  ; XREF OUT: 0xFFF48CF8:loc_FFF48CF8
loc_FFF48CD7:
  ; XREF IN: 0xFFF48CD0(Code_Near_Jump)
  FFF48CD7  EF01              mov.l   sp, r1
  FFF48CD9  FB3A6801          mov.l   #168h, r3
  FFF48CDD  EF62              mov.l   r6, r2
  FFF48CDF  3994FD            bsr.w   sub_FFF48A73  ; XREF OUT: 0xFFF48A73:sub_FFF48A73
  FFF48CE2  7701FFFF00        cmp     #0FFFFh, r1
  FFF48CE7  204A              beq.b   loc_FFF48D31  ; XREF OUT: 0xFFF48D31:loc_FFF48D31
  FFF48CE9  5C04              movu.w  0Ch+var_C[sp], r4
  FFF48CEB  76046801          cmp     #168h, r4
  FFF48CEF  1D                bne.s   loc_FFF48CF4  ; XREF OUT: 0xFFF48CF4:loc_FFF48CF4
  FFF48CF0  6604              mov.l   #0, r4
  FFF48CF2  D304              mov.w   r4, 0Ch+var_C[sp]
loc_FFF48CF4:
  ; XREF IN: 0xFFF48CEF(Code_Near_Jump)
  FFF48CF4  9104              mov.w   r4, 0Ch+var_4[sp]
  FFF48CF6  4B16              add     r1, r6
loc_FFF48CF8:
  ; XREF IN: 0xFFF48CD5(Code_Near_Jump)
  FFF48CF8  5865              movu.b  [r6], r5
  FFF48CFA  75552C            cmp     #2Ch, r5 ; ','
  FFF48CFD  18                bne.s   loc_FFF48D05  ; XREF OUT: 0xFFF48D05:loc_FFF48D05
  FFF48CFE  3C0600            mov.b   #0, 0Ch+var_6[sp]
  FFF48D01  6216              add     #1, r6
  FFF48D03  2E19              bra.b   loc_FFF48D1C  ; XREF OUT: 0xFFF48D1C:loc_FFF48D1C
loc_FFF48D05:
  ; XREF IN: 0xFFF48CFD(Code_Near_Jump)
  FFF48D05  EF01              mov.l   sp, r1
  FFF48D07  754363            mov.l   #63h, r3 ; 'c'
  FFF48D0A  EF62              mov.l   r6, r2
  FFF48D0C  3967FD            bsr.w   sub_FFF48A73  ; XREF OUT: 0xFFF48A73:sub_FFF48A73
  FFF48D0F  7701FFFF00        cmp     #0FFFFh, r1
  FFF48D14  201D              beq.b   loc_FFF48D31  ; XREF OUT: 0xFFF48D31:loc_FFF48D31
  FFF48D16  5C05              movu.w  0Ch+var_C[sp], r5
  FFF48D18  4B16              add     r1, r6
  FFF48D1A  8185              mov.b   r5, 0Ch+var_6[sp]
loc_FFF48D1C:
  ; XREF IN: 0xFFF48D03(Code_Near_Jump)
  FFF48D1C  6107              cmp     #0, r7
  FFF48D1E  200C              beq.b   loc_FFF48D2A  ; XREF OUT: 0xFFF48D2A:loc_FFF48D2A
  FFF48D20  FF21A8            add     r10, r8, r1
  FFF48D23  710204            add     #0Ch+var_8, sp, r2
  FFF48D26  6663              mov.l   #6, r3
  FFF48D28  7F8F              smovf
loc_FFF48D2A:
  ; XREF IN: 0xFFF48D1E(Code_Near_Jump)
  FFF48D2A  6268              add     #6, r8
  FFF48D2C  6019              sub     #1, r9
  FFF48D2E  3B54FF            bne.w   loc_FFF48C82  ; XREF OUT: 0xFFF48C82:loc_FFF48C82
loc_FFF48D31:
  ; XREF IN: 0xFFF48C77(Code_Near_Jump), 0xFFF48C9F(Code_Near_Jump), 0xFFF48CC3(Code_Near_Jump), 0xFFF48CE7(Code_Near_Jump), 0xFFF48D14(Code_Near_Jump)
  FFF48D31  3F6A08            rtsd    #20h, r6-r10
