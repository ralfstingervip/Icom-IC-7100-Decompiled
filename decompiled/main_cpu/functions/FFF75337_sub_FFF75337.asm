; ============================================================================
; Function: sub_FFF75337
; Address:  0xFFF75337 - 0xFFF7537F (size=72 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF74D65 (sub_FFF74BA4) [Code_Near_Call]
;   <- 0xFFF7545A (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF7558B (sub_FFF754AE) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF748B9 (sub_FFF748B9) [Code_Near_Call]
;   -> 0xFFF7A5CA (sub_FFF7A5CA) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F7DD: 'FAT: free dir entry 0x%x(0x%x-0x%x) failed (dev 0x%x)\n'
; ============================================================================

sub_FFF75337:
  ; XREF IN: 0xFFF74D65(Code_Near_Call), 0xFFF7545A(Code_Near_Call), 0xFFF7558B(Code_Near_Call)
  FFF75337  6E68              pushm   r6-r8
  FFF75339  6080              sub     #8, sp
  FFF7533B  EF26              mov.l   r2, r6
  FFF7533D  A922              mov.l   10h[r2], r2
  FFF7533F  A96F              mov.l   14h[r6], r7
  FFF75341  EF18              mov.l   r1, r8
  FFF75343  4327              sub     r2, r7
  FFF75345  7EA0              push.l  sp
  FFF75347  710508            add     #0Ch+var_4, sp, r5
  FFF7534A  7EA5              push.l  r5
  FFF7534C  FB521A53F7FF      mov.l   #sub_FFF7531A, r5  ; XREF OUT: 0xFFF7531A:sub_FFF7531A
  FFF75352  7EA5              push.l  r5
  FFF75354  6603              mov.l   #0, r3
  FFF75356  EF74              mov.l   r7, r4
  FFF75358  3961F5            bsr.w   sub_FFF748B9  ; XREF OUT: 0xFFF748B9:sub_FFF748B9
  FFF7535B  62C0              add     #0Ch, sp
  FFF7535D  4771              cmp     r7, r1
  FFF7535F  201D              beq.b   loc_FFF7537C  ; XREF OUT: 0xFFF7537C:loc_FFF7537C
  FFF75361  F58A03            push.l  0Ch[r8]
  FFF75364  F56A05            push.l  14h[r6]
  FFF75367  F56A04            push.l  10h[r6]
  FFF7536A  F58A04            push.l  10h[r8]
  FFF7536D  FB52DDF7F9FF      mov.l   #aFatFreeDirEntr, r5; "FAT: free dir entry 0x%x(0x%x-0x%x) fai"...  ; XREF OUT: 0xFFF9F7DD:aFatFreeDirEntr
  FFF75373  7EA5              push.l  r5
  FFF75375  05555200          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF75379  710014            add     #14h, sp, sp
loc_FFF7537C:
  ; XREF IN: 0xFFF7535F(Code_Near_Jump)
  FFF7537C  3F6805            rtsd    #14h, r6-r8
