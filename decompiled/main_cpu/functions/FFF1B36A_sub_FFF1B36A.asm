; ============================================================================
; Function: sub_FFF1B36A
; Address:  0xFFF1B36A - 0xFFF1B387 (size=29 bytes, chunks=1)
; Callers (38):
;   <- 0xFFF11B99 (sub_FFF11B43) [Code_Near_Call]
;   <- 0xFFF11C05 (sub_FFF11BCD) [Code_Near_Call]
;   <- 0xFFF11C4D (sub_FFF11C20) [Code_Near_Call]
;   <- 0xFFF11D2B (sub_FFF11C5D) [Code_Near_Call]
;   <- 0xFFF16012 (sub_FFF15FF2) [Code_Near_Call]
;   <- 0xFFF288B6 (sub_FFF28898) [Code_Near_Call]
;   <- 0xFFF288C2 (sub_FFF28898) [Code_Near_Call]
;   <- 0xFFF302D9 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF302EF (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF30305 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF30500 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30515 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF3052A (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30540 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30556 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF31E6B (sub_FFF31E34) [Code_Near_Call]
;   <- 0xFFF31ED2 (sub_FFF31E7F) [Code_Near_Call]
;   <- 0xFFF31F4E (sub_FFF31F25) [Code_Near_Call]
;   <- 0xFFF31FBF (sub_FFF31F25) [Code_Near_Call]
;   <- 0xFFF3201F (sub_FFF31FF9) [Code_Near_Call]
;   <- 0xFFF320DC (sub_FFF3207C) [Code_Near_Call]
;   <- 0xFFF321BF (sub_FFF32128) [Code_Near_Call]
;   <- 0xFFF32272 (sub_FFF32222) [Code_Near_Call]
;   <- 0xFFF32287 (sub_FFF32222) [Code_Near_Call]
;   <- 0xFFF3229C (sub_FFF32222) [Code_Near_Call]
;   <- 0xFFF3234F (sub_FFF322FB) [Code_Near_Call]
;   <- 0xFFF32364 (sub_FFF322FB) [Code_Near_Call]
;   <- 0xFFF3247D (sub_FFF32403) [Code_Near_Call]
;   <- 0xFFF32A76 (sub_FFF329EA) [Code_Near_Call]
;   <- 0xFFF335BA (sub_FFF33411) [Code_Near_Call]
;   <- 0xFFF335CF (sub_FFF33411) [Code_Near_Call]
;   <- 0xFFF335E4 (sub_FFF33411) [Code_Near_Call]
;   <- 0xFFF335F9 (sub_FFF33411) [Code_Near_Call]
;   <- 0xFFF338B7 (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF338CD (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF338E4 (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF338FB (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF4F5FB (sub_FFF4F5D7) [Code_Near_Call]
; ============================================================================

sub_FFF1B36A:
  ; XREF IN: 0xFFF11B99(Code_Near_Call), 0xFFF11C05(Code_Near_Call), 0xFFF11C4D(Code_Near_Call), 0xFFF11D2B(Code_Near_Call), 0xFFF16012(Code_Near_Call), 0xFFF288B6(Code_Near_Call), 0xFFF288C2(Code_Near_Call), 0xFFF302D9(Code_Near_Call), ... (+30)
  FFF1B36A  5B22              movu.b  r2, r2
  FFF1B36C  7125FF            add     #-1, r2, r5
  FFF1B36F  4B51              add     r5, r1
  FFF1B371  2E0D              bra.b   loc_FFF1B37E  ; XREF OUT: 0xFFF1B37E:loc_FFF1B37E
loc_FFF1B373:
  ; XREF IN: 0xFFF1B382(Code_Near_Jump)
  FFF1B373  5815              movu.b  [r1], r5
  FFF1B375  755520            cmp     #20h, r5 ; ' '
  FFF1B378  210C              bne.b   loc_FFF1B384  ; XREF OUT: 0xFFF1B384:loc_FFF1B384
  FFF1B37A  6012              sub     #1, r2
  FFF1B37C  6011              sub     #1, r1
loc_FFF1B37E:
  ; XREF IN: 0xFFF1B371(Code_Near_Jump)
  FFF1B37E  5B22              movu.b  r2, r2
  FFF1B380  6102              cmp     #0, r2
  FFF1B382  21F1              bne.b   loc_FFF1B373  ; XREF OUT: 0xFFF1B373:loc_FFF1B373
loc_FFF1B384:
  ; XREF IN: 0xFFF1B378(Code_Near_Jump)
  FFF1B384  EF21              mov.l   r2, r1
  FFF1B386  02                rts
