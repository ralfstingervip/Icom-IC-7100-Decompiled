; ============================================================================
; Function: sub_FFF6BAA2
; Address:  0xFFF6BAA2 - 0xFFF6BAF9 (size=87 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF69A97 (sub_FFF699BB) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF6BA98 (sub_FFF6BA98) [Code_Near_Call]
;   -> 0xFFF5D17C (sub_FFF5D17C) [Code_Near_Call]
;   -> 0xFFF6BA60 (sub_FFF6BA60) [Code_Near_Call]
; ============================================================================

sub_FFF6BAA2:
  ; XREF IN: 0xFFF69A97(Code_Near_Call)
  FFF6BAA2  6E68              pushm   r6-r8
  FFF6BAA4  7100E8            add     #-18h, sp, sp
  FFF6BAA7  EF27              mov.l   r2, r7
  FFF6BAA9  39EFFF            bsr.w   sub_FFF6BA98  ; XREF OUT: 0xFFF6BA98:sub_FFF6BA98
  FFF6BAAC  6606              mov.l   #0, r6
  FFF6BAAE  6101              cmp     #0, r1
  FFF6BAB0  2044              beq.b   loc_FFF6BAF4  ; XREF OUT: 0xFFF6BAF4:loc_FFF6BAF4
  FFF6BAB2  EF71              mov.l   r7, r1
  FFF6BAB4  6602              mov.l   #0, r2
  FFF6BAB6  FB36FF            mov.l   #-1, r3
  FFF6BAB9  7F80              suntil.b
  FFF6BABB  FB46FE            mov.l   #-2, r4
  FFF6BABE  4334              sub     r3, r4
  FFF6BAC0  FB22B9F2F9FF      mov.l   #aWav_0, r2; "WAV"  ; XREF OUT: 0xFFF9F2B9:aWav_0
  FFF6BAC6  EF71              mov.l   r7, r1
  FFF6BAC8  5B43              movu.b  r4, r3
  FFF6BACA  05B216FF          bsr.a   sub_FFF5D17C  ; XREF OUT: 0xFFF5D17C:sub_FFF5D17C
  FFF6BACE  EF18              mov.l   r1, r8
  FFF6BAD0  EF01              mov.l   sp, r1
  FFF6BAD2  EF72              mov.l   r7, r2
  FFF6BAD4  EF83              mov.l   r8, r3
  FFF6BAD6  FF2608            add     sp, r8, r6
  FFF6BAD9  7F87              smovu
  FFF6BADB  6602              mov.l   #0, r2
  FFF6BADD  FF0136            sub     r3, r6, r1
  FFF6BAE0  7F88              sstr.b
  FFF6BAE2  6605              mov.l   #0, r5
  FFF6BAE4  FE0805            mov.b   r5, [r8, sp]
  FFF6BAE7  EF02              mov.l   sp, r2
  FFF6BAE9  FB12E1220000      mov.l   #byte_22E1, r1  ; XREF OUT: 0x000022E1:byte_22E1
  FFF6BAEF  3971FF            bsr.w   sub_FFF6BA60  ; XREF OUT: 0xFFF6BA60:sub_FFF6BA60
  FFF6BAF2  EF16              mov.l   r1, r6
loc_FFF6BAF4:
  ; XREF IN: 0xFFF6BAB0(Code_Near_Jump)
  FFF6BAF4  EF61              mov.l   r6, r1
  FFF6BAF6  3F6809            rtsd    #24h, r6-r8
