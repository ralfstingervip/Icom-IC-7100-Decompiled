; ============================================================================
; Function: sub_FFF6DDA4
; Address:  0xFFF6DDA4 - 0xFFF6DDD7 (size=51 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF6D663 (sub_FFF6D59D) [Code_Near_Call]
;   <- 0xFFF6D6A5 (sub_FFF6D59D) [Code_Near_Call]
;   <- 0xFFF6E9D2 (sub_FFF6E90C) [Code_Near_Call]
;   <- 0xFFF6EA14 (sub_FFF6E90C) [Code_Near_Call]
;   <- 0xFFF6FB48 (sub_FFF6F9FF) [Code_Near_Call]
;   <- 0xFFF6FBB9 (sub_FFF6FB92) [Code_Near_Call]
;   <- 0xFFF6FBF7 (sub_FFF6FB92) [Code_Near_Call]
;   <- 0xFFF6FCB7 (sub_FFF6FC00) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6DE67 (sub_FFF6DE67) [Code_Near_Call]
;   -> 0xFFF6DE71 (sub_FFF6DE71) [Code_Near_Call]
; ============================================================================

sub_FFF6DDA4:
  ; XREF IN: 0xFFF6D663(Code_Near_Call), 0xFFF6D6A5(Code_Near_Call), 0xFFF6E9D2(Code_Near_Call), 0xFFF6EA14(Code_Near_Call), 0xFFF6FB48(Code_Near_Call), 0xFFF6FBB9(Code_Near_Call), 0xFFF6FBF7(Code_Near_Call), 0xFFF6FCB7(Code_Near_Call)
  FFF6DDA4  6E68              pushm   r6-r8
  FFF6DDA6  EF46              mov.l   r4, r6
  FFF6DDA8  EF38              mov.l   r3, r8
  FFF6DDAA  EF43              mov.l   r4, r3
  FFF6DDAC  A904              mov.l   arg_0[sp], r4
  FFF6DDAE  EF17              mov.l   r1, r7
  FFF6DDB0  39B700            bsr.w   sub_FFF6DE67  ; XREF OUT: 0xFFF6DE67:sub_FFF6DE67
  FFF6DDB3  711500            add     #0, r1, r5
  FFF6DDB6  211C              bne.b   loc_FFF6DDD2  ; XREF OUT: 0xFFF6DDD2:loc_FFF6DDD2
  FFF6DDB8  A904              mov.l   arg_0[sp], r4
  FFF6DDBA  EC82              mov.l   [r8], r2
  FFF6DDBC  068446            cmp     [r4].l, r6
  FFF6DDBF  200F              beq.b   loc_FFF6DDCE  ; XREF OUT: 0xFFF6DDCE:loc_FFF6DDCE
  FFF6DDC1  EF71              mov.l   r7, r1
  FFF6DDC3  39AE00            bsr.w   sub_FFF6DE71  ; XREF OUT: 0xFFF6DE71:sub_FFF6DE71
  FFF6DDC6  711500            add     #0, r1, r5
  FFF6DDC9  19                bne.s   loc_FFF6DDD2  ; XREF OUT: 0xFFF6DDD2:loc_FFF6DDD2
  FFF6DDCA  FB56F9            mov.l   #-7, r5
  FFF6DDCD  0D                bra.s   loc_FFF6DDD2  ; XREF OUT: 0xFFF6DDD2:loc_FFF6DDD2
loc_FFF6DDCE:
  ; XREF IN: 0xFFF6DDBF(Code_Near_Jump)
  FFF6DDCE  4B62              add     r6, r2
  FFF6DDD0  E382              mov.l   r2, [r8]
loc_FFF6DDD2:
  ; XREF IN: 0xFFF6DDB6(Code_Near_Jump), 0xFFF6DDC9(Code_Near_Jump), 0xFFF6DDCD(Code_Near_Jump)
  FFF6DDD2  EF51              mov.l   r5, r1
  FFF6DDD4  3F6803            rtsd    #0Ch, r6-r8
