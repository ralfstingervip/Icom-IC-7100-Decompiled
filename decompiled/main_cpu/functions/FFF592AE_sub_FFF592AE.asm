; ============================================================================
; Function: sub_FFF592AE
; Address:  0xFFF592AE - 0xFFF5934D (size=159 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF59A0D (sub_FFF599DD) [Code_Near_Call]
;   <- 0xFFF59A3B (sub_FFF599DD) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD75: '        '
; ============================================================================

sub_FFF592AE:
  ; XREF IN: 0xFFF59A0D(Code_Near_Call), 0xFFF59A3B(Code_Near_Call)
  FFF592AE  6E6B              pushm   r6-r11
  FFF592B0  7100DC            add     #-24h, sp, sp
  FFF592B3  EF2B              mov.l   r2, r11
  FFF592B5  FB2275CDF9FF      mov.l   #asc_FFF9CD75, r2; "        "  ; XREF OUT: 0xFFF9CD75:asc_FFF9CD75
  FFF592BB  6683              mov.l   #8, r3
  FFF592BD  EF1A              mov.l   r1, r10
  FFF592BF  053C2302          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF592C3  FB9EFFFF00        mov.l   #byte_FFFF, r9  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF592C8  6101              cmp     #0, r1
  FFF592CA  207E              beq.b   loc_FFF59348  ; XREF OUT: 0xFFF59348:loc_FFF59348
  FFF592CC  EF01              mov.l   sp, r1
  FFF592CE  EFA2              mov.l   r10, r2
  FFF592D0  053AE8FF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF592D4  6673              mov.l   #7, r3
  FFF592D6  EF04              mov.l   sp, r4
  FFF592D8  6607              mov.l   #0, r7
loc_FFF592DA:
  ; XREF IN: 0xFFF592E1(Code_Near_Jump)
  FFF592DA  FD3845            movu.b  [r4+], r5
  FFF592DD  4B57              add     r5, r7
  FFF592DF  6013              sub     #1, r3
  FFF592E1  21F9              bne.b   loc_FFF592DA  ; XREF OUT: 0xFFF592DA:loc_FFF592DA
  FFF592E3  6608              mov.l   #0, r8
  FFF592E5  FB62D6640000      mov.l   #byte_64D6, r6  ; XREF OUT: 0x000064D6:byte_64D6
  FFF592EB  5B77              movu.b  r7, r7
  FFF592ED  2E4C              bra.b   loc_FFF59339  ; XREF OUT: 0xFFF59339:loc_FFF59339
loc_FFF592EF:
  ; XREF IN: 0xFFF59346(Code_Near_Jump)
  FFF592EF  EF61              mov.l   r6, r1
  FFF592F1  059817FC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF592F5  6101              cmp     #0, r1
  FFF592F7  2140              bne.b   loc_FFF59337  ; XREF OUT: 0xFFF59337:loc_FFF59337
  FFF592F9  FB4247650000      mov.l   #byte_6547, r4  ; XREF OUT: 0x00006547:byte_6547
  FFF592FF  FEC845            movu.b  [r8, r4], r5
  FFF59302  4757              cmp     r5, r7
  FFF59304  2133              bne.b   loc_FFF59337  ; XREF OUT: 0xFFF59337:loc_FFF59337
  FFF59306  6605              mov.l   #0, r5
  FFF59308  710F1C            add     #24h+var_8, sp, r15
  FFF5930B  C70B08            mov.b   r11, 24h+var_1C[sp]
  FFF5930E  820D              mov.b   r5, 24h+var_1B[sp]
  FFF59310  8285              mov.b   r5, 24h+var_1A[sp]
  FFF59312  3C0C03            mov.b   #3, 24h+var_18[sp]
  FFF59315  D70808            mov.w   r8, 24h+var_14[sp]
  FFF59318  E70F05            mov.l   r15, 24h+var_10[sp]
  FFF5931B  3D0C08            mov.w   #8, 24h+var_C[sp]
  FFF5931E  710108            add     #24h+var_1C, sp, r1
  FFF59321  054774FF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF59325  6683              mov.l   #8, r3
  FFF59327  EFA2              mov.l   r10, r2
  FFF59329  71011C            add     #24h+var_8, sp, r1
  FFF5932C  05CF2202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59330  6101              cmp     #0, r1
  FFF59332  1D                bne.s   loc_FFF59337  ; XREF OUT: 0xFFF59337:loc_FFF59337
  FFF59333  EF89              mov.l   r8, r9
  FFF59335  2E13              bra.b   loc_FFF59348  ; XREF OUT: 0xFFF59348:loc_FFF59348
loc_FFF59337:
  ; XREF IN: 0xFFF592F7(Code_Near_Jump), 0xFFF59304(Code_Near_Jump), 0xFFF59332(Code_Near_Jump)
  FFF59337  6218              add     #1, r8
loc_FFF59339:
  ; XREF IN: 0xFFF592ED(Code_Near_Jump)
  FFF59339  5F88              movu.w  r8, r8
  FFF5933B  FBE26C430000      mov.l   #byte_436C, r14  ; XREF OUT: 0x0000436C:byte_436C
  FFF59341  EF82              mov.l   r8, r2
  FFF59343  06C4E8            cmp     [r14].uw, r8
  FFF59346  29A9              blt.b   loc_FFF592EF  ; XREF OUT: 0xFFF592EF:loc_FFF592EF
loc_FFF59348:
  ; XREF IN: 0xFFF592CA(Code_Near_Jump), 0xFFF59335(Code_Near_Jump)
  FFF59348  5F91              movu.w  r9, r1
  FFF5934A  3F6B0F            rtsd    #3Ch, r6-r11
