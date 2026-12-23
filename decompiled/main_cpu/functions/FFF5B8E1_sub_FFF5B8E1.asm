; ============================================================================
; Function: sub_FFF5B8E1
; Address:  0xFFF5B8E1 - 0xFFF5B952 (size=113 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2FA60 (sub_FFF2FA3C) [Code_Near_Call]
;   <- 0xFFF2FAFB (sub_FFF2FAB3) [Code_Near_Call]
;   <- 0xFFF6204A (sub_FFF6200A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
; ============================================================================

sub_FFF5B8E1:
  ; XREF IN: 0xFFF2FA60(Code_Near_Call), 0xFFF2FAFB(Code_Near_Call), 0xFFF6204A(Code_Near_Call)
  FFF5B8E1  6E68              pushm   r6-r8
  FFF5B8E3  6040              sub     #4, sp
  FFF5B8E5  B02E              movu.b  1[r2], r6
  FFF5B8E7  EF28              mov.l   r2, r8
  FFF5B8E9  6C86              shll    #8, r6
  FFF5B8EB  492602            add     2[r2], r6
  FFF5B8EE  5822              movu.b  [r2], r2
  FFF5B8F0  EF17              mov.l   r1, r7
  FFF5B8F2  EF01              mov.l   sp, r1
  FFF5B8F4  05EEF0FB          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF5B8F8  5804              movu.b  4+var_4[sp], r4
  FFF5B8FA  754F30            mov.l   #30h, r15 ; '0'
  FFF5B8FD  64F4              and     #0Fh, r4
  FFF5B8FF  4BF4              add     r15, r4
  FFF5B901  C374              mov.b   r4, [r7]
  FFF5B903  B00D              movu.b  4+var_3[sp], r5
  FFF5B905  5F62              movu.w  r6, r2
  FFF5B907  6A45              shar    #4, r5
  FFF5B909  4BF5              add     r15, r5
  FFF5B90B  807D              mov.b   r5, 1[r7]
  FFF5B90D  B00C              movu.b  4+var_3[sp], r4
  FFF5B90F  EF01              mov.l   sp, r1
  FFF5B911  64F4              and     #0Fh, r4
  FFF5B913  4BF4              add     r15, r4
  FFF5B915  80F4              mov.b   r4, 2[r7]
  FFF5B917  6633              mov.l   #3, r3
  FFF5B919  05F1F0FB          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF5B91D  5805              movu.b  4+var_4[sp], r5
  FFF5B91F  754F30            mov.l   #30h, r15 ; '0'
  FFF5B922  64F5              and     #0Fh, r5
  FFF5B924  4BF5              add     r15, r5
  FFF5B926  80FD              mov.b   r5, 3[r7]
  FFF5B928  B00D              movu.b  4+var_3[sp], r5
  FFF5B92A  6A45              shar    #4, r5
  FFF5B92C  4BF5              add     r15, r5
  FFF5B92E  8175              mov.b   r5, 4[r7]
  FFF5B930  B00D              movu.b  4+var_3[sp], r5
  FFF5B932  64F5              and     #0Fh, r5
  FFF5B934  4BF5              add     r15, r5
  FFF5B936  817D              mov.b   r5, 5[r7]
  FFF5B938  B085              movu.b  4+var_2[sp], r5
  FFF5B93A  6A45              shar    #4, r5
  FFF5B93C  4BF5              add     r15, r5
  FFF5B93E  81F5              mov.b   r5, 6[r7]
  FFF5B940  B085              movu.b  4+var_2[sp], r5
  FFF5B942  64F5              and     #0Fh, r5
  FFF5B944  4BF5              add     r15, r5
  FFF5B946  81FD              mov.b   r5, 7[r7]
  FFF5B948  C77F08            mov.b   r15, 8[r7]
  FFF5B94B  C5870309          mov.b   3[r8], 9[r7]
  FFF5B94F  3F6804            rtsd    #10h, r6-r8
