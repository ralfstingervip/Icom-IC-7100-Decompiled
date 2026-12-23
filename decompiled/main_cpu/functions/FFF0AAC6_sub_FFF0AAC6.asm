; ============================================================================
; Function: sub_FFF0AAC6
; Address:  0xFFF0AAC6 - 0xFFF0AAE7 (size=33 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0AB07 (sub_FFF0AAF5) [Code_Near_Call]
;   <- 0xFFF0AB80 (sub_FFF0AB3C) [Code_Near_Call]
;   <- 0xFFF0AD89 (sub_FFF0AD6C) [Code_Near_Call]
;   <- 0xFFF0B311 (sub_FFF0B2CD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
; ============================================================================

sub_FFF0AAC6:
  ; XREF IN: 0xFFF0AB07(Code_Near_Call), 0xFFF0AB80(Code_Near_Call), 0xFFF0AD89(Code_Near_Call), 0xFFF0B311(Code_Near_Call)
  FFF0AAC6  7EA6              push.l  r6
  FFF0AAC8  6080              sub     #8, sp
  FFF0AACA  EF16              mov.l   r1, r6
  FFF0AACC  EF01              mov.l   sp, r1
  FFF0AACE  6653              mov.l   #5, r3
  FFF0AAD0  053AFF00          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF0AAD4  B08D              movu.b  8+var_5[sp], r5
  FFF0AAD6  FD2065            mov.b   r5, [r6+]
  FFF0AAD9  B085              movu.b  8+var_6[sp], r5
  FFF0AADB  FD2065            mov.b   r5, [r6+]
  FFF0AADE  C10601            mov.b   8+var_7[sp], [r6]
  FFF0AAE1  716101            add     #1, r6, r1
  FFF0AAE4  3F6603            rtsd    #0Ch, r6-r6
