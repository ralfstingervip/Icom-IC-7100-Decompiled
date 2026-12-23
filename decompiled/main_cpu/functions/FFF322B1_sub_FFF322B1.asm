; ============================================================================
; Function: sub_FFF322B1
; Address:  0xFFF322B1 - 0xFFF322FB (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31BD9 (sub_FFF31B98) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF32222 (sub_FFF32222) [Code_Near_Call]
; ============================================================================

sub_FFF322B1:
  ; XREF IN: 0xFFF31BD9(Code_Near_Call)
  FFF322B1  6E69              pushm   r6-r9
  FFF322B3  60C0              sub     #0Ch, sp
  FFF322B5  EF16              mov.l   r1, r6
  FFF322B7  EF23              mov.l   r2, r3
  FFF322B9  EF01              mov.l   sp, r1
  FFF322BB  66B2              mov.l   #0Bh, r2
  FFF322BD  716903            add     #3, r6, r9
  FFF322C0  3962FF            bsr.w   sub_FFF32222  ; XREF OUT: 0xFFF32222:sub_FFF32222
  FFF322C3  EF91              mov.l   r9, r1
  FFF322C5  6643              mov.l   #4, r3
  FFF322C7  754220            mov.l   #20h, r2 ; ' '
  FFF322CA  7F88              sstr.b
  FFF322CC  716807            add     #7, r6, r8
  FFF322CF  EF81              mov.l   r8, r1
  FFF322D1  6643              mov.l   #4, r3
  FFF322D3  754220            mov.l   #20h, r2 ; ' '
  FFF322D6  7F88              sstr.b
  FFF322D8  71670B            add     #0Bh, r6, r7
  FFF322DB  EF71              mov.l   r7, r1
  FFF322DD  6623              mov.l   #2, r3
  FFF322DF  754220            mov.l   #20h, r2 ; ' '
  FFF322E2  7F88              sstr.b
  FFF322E4  71610D            add     #0Dh, r6, r1
  FFF322E7  6623              mov.l   #2, r3
  FFF322E9  754220            mov.l   #20h, r2 ; ' '
  FFF322EC  7F88              sstr.b
  FFF322EE  710407            add     #0Ch+var_5, sp, r4
  FFF322F1  E009              mov.l   0Ch+var_C[sp], [r9]
  FFF322F3  C10705            mov.b   0Ch+var_7[sp], [r7]
  FFF322F6  E048              mov.l   [r4], [r8]
  FFF322F8  3F6907            rtsd    #1Ch, r6-r9
