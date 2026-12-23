; ============================================================================
; Function: sub_FFF063A0
; Address:  0xFFF063A0 - 0xFFF0644B (size=171 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF06656 (sub_FFF0661A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF45F56 (sub_FFF45F56) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFFFC226 (sub_FFFFC226) [Code_Near_Call]
;   -> 0xFFFFC3B9 (sub_FFFFC3B9) [Code_Near_Call]
;   -> 0xFFF062B6 (sub_FFF062B6) [Code_Near_Call]
; ============================================================================

sub_FFF063A0:
  ; XREF IN: 0xFFF06656(Code_Near_Call)
  FFF063A0  6E6C              pushm   r6-r12
  FFF063A2  7100F0            add     #-10h, sp, sp
  FFF063A5  6607              mov.l   #0, r7
  FFF063A7  D307              mov.w   r7, 10h+var_10[sp]
  FFF063A9  9087              mov.w   r7, 10h+var_C[sp]
  FFF063AB  8207              mov.b   r7, 10h+var_8[sp]
  FFF063AD  EF29              mov.l   r2, r9
  FFF063AF  EF18              mov.l   r1, r8
  FFF063B1  05A5FB03          bsr.a   sub_FFF45F56  ; XREF OUT: 0xFFF45F56:sub_FFF45F56
  FFF063B5  EF76              mov.l   r7, r6
  FFF063B7  6101              cmp     #0, r1
  FFF063B9  200C              beq.b   loc_FFF063C5  ; XREF OUT: 0xFFF063C5:loc_FFF063C5
  FFF063BB  7541FF            mov.l   #-1, r1
  FFF063BE  05C25E0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF063C2  3F6C0B            rtsd    #2Ch, r6-r12 ; ','
loc_FFF063C5:
  ; XREF IN: 0xFFF063B9(Code_Near_Jump)
  FFF063C5  7541AA            mov.l   #-56h, r1
  FFF063C8  FBC2C1D60000      mov.l   #byte_D6C1, r12  ; XREF OUT: 0x0000D6C1:byte_D6C1
  FFF063CE  05B25E0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF063D2  71CAFF            add     #-1, r12, r10
  FFF063D5  EF0B              mov.l   sp, r11
loc_FFF063D7:
  ; XREF IN: 0xFFF063E0(Code_Near_Jump), 0xFFF063F8(Code_Near_Jump), 0xFFF06403(Code_Near_Jump), 0xFFF06420(Code_Near_Jump), 0xFFF06428(Code_Near_Jump), 0xFFF06434(Code_Near_Jump), 0xFFF06446(Code_Near_Jump)
  FFF063D7  71010C            add     #10h+var_4, sp, r1
  FFF063DA  054C5E0F          bsr.a   sub_FFFFC226  ; XREF OUT: 0xFFFFC226:sub_FFFFC226
  FFF063DE  6101              cmp     #0, r1
  FFF063E0  21F7              bne.b   loc_FFF063D7  ; XREF OUT: 0xFFF063D7:loc_FFF063D7
  FFF063E2  B301              movu.b  10h+var_4[sp], r1
  FFF063E4  EF82              mov.l   r8, r2
  FFF063E6  EF93              mov.l   r9, r3
  FFF063E8  05D15F0F          bsr.a   sub_FFFFC3B9  ; XREF OUT: 0xFFFFC3B9:sub_FFFFC3B9
  FFF063EC  EF14              mov.l   r1, r4
  FFF063EE  8301              mov.b   r1, 10h+var_4[sp]
  FFF063F0  7551FE            cmp     #-2, r1
  FFF063F3  1F                bne.s   loc_FFF063FA  ; XREF OUT: 0xFFF063FA:loc_FFF063FA
  FFF063F4  6616              mov.l   #1, r6
  FFF063F6  6607              mov.l   #0, r7
  FFF063F8  2EDF              bra.b   loc_FFF063D7  ; XREF OUT: 0xFFF063D7:loc_FFF063D7
loc_FFF063FA:
  ; XREF IN: 0xFFF063F3(Code_Near_Jump)
  FFF063FA  7551FD            cmp     #-3, r1
  FFF063FD  2125              bne.b   loc_FFF06422  ; XREF OUT: 0xFFF06422:loc_FFF06422
  FFF063FF  5F66              movu.w  r6, r6
  FFF06401  6116              cmp     #1, r6
  FFF06403  2BD4              ble.b   loc_FFF063D7  ; XREF OUT: 0xFFF063D7:loc_FFF063D7
  FFF06405  710F08            add     #10h+var_8, sp, r15
  FFF06408  7EAF              push.l  r15
  FFF0640A  EF62              mov.l   r6, r2
  FFF0640C  EFC1              mov.l   r12, r1
  FFF0640E  EFB3              mov.l   r11, r3
  FFF06410  710408            add     #14h+var_C, sp, r4
  FFF06413  39A3FE            bsr.w   sub_FFF062B6  ; XREF OUT: 0xFFF062B6:sub_FFF062B6
  FFF06416  6240              add     #4, sp
  FFF06418  6616              mov.l   #1, r6
  FFF0641A  6607              mov.l   #0, r7
  FFF0641C  6101              cmp     #0, r1
  FFF0641E  212A              bne.b   loc_FFF06448  ; XREF OUT: 0xFFF06448:loc_FFF06448
  FFF06420  2EB7              bra.b   loc_FFF063D7  ; XREF OUT: 0xFFF063D7:loc_FFF063D7
loc_FFF06422:
  ; XREF IN: 0xFFF063FD(Code_Near_Jump)
  FFF06422  7551FF            cmp     #-1, r1
  FFF06425  1D                bne.s   loc_FFF0642A  ; XREF OUT: 0xFFF0642A:loc_FFF0642A
  FFF06426  6617              mov.l   #1, r7
  FFF06428  2EAF              bra.b   loc_FFF063D7  ; XREF OUT: 0xFFF063D7:loc_FFF063D7
loc_FFF0642A:
  ; XREF IN: 0xFFF06425(Code_Near_Jump)
  FFF0642A  5F66              movu.w  r6, r6
  FFF0642C  76060401          cmp     #104h, r6
  FFF06430  2B06              ble.b   loc_FFF06436  ; XREF OUT: 0xFFF06436:loc_FFF06436
  FFF06432  6616              mov.l   #1, r6
  FFF06434  2EA3              bra.b   loc_FFF063D7  ; XREF OUT: 0xFFF063D7:loc_FFF063D7
loc_FFF06436:
  ; XREF IN: 0xFFF06430(Code_Near_Jump)
  FFF06436  6107              cmp     #0, r7
  FFF06438  17                beq.s   loc_FFF0643F  ; XREF OUT: 0xFFF0643F:loc_FFF0643F
  FFF06439  7634F000          or      #0F0h, r4
  FFF0643D  8304              mov.b   r4, 10h+var_4[sp]
loc_FFF0643F:
  ; XREF IN: 0xFFF06438(Code_Near_Jump)
  FFF0643F  FE06A4            mov.b   r4, [r6, r10]
  FFF06442  6216              add     #1, r6
  FFF06444  6607              mov.l   #0, r7
  FFF06446  2E91              bra.b   loc_FFF063D7  ; XREF OUT: 0xFFF063D7:loc_FFF063D7
loc_FFF06448:
  ; XREF IN: 0xFFF0641E(Code_Near_Jump)
  FFF06448  3F6C0B            rtsd    #2Ch, r6-r12
