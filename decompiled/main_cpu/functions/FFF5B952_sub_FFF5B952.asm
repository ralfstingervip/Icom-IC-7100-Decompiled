; ============================================================================
; Function: sub_FFF5B952
; Address:  0xFFF5B952 - 0xFFF5B9B9 (size=103 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2F9E9 (sub_FFF2F9C5) [Code_Near_Call]
;   <- 0xFFF2FAF2 (sub_FFF2FAB3) [Code_Near_Call]
;   <- 0xFFF62014 (sub_FFF6200A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
; ============================================================================

sub_FFF5B952:
  ; XREF IN: 0xFFF2F9E9(Code_Near_Call), 0xFFF2FAF2(Code_Near_Call), 0xFFF62014(Code_Near_Call)
  FFF5B952  6E68              pushm   r6-r8
  FFF5B954  6040              sub     #4, sp
  FFF5B956  B02E              movu.b  1[r2], r6
  FFF5B958  EF17              mov.l   r1, r7
  FFF5B95A  5821              movu.b  [r2], r1
  FFF5B95C  6C86              shll    #8, r6
  FFF5B95E  EF28              mov.l   r2, r8
  FFF5B960  492602            add     2[r2], r6
  FFF5B963  0566F0FB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5B967  C301              mov.b   r1, 4+var_4[sp]
  FFF5B969  6A41              shar    #4, r1
  FFF5B96B  754F30            mov.l   #30h, r15 ; '0'
  FFF5B96E  4BF1              add     r15, r1
  FFF5B970  C371              mov.b   r1, [r7]
  FFF5B972  5805              movu.b  4+var_4[sp], r5
  FFF5B974  5F62              movu.w  r6, r2
  FFF5B976  64F5              and     #0Fh, r5
  FFF5B978  4BF5              add     r15, r5
  FFF5B97A  807D              mov.b   r5, 1[r7]
  FFF5B97C  EF01              mov.l   sp, r1
  FFF5B97E  6633              mov.l   #3, r3
  FFF5B980  058AF0FB          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF5B984  5805              movu.b  4+var_4[sp], r5
  FFF5B986  754F30            mov.l   #30h, r15 ; '0'
  FFF5B989  64F5              and     #0Fh, r5
  FFF5B98B  4BF5              add     r15, r5
  FFF5B98D  80F5              mov.b   r5, 2[r7]
  FFF5B98F  B00D              movu.b  4+var_3[sp], r5
  FFF5B991  6A45              shar    #4, r5
  FFF5B993  4BF5              add     r15, r5
  FFF5B995  80FD              mov.b   r5, 3[r7]
  FFF5B997  B00D              movu.b  4+var_3[sp], r5
  FFF5B999  64F5              and     #0Fh, r5
  FFF5B99B  4BF5              add     r15, r5
  FFF5B99D  8175              mov.b   r5, 4[r7]
  FFF5B99F  B085              movu.b  4+var_2[sp], r5
  FFF5B9A1  6A45              shar    #4, r5
  FFF5B9A3  4BF5              add     r15, r5
  FFF5B9A5  817D              mov.b   r5, 5[r7]
  FFF5B9A7  B085              movu.b  4+var_2[sp], r5
  FFF5B9A9  64F5              and     #0Fh, r5
  FFF5B9AB  4BF5              add     r15, r5
  FFF5B9AD  81F5              mov.b   r5, 6[r7]
  FFF5B9AF  C77F07            mov.b   r15, 7[r7]
  FFF5B9B2  C5870308          mov.b   3[r8], 8[r7]
  FFF5B9B6  3F6804            rtsd    #10h, r6-r8
