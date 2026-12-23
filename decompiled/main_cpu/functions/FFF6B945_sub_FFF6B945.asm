; ============================================================================
; Function: sub_FFF6B945
; Address:  0xFFF6B945 - 0xFFF6B9AB (size=102 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF69A24 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69B22 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69B7A (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69C36 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6A426 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A4E7 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6B5F0 (sub_FFF6B5B4) [Code_Near_Call]
;   <- 0xFFF6BC02 (sub_FFF6BB9D) [Code_Near_Call]
; ============================================================================

sub_FFF6B945:
  ; XREF IN: 0xFFF69A24(Code_Near_Call), 0xFFF69B22(Code_Near_Call), 0xFFF69B7A(Code_Near_Call), 0xFFF69C36(Code_Near_Call), 0xFFF6A426(Code_Near_Call), 0xFFF6A4E7(Code_Near_Call), 0xFFF6B5F0(Code_Near_Call), 0xFFF6BC02(Code_Near_Call)
  FFF6B945  6E68              pushm   r6-r8
  FFF6B947  EF36              mov.l   r3, r6
  FFF6B949  5B23              movu.b  r2, r3
  FFF6B94B  6602              mov.l   #0, r2
  FFF6B94D  EF48              mov.l   r4, r8
  FFF6B94F  EF17              mov.l   r1, r7
  FFF6B951  7F88              sstr.b
  FFF6B953  EF62              mov.l   r6, r2
  FFF6B955  FB66FF            mov.l   #-1, r6
  FFF6B958  EF71              mov.l   r7, r1
  FFF6B95A  EF63              mov.l   r6, r3
  FFF6B95C  7F87              smovu
  FFF6B95E  6108              cmp     #0, r8
  FFF6B960  2048              beq.b   loc_FFF6B9A8  ; XREF OUT: 0xFFF6B9A8:loc_FFF6B9A8
  FFF6B962  EF71              mov.l   r7, r1
  FFF6B964  6602              mov.l   #0, r2
  FFF6B966  EF63              mov.l   r6, r3
  FFF6B968  7F80              suntil.b
  FFF6B96A  FB22B7F2F9FF      mov.l   #asc_FFF9F2B7, r2; "\\"  ; XREF OUT: 0xFFF9F2B7:asc_FFF9F2B7
  FFF6B970  6011              sub     #1, r1
  FFF6B972  7F87              smovu
  FFF6B974  EF71              mov.l   r7, r1
  FFF6B976  6602              mov.l   #0, r2
  FFF6B978  EF63              mov.l   r6, r3
  FFF6B97A  7F80              suntil.b
  FFF6B97C  EF82              mov.l   r8, r2
  FFF6B97E  6011              sub     #1, r1
  FFF6B980  7F87              smovu
  FFF6B982  A904              mov.l   arg_0[sp], r4
  FFF6B984  6104              cmp     #0, r4
  FFF6B986  2022              beq.b   loc_FFF6B9A8  ; XREF OUT: 0xFFF6B9A8:loc_FFF6B9A8
  FFF6B988  EF71              mov.l   r7, r1
  FFF6B98A  6602              mov.l   #0, r2
  FFF6B98C  EF63              mov.l   r6, r3
  FFF6B98E  7F80              suntil.b
  FFF6B990  FB22B7F2F9FF      mov.l   #asc_FFF9F2B7, r2; "\\"  ; XREF OUT: 0xFFF9F2B7:asc_FFF9F2B7
  FFF6B996  6011              sub     #1, r1
  FFF6B998  7F87              smovu
  FFF6B99A  EF71              mov.l   r7, r1
  FFF6B99C  6602              mov.l   #0, r2
  FFF6B99E  EF63              mov.l   r6, r3
  FFF6B9A0  7F80              suntil.b
  FFF6B9A2  A902              mov.l   arg_0[sp], r2
  FFF6B9A4  6011              sub     #1, r1
  FFF6B9A6  7F87              smovu
loc_FFF6B9A8:
  ; XREF IN: 0xFFF6B960(Code_Near_Jump), 0xFFF6B986(Code_Near_Jump)
  FFF6B9A8  3F6803            rtsd    #0Ch, r6-r8
