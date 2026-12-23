; ============================================================================
; Function: sub_FFF5C2E7
; Address:  0xFFF5C2E7 - 0xFFF5C34E (size=103 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF54883 (sub_FFF5484A) [Code_Near_Call]
;   <- 0xFFF54E4B (sub_FFF54E45) [Code_Near_Jump]
;   <- 0xFFF5C427 (sub_FFF5C3BF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
; ============================================================================

sub_FFF5C2E7:
  ; XREF IN: 0xFFF54883(Code_Near_Call), 0xFFF54E4B(Code_Near_Jump), 0xFFF5C427(Code_Near_Call)
  FFF5C2E7  6E68              pushm   r6-r8
  FFF5C2E9  6040              sub     #4, sp
  FFF5C2EB  B02E              movu.b  1[r2], r6
  FFF5C2ED  EF17              mov.l   r1, r7
  FFF5C2EF  5821              movu.b  [r2], r1
  FFF5C2F1  6C86              shll    #8, r6
  FFF5C2F3  EF28              mov.l   r2, r8
  FFF5C2F5  492602            add     2[r2], r6
  FFF5C2F8  05D1E6FB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5C2FC  C301              mov.b   r1, 4+var_4[sp]
  FFF5C2FE  6A41              shar    #4, r1
  FFF5C300  754F30            mov.l   #30h, r15 ; '0'
  FFF5C303  4BF1              add     r15, r1
  FFF5C305  C371              mov.b   r1, [r7]
  FFF5C307  5805              movu.b  4+var_4[sp], r5
  FFF5C309  5F62              movu.w  r6, r2
  FFF5C30B  64F5              and     #0Fh, r5
  FFF5C30D  4BF5              add     r15, r5
  FFF5C30F  807D              mov.b   r5, 1[r7]
  FFF5C311  EF01              mov.l   sp, r1
  FFF5C313  6633              mov.l   #3, r3
  FFF5C315  05F5E6FB          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF5C319  5805              movu.b  4+var_4[sp], r5
  FFF5C31B  754F30            mov.l   #30h, r15 ; '0'
  FFF5C31E  64F5              and     #0Fh, r5
  FFF5C320  4BF5              add     r15, r5
  FFF5C322  80F5              mov.b   r5, 2[r7]
  FFF5C324  B00D              movu.b  4+var_3[sp], r5
  FFF5C326  6A45              shar    #4, r5
  FFF5C328  4BF5              add     r15, r5
  FFF5C32A  80FD              mov.b   r5, 3[r7]
  FFF5C32C  B00D              movu.b  4+var_3[sp], r5
  FFF5C32E  64F5              and     #0Fh, r5
  FFF5C330  4BF5              add     r15, r5
  FFF5C332  8175              mov.b   r5, 4[r7]
  FFF5C334  B085              movu.b  4+var_2[sp], r5
  FFF5C336  6A45              shar    #4, r5
  FFF5C338  4BF5              add     r15, r5
  FFF5C33A  817D              mov.b   r5, 5[r7]
  FFF5C33C  B085              movu.b  4+var_2[sp], r5
  FFF5C33E  64F5              and     #0Fh, r5
  FFF5C340  4BF5              add     r15, r5
  FFF5C342  81F5              mov.b   r5, 6[r7]
  FFF5C344  C77F07            mov.b   r15, 7[r7]
  FFF5C347  C5870308          mov.b   3[r8], 8[r7]
  FFF5C34B  3F6804            rtsd    #10h, r6-r8
