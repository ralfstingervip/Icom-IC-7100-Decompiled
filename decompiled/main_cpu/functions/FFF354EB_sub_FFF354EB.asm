; ============================================================================
; Function: sub_FFF354EB
; Address:  0xFFF354EB - 0xFFF35534 (size=73 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF353A0 (sub_FFF351D8) [Code_Near_Call]
;   <- 0xFFF353AE (sub_FFF351D8) [Code_Near_Call]
;   <- 0xFFF353BC (sub_FFF351D8) [Code_Near_Call]
;   <- 0xFFF353CA (sub_FFF351D8) [Code_Near_Call]
;   <- 0xFFF353D8 (sub_FFF351D8) [Code_Near_Call]
;   <- 0xFFF353E6 (sub_FFF351D8) [Code_Near_Call]
;   <- 0xFFF3597C (sub_FFF35924) [Code_Near_Call]
; ============================================================================

sub_FFF354EB:
  ; XREF IN: 0xFFF353A0(Code_Near_Call), 0xFFF353AE(Code_Near_Call), 0xFFF353BC(Code_Near_Call), 0xFFF353CA(Code_Near_Call), 0xFFF353D8(Code_Near_Call), 0xFFF353E6(Code_Near_Call), 0xFFF3597C(Code_Near_Call)
  FFF354EB  6E67              pushm   r6-r7
  FFF354ED  EF1F              mov.l   r1, r15
  FFF354EF  EF31              mov.l   r3, r1
  FFF354F1  58F6              movu.b  [r15], r6
  FFF354F3  59F301            movu.b  1[r15], r3
  FFF354F6  EF27              mov.l   r2, r7
  FFF354F8  59F203            movu.b  3[r15], r2
  FFF354FB  4736              cmp     r3, r6
  FFF354FD  2B08              ble.b   loc_FFF35505  ; XREF OUT: 0xFFF35505:loc_FFF35505
  FFF354FF  EF63              mov.l   r6, r3
  FFF35501  6682              mov.l   #8, r2
  FFF35503  2E16              bra.b   loc_FFF35519  ; XREF OUT: 0xFFF35519:loc_FFF35519
loc_FFF35505:
  ; XREF IN: 0xFFF354FD(Code_Near_Jump)
  FFF35505  6102              cmp     #0, r2
  FFF35507  15                beq.s   loc_FFF3550C  ; XREF OUT: 0xFFF3550C:loc_FFF3550C
  FFF35508  6012              sub     #1, r2
  FFF3550A  2E0F              bra.b   loc_FFF35519  ; XREF OUT: 0xFFF35519:loc_FFF35519
loc_FFF3550C:
  ; XREF IN: 0xFFF35507(Code_Near_Jump)
  FFF3550C  FF0463            sub     r6, r3, r4
  FFF3550F  5B11              movu.b  r1, r1
  FFF35511  4313              sub     r1, r3
  FFF35513  4714              cmp     r1, r4
  FFF35515  2A04              bgt.b   loc_FFF35519  ; XREF OUT: 0xFFF35519:loc_FFF35519
  FFF35517  EF63              mov.l   r6, r3
loc_FFF35519:
  ; XREF IN: 0xFFF35503(Code_Near_Jump), 0xFFF3550A(Code_Near_Jump), 0xFFF35515(Code_Near_Jump)
  FFF35519  C7F301            mov.b   r3, 1[r15]
  FFF3551C  C7F203            mov.b   r2, 3[r15]
  FFF3551F  45F602            cmp     2[r15], r6
  FFF35522  2809              bge.b   loc_FFF3552B  ; XREF OUT: 0xFFF3552B:loc_FFF3552B
  FFF35524  5875              movu.b  [r7], r5
  FFF35526  755532            cmp     #32h, r5 ; '2'
  FFF35529  2908              blt.b   loc_FFF35531  ; XREF OUT: 0xFFF35531:loc_FFF35531
loc_FFF3552B:
  ; XREF IN: 0xFFF35522(Code_Near_Jump)
  FFF3552B  C7F602            mov.b   r6, 2[r15]
  FFF3552E  F87400            mov.b   #0, [r7]
loc_FFF35531:
  ; XREF IN: 0xFFF35529(Code_Near_Jump)
  FFF35531  3F6702            rtsd    #8, r6-r7
