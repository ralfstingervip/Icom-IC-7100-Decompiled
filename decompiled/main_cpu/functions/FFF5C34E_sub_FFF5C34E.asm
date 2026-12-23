; ============================================================================
; Function: sub_FFF5C34E
; Address:  0xFFF5C34E - 0xFFF5C3BF (size=113 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF54890 (sub_FFF5484A) [Code_Near_Call]
;   <- 0xFFF54E55 (sub_FFF54E4F) [Code_Near_Jump]
;   <- 0xFFF5C450 (sub_FFF5C3BF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
; ============================================================================

sub_FFF5C34E:
  ; XREF IN: 0xFFF54890(Code_Near_Call), 0xFFF54E55(Code_Near_Jump), 0xFFF5C450(Code_Near_Call)
  FFF5C34E  6E68              pushm   r6-r8
  FFF5C350  6040              sub     #4, sp
  FFF5C352  B02E              movu.b  1[r2], r6
  FFF5C354  EF28              mov.l   r2, r8
  FFF5C356  6C86              shll    #8, r6
  FFF5C358  492602            add     2[r2], r6
  FFF5C35B  5822              movu.b  [r2], r2
  FFF5C35D  EF17              mov.l   r1, r7
  FFF5C35F  EF01              mov.l   sp, r1
  FFF5C361  0581E6FB          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF5C365  5804              movu.b  4+var_4[sp], r4
  FFF5C367  754F30            mov.l   #30h, r15 ; '0'
  FFF5C36A  64F4              and     #0Fh, r4
  FFF5C36C  4BF4              add     r15, r4
  FFF5C36E  C374              mov.b   r4, [r7]
  FFF5C370  B00D              movu.b  4+var_3[sp], r5
  FFF5C372  5F62              movu.w  r6, r2
  FFF5C374  6A45              shar    #4, r5
  FFF5C376  4BF5              add     r15, r5
  FFF5C378  807D              mov.b   r5, 1[r7]
  FFF5C37A  B00C              movu.b  4+var_3[sp], r4
  FFF5C37C  EF01              mov.l   sp, r1
  FFF5C37E  64F4              and     #0Fh, r4
  FFF5C380  4BF4              add     r15, r4
  FFF5C382  80F4              mov.b   r4, 2[r7]
  FFF5C384  6633              mov.l   #3, r3
  FFF5C386  0584E6FB          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF5C38A  5805              movu.b  4+var_4[sp], r5
  FFF5C38C  754F30            mov.l   #30h, r15 ; '0'
  FFF5C38F  64F5              and     #0Fh, r5
  FFF5C391  4BF5              add     r15, r5
  FFF5C393  80FD              mov.b   r5, 3[r7]
  FFF5C395  B00D              movu.b  4+var_3[sp], r5
  FFF5C397  6A45              shar    #4, r5
  FFF5C399  4BF5              add     r15, r5
  FFF5C39B  8175              mov.b   r5, 4[r7]
  FFF5C39D  B00D              movu.b  4+var_3[sp], r5
  FFF5C39F  64F5              and     #0Fh, r5
  FFF5C3A1  4BF5              add     r15, r5
  FFF5C3A3  817D              mov.b   r5, 5[r7]
  FFF5C3A5  B085              movu.b  4+var_2[sp], r5
  FFF5C3A7  6A45              shar    #4, r5
  FFF5C3A9  4BF5              add     r15, r5
  FFF5C3AB  81F5              mov.b   r5, 6[r7]
  FFF5C3AD  B085              movu.b  4+var_2[sp], r5
  FFF5C3AF  64F5              and     #0Fh, r5
  FFF5C3B1  4BF5              add     r15, r5
  FFF5C3B3  81FD              mov.b   r5, 7[r7]
  FFF5C3B5  C77F08            mov.b   r15, 8[r7]
  FFF5C3B8  C5870309          mov.b   3[r8], 9[r7]
  FFF5C3BC  3F6804            rtsd    #10h, r6-r8
