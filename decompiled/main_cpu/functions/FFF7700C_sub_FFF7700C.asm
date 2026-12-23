; ============================================================================
; Function: sub_FFF7700C
; Address:  0xFFF7700C - 0xFFF7704D (size=65 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF7716C (sub_FFF7704D) [Code_Near_Call]
;   <- 0xFFF77C82 (sub_FFF77C4C) [Code_Near_Call]
;   <- 0xFFF77CD0 (sub_FFF77CAA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF77A28 (sub_FFF77A28) [Code_Near_Call]
;   -> 0xFFF76FC0 (sub_FFF76FC0) [Code_Near_Call]
; ============================================================================

sub_FFF7700C:
  ; XREF IN: 0xFFF7716C(Code_Near_Call), 0xFFF77C82(Code_Near_Call), 0xFFF77CD0(Code_Near_Call)
  FFF7700C  6E67              pushm   r6-r7
  FFF7700E  7100F0            add     #-10h, sp, sp
  FFF77011  A81D              mov.l   4[r1], r5
  FFF77013  EF17              mov.l   r1, r7
  FFF77015  6215              add     #1, r5
  FFF77017  A01D              mov.l   r5, 4[r1]
  FFF77019  F11008            bset    #0, 8[r1].b
  FFF7701C  E301              mov.l   r1, 10h+var_10[sp]
  FFF7701E  E5100502          mov.l   14h[r1], 10h+var_8[sp]
  FFF77022  E5100403          mov.l   10h[r1], 10h+var_4[sp]
  FFF77026  E5100601          mov.l   18h[r1], 10h+var_C[sp]
  FFF7702A  EF01              mov.l   sp, r1
  FFF7702C  39FC09            bsr.w   sub_FFF77A28  ; XREF OUT: 0xFFF77A28:sub_FFF77A28
  FFF7702F  F17808            bclr    #0, 8[r7].b
  FFF77032  A87D              mov.l   4[r7], r5
  FFF77034  6606              mov.l   #0, r6
  FFF77036  6015              sub     #1, r5
  FFF77038  A07D              mov.l   r5, 4[r7]
  FFF7703A  06857105          cmp     14h[r7].l, r1
  FFF7703E  15                beq.s   loc_FFF77043  ; XREF OUT: 0xFFF77043:loc_FFF77043
  FFF7703F  FB6AFFB9          mov.l   #-4601h, r6
loc_FFF77043:
  ; XREF IN: 0xFFF7703E(Code_Near_Jump)
  FFF77043  EF71              mov.l   r7, r1
  FFF77045  397BFF            bsr.w   sub_FFF76FC0  ; XREF OUT: 0xFFF76FC0:sub_FFF76FC0
  FFF77048  EF61              mov.l   r6, r1
  FFF7704A  3F6706            rtsd    #18h, r6-r7
