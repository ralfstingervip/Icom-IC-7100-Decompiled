; ============================================================================
; Function: sub_FFF0D8E7
; Address:  0xFFF0D8E7 - 0xFFF0DA02 (size=283 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0DB07 (sub_FFF0DA4A) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
;   -> 0xFFF29B9C (sub_FFF29B9C) [Code_Near_Call]
;   -> 0xFFF29BAE (sub_FFF29BAE) [Code_Near_Call]
;   -> 0xFFF29B28 (sub_FFF29B28) [Code_Near_Call]
; ============================================================================

sub_FFF0D8E7:
  ; XREF IN: 0xFFF0DB07(Code_Near_Call)
  FFF0D8E7  6E6D              pushm   r6-r13
  FFF0D8E9  6080              sub     #8, sp
  FFF0D8EB  057EC201          bsr.a   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF0D8EF  EF1A              mov.l   r1, r10
  FFF0D8F1  05ABC201          bsr.a   sub_FFF29B9C  ; XREF OUT: 0xFFF29B9C:sub_FFF29B9C
  FFF0D8F5  EF19              mov.l   r1, r9
  FFF0D8F7  05B7C201          bsr.a   sub_FFF29BAE  ; XREF OUT: 0xFFF29BAE:sub_FFF29BAE
  FFF0D8FB  EF18              mov.l   r1, r8
  FFF0D8FD  052BC201          bsr.a   sub_FFF29B28  ; XREF OUT: 0xFFF29B28:sub_FFF29B28
  FFF0D901  FD74D101          xor     #1, r1
  FFF0D905  6411              and     #1, r1
  FFF0D907  FB721AAF0000      mov.l   #byte_AF1A, r7  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF0D90D  EF15              mov.l   r1, r5
  FFF0D90F  F477              btst    #7, [r7].b
  FFF0D911  FCDB32            scgeu.l r3
  FFF0D914  F471              btst    #1, [r7].b
  FFF0D916  FCDB42            scgeu.l r4
  FFF0D919  F57501            btst    #5, 1[r7].b
  FFF0D91C  FCD002            scgeu.b 8+var_8[sp]
  FFF0D91F  F57502            btst    #5, 2[r7].b
  FFF0D922  FCD10204          scgeu.b 8+var_4[sp]
  FFF0D926  F57102            btst    #1, 2[r7].b
  FFF0D929  FCDB22            scgeu.l r2
  FFF0D92C  F57002            btst    #0, 2[r7].b
  FFF0D92F  FCDB12            scgeu.l r1
  FFF0D932  EF1D              mov.l   r1, r13
  FFF0D934  F57703            btst    #7, 3[r7].b
  FFF0D937  FCDBF2            scgeu.l r15
  FFF0D93A  F57101            btst    #1, 1[r7].b
  FFF0D93D  FCDB12            scgeu.l r1
  FFF0D940  F57001            btst    #0, 1[r7].b
  FFF0D943  FCDB62            scgeu.l r6
  FFF0D946  6418              and     #1, r8
  FFF0D948  EF6C              mov.l   r6, r12
  FFF0D94A  F57702            btst    #7, 2[r7].b
  FFF0D94D  FCDB62            scgeu.l r6
  FFF0D950  EF6B              mov.l   r6, r11
  FFF0D952  FF2685            add     r8, r5, r6
  FFF0D955  4B36              add     r3, r6
  FFF0D957  4B46              add     r4, r6
  FFF0D959  64FA              and     #0Fh, r10
  FFF0D95B  4806              add     8+var_8[sp], r6
  FFF0D95D  FDA4A7            shar    #4, r10, r7
  FFF0D960  6417              and     #1, r7
  FFF0D962  4B76              add     r7, r6
  FFF0D964  FDA3A7            shar    #3, r10, r7
  FFF0D967  6417              and     #1, r7
  FFF0D969  4B76              add     r7, r6
  FFF0D96B  FDA2A7            shar    #2, r10, r7
  FFF0D96E  6417              and     #1, r7
  FFF0D970  4B76              add     r7, r6
  FFF0D972  FDA1A7            shar    #1, r10, r7
  FFF0D975  6417              and     #1, r7
  FFF0D977  4B76              add     r7, r6
  FFF0D979  EFA7              mov.l   r10, r7
  FFF0D97B  6439              and     #3, r9
  FFF0D97D  6417              and     #1, r7
  FFF0D97F  4B76              add     r7, r6
  FFF0D981  FDA197            shar    #1, r9, r7
  FFF0D984  6417              and     #1, r7
  FFF0D986  4B76              add     r7, r6
  FFF0D988  EF97              mov.l   r9, r7
  FFF0D98A  6417              and     #1, r7
  FFF0D98C  4B76              add     r7, r6
  FFF0D98E  490604            add     8+var_4[sp], r6
  FFF0D991  4B26              add     r2, r6
  FFF0D993  4BD6              add     r13, r6
  FFF0D995  6DD8              shll    #1Dh, r8
  FFF0D997  6DB5              shll    #1Bh, r5
  FFF0D999  4BF6              add     r15, r6
  FFF0D99B  4B58              add     r5, r8
  FFF0D99D  6DA3              shll    #1Ah, r3
  FFF0D99F  580E              movu.b  8+var_8[sp], r14
  FFF0D9A1  4B16              add     r1, r6
  FFF0D9A3  4B38              add     r3, r8
  FFF0D9A5  6D94              shll    #19h, r4
  FFF0D9A7  FF276C            add     r6, r12, r7
  FFF0D9AA  4B48              add     r4, r8
  FFF0D9AC  6D8E              shll    #18h, r14
  FFF0D9AE  752A1F            and     #1Fh, r10
  FFF0D9B1  4BB7              add     r11, r7
  FFF0D9B3  4BE8              add     r14, r8
  FFF0D9B5  6D2A              shll    #12h, r10
  FFF0D9B7  6439              and     #3, r9
  FFF0D9B9  590E04            movu.b  8+var_4[sp], r14
  FFF0D9BC  EF76              mov.l   r7, r6
  FFF0D9BE  4BA8              add     r10, r8
  FFF0D9C0  6D09              shll    #10h, r9
  FFF0D9C2  FD748608          div     #8, r6
  FFF0D9C6  4B98              add     r9, r8
  FFF0D9C8  6CEE              shll    #0Eh, r14
  FFF0D9CA  4BE8              add     r14, r8
  FFF0D9CC  6CD2              shll    #0Dh, r2
  FFF0D9CE  4B28              add     r2, r8
  FFF0D9D0  6CBD              shll    #0Bh, r13
  FFF0D9D2  6386              mul     #8, r6
  FFF0D9D4  4BD8              add     r13, r8
  FFF0D9D6  6CAF              shll    #0Ah, r15
  FFF0D9D8  4367              sub     r6, r7
  FFF0D9DA  4BF8              add     r15, r8
  FFF0D9DC  6C91              shll    #9, r1
  FFF0D9DE  4B18              add     r1, r8
  FFF0D9E0  6C8C              shll    #8, r12
  FFF0D9E2  FDA275            shar    #2, r7, r5
  FFF0D9E5  4BC8              add     r12, r8
  FFF0D9E7  6C7B              shll    #7, r11
  FFF0D9E9  6415              and     #1, r5
  FFF0D9EB  4BB8              add     r11, r8
  FFF0D9ED  6C65              shll    #6, r5
  FFF0D9EF  4B58              add     r5, r8
  FFF0D9F1  FDA175            shar    #1, r7, r5
  FFF0D9F4  6415              and     #1, r5
  FFF0D9F6  6C35              shll    #3, r5
  FFF0D9F8  FF2185            add     r8, r5, r1
  FFF0D9FB  6417              and     #1, r7
  FFF0D9FD  4B71              add     r7, r1
  FFF0D9FF  3F6D0A            rtsd    #28h, r6-r13
