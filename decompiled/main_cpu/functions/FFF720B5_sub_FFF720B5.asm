; ============================================================================
; Function: sub_FFF720B5
; Address:  0xFFF720B5 - 0xFFF72119 (size=100 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF7216D (sub_FFF72119) [Code_Near_Call]
;   <- 0xFFF721BD (sub_FFF72119) [Code_Near_Call]
;   <- 0xFFF72263 (sub_FFF7220D) [Code_Near_Call]
;   <- 0xFFF72314 (sub_FFF7220D) [Code_Near_Call]
;   <- 0xFFF728EA (sub_FFF72823) [Code_Near_Call]
;   <- 0xFFF729D7 (sub_FFF72823) [Code_Near_Call]
;   <- 0xFFF73371 (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF734DF (sub_FFF73486) [Code_Near_Call]
;   <- 0xFFF73ED3 (sub_FFF73E8F) [Code_Near_Call]
;   <- 0xFFF74B45 (sub_FFF74B29) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
;   -> 0xFFF77924 (sub_FFF77924) [Code_Near_Call]
; ============================================================================

sub_FFF720B5:
  ; XREF IN: 0xFFF7216D(Code_Near_Call), 0xFFF721BD(Code_Near_Call), 0xFFF72263(Code_Near_Call), 0xFFF72314(Code_Near_Call), 0xFFF728EA(Code_Near_Call), 0xFFF729D7(Code_Near_Call), 0xFFF73371(Code_Near_Call), 0xFFF734DF(Code_Near_Call), ... (+2)
  FFF720B5  6E6A              pushm   r6-r10
  FFF720B7  EC45              mov.l   [r4], r5
  FFF720B9  EF47              mov.l   r4, r7
  FFF720BB  EF3A              mov.l   r3, r10
  FFF720BD  EF28              mov.l   r2, r8
  FFF720BF  EF19              mov.l   r1, r9
  FFF720C1  6105              cmp     #0, r5
  FFF720C3  2016              beq.b   loc_FFF720D9  ; XREF OUT: 0xFFF720D9:loc_FFF720D9
  FFF720C5  06857803          cmp     0Ch[r7].l, r8
  FFF720C9  1F                bne.s   loc_FFF720D0  ; XREF OUT: 0xFFF720D0:loc_FFF720D0
  FFF720CA  A8F5              mov.l   8[r7], r5
  FFF720CC  6105              cmp     #0, r5
  FFF720CE  2146              bne.b   loc_FFF72114  ; XREF OUT: 0xFFF72114:loc_FFF72114
loc_FFF720D0:
  ; XREF IN: 0xFFF720C9(Code_Near_Jump)
  FFF720D0  EF71              mov.l   r7, r1
  FFF720D2  3994FF            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF720D5  6101              cmp     #0, r1
  FFF720D7  213F              bne.b   loc_FFF72116  ; XREF OUT: 0xFFF72116:loc_FFF72116
loc_FFF720D9:
  ; XREF IN: 0xFFF720C3(Code_Near_Jump)
  FFF720D9  ED931E            mov.l   78h[r9], r3
  FFF720DC  611A              cmp     #1, r10
  FFF720DE  2114              bne.b   loc_FFF720F2  ; XREF OUT: 0xFFF720F2:loc_FFF720F2
  FFF720E0  AFBD              mov.l   7Ch[r3], r5
  FFF720E2  ED9613            mov.l   4Ch[r9], r6
  FFF720E5  EF84              mov.l   r8, r4
  FFF720E7  FD6254            shll    r5, r4
  FFF720EA  4346              sub     r4, r6
  FFF720EC  06A1053623        min     8Ch[r3].l, r6
  FFF720F1  0C                bra.s   loc_FFF720F5  ; XREF OUT: 0xFFF720F5:loc_FFF720F5
loc_FFF720F2:
  ; XREF IN: 0xFFF720DE(Code_Near_Jump)
  FFF720F2  ED3622            mov.l   88h[r3], r6
loc_FFF720F5:
  ; XREF IN: 0xFFF720F1(Code_Near_Jump)
  FFF720F5  7EA7              push.l  r7
  FFF720F7  EF91              mov.l   r9, r1
  FFF720F9  EF82              mov.l   r8, r2
  FFF720FB  EFA3              mov.l   r10, r3
  FFF720FD  EF64              mov.l   r6, r4
  FFF720FF  05255800          bsr.a   sub_FFF77924  ; XREF OUT: 0xFFF77924:sub_FFF77924
  FFF72103  6240              add     #4, sp
  FFF72105  4761              cmp     r6, r1
  FFF72107  200D              beq.b   loc_FFF72114  ; XREF OUT: 0xFFF72114:loc_FFF72114
  FFF72109  6101              cmp     #0, r1
  FFF7210B  290B              blt.b   loc_FFF72116  ; XREF OUT: 0xFFF72116:loc_FFF72116
  FFF7210D  FB1AFDB9          mov.l   #-4603h, r1
  FFF72111  3F6A05            rtsd    #14h, r6-r10
loc_FFF72114:
  ; XREF IN: 0xFFF720CE(Code_Near_Jump), 0xFFF72107(Code_Near_Jump)
  FFF72114  6601              mov.l   #0, r1
loc_FFF72116:
  ; XREF IN: 0xFFF720D7(Code_Near_Jump), 0xFFF7210B(Code_Near_Jump)
  FFF72116  3F6A05            rtsd    #14h, r6-r10
