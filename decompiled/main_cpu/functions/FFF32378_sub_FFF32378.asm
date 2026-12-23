; ============================================================================
; Function: sub_FFF32378
; Address:  0xFFF32378 - 0xFFF323C2 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31BE2 (sub_FFF31B98) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF322FB (sub_FFF322FB) [Code_Near_Call]
; ============================================================================

sub_FFF32378:
  ; XREF IN: 0xFFF31BE2(Code_Near_Call)
  FFF32378  6E69              pushm   r6-r9
  FFF3237A  60C0              sub     #0Ch, sp
  FFF3237C  EF16              mov.l   r1, r6
  FFF3237E  EF23              mov.l   r2, r3
  FFF32380  EF01              mov.l   sp, r1
  FFF32382  66B2              mov.l   #0Bh, r2
  FFF32384  716903            add     #3, r6, r9
  FFF32387  3974FF            bsr.w   sub_FFF322FB  ; XREF OUT: 0xFFF322FB:sub_FFF322FB
  FFF3238A  EF91              mov.l   r9, r1
  FFF3238C  6643              mov.l   #4, r3
  FFF3238E  754220            mov.l   #20h, r2 ; ' '
  FFF32391  7F88              sstr.b
  FFF32393  716807            add     #7, r6, r8
  FFF32396  EF81              mov.l   r8, r1
  FFF32398  6643              mov.l   #4, r3
  FFF3239A  754220            mov.l   #20h, r2 ; ' '
  FFF3239D  7F88              sstr.b
  FFF3239F  71670B            add     #0Bh, r6, r7
  FFF323A2  EF71              mov.l   r7, r1
  FFF323A4  6623              mov.l   #2, r3
  FFF323A6  754220            mov.l   #20h, r2 ; ' '
  FFF323A9  7F88              sstr.b
  FFF323AB  71610D            add     #0Dh, r6, r1
  FFF323AE  6623              mov.l   #2, r3
  FFF323B0  754220            mov.l   #20h, r2 ; ' '
  FFF323B3  7F88              sstr.b
  FFF323B5  710407            add     #0Ch+var_5, sp, r4
  FFF323B8  E009              mov.l   0Ch+var_C[sp], [r9]
  FFF323BA  C10705            mov.b   0Ch+var_7[sp], [r7]
  FFF323BD  E048              mov.l   [r4], [r8]
  FFF323BF  3F6907            rtsd    #1Ch, r6-r9
