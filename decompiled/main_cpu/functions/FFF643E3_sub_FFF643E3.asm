; ============================================================================
; Function: sub_FFF643E3
; Address:  0xFFF643E3 - 0xFFF64428 (size=69 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF61C5D (sub_FFF61C24) [Code_Near_Call]
;   <- 0xFFF61C87 (sub_FFF61C7D) [Code_Near_Call]
;   <- 0xFFF6270C (sub_FFF626F8) [Code_Near_Call]
;   <- 0xFFF62754 (sub_FFF626F8) [Code_Near_Call]
;   <- 0xFFF62787 (sub_FFF6276A) [Code_Near_Call]
;   <- 0xFFF637BF (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF6425E (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF64664 (sub_FFF6462B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF61606 (sub_FFF61606) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
;   -> 0xFFF615B6 (sub_FFF615B6) [Code_Near_Call]
; ============================================================================

sub_FFF643E3:
  ; XREF IN: 0xFFF61C5D(Code_Near_Call), 0xFFF61C87(Code_Near_Call), 0xFFF6270C(Code_Near_Call), 0xFFF62754(Code_Near_Call), 0xFFF62787(Code_Near_Call), 0xFFF637BF(Code_Near_Call), 0xFFF6425E(Code_Near_Call), 0xFFF64664(Code_Near_Call)
  FFF643E3  6E68              pushm   r6-r8
  FFF643E5  6080              sub     #8, sp
  FFF643E7  EF35              mov.l   r3, r5
  FFF643E9  EF48              mov.l   r4, r8
  FFF643EB  EF27              mov.l   r2, r7
  FFF643ED  EF04              mov.l   sp, r4
  FFF643EF  6603              mov.l   #0, r3
  FFF643F1  EF52              mov.l   r5, r2
  FFF643F3  EF16              mov.l   r1, r6
  FFF643F5  0511D2FF          bsr.a   sub_FFF61606  ; XREF OUT: 0xFFF61606:sub_FFF61606
  FFF643F9  754246            mov.l   #46h, r2 ; 'F'
  FFF643FC  391BE4            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF643FF  711500            add     #0, r1, r5
  FFF64402  2121              bne.b   loc_FFF64423  ; XREF OUT: 0xFFF64423:loc_FFF64423
  FFF64404  710404            add     #8+var_4, sp, r4
  FFF64407  EF61              mov.l   r6, r1
  FFF64409  EF72              mov.l   r7, r2
  FFF6440B  EF83              mov.l   r8, r3
  FFF6440D  05A9D1FF          bsr.a   sub_FFF615B6  ; XREF OUT: 0xFFF615B6:sub_FFF615B6
  FFF64411  754246            mov.l   #46h, r2 ; 'F'
  FFF64414  3903E4            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF64417  711500            add     #0, r1, r5
  FFF6441A  19                bne.s   loc_FFF64423  ; XREF OUT: 0xFFF64423:loc_FFF64423
  FFF6441B  06850801          cmp     8+var_4[sp].l, r8
  FFF6441F  14                beq.s   loc_FFF64423  ; XREF OUT: 0xFFF64423:loc_FFF64423
  FFF64420  FB56ED            mov.l   #-13h, r5
loc_FFF64423:
  ; XREF IN: 0xFFF64402(Code_Near_Jump), 0xFFF6441A(Code_Near_Jump), 0xFFF6441F(Code_Near_Jump)
  FFF64423  EF51              mov.l   r5, r1
  FFF64425  3F6805            rtsd    #14h, r6-r8
