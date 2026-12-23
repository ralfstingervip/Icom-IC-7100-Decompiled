; ============================================================================
; Function: sub_FFF1AB9A
; Address:  0xFFF1AB9A - 0xFFF1ABDB (size=65 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF183A5 (sub_FFF18384) [Code_Near_Jump]
;   <- 0xFFF18430 (sub_FFF18420) [Code_Near_Call]
;   <- 0xFFF185F6 (sub_FFF185E6) [Code_Near_Call]
;   <- 0xFFF19180 (sub_FFF190F0) [Code_Near_Call]
;   <- 0xFFF197AA (sub_FFF197B1) [Code_Near_Call]
;   <- 0xFFF197D7 (sub_FFF197DE) [Code_Near_Call]
;   <- 0xFFF34F56 (sub_FFF34F20) [Code_Near_Call]
;   <- 0xFFF3505D (sub_FFF35000) [Code_Near_Call]
;   <- 0xFFF350FB (sub_FFF35127) [Code_Near_Call]
;   <- 0xFFF351F9 (sub_FFF351D8) [Code_Near_Call]
;   <- 0xFFF35265 (sub_FFF351D8) [Code_Near_Call]
;   <- 0xFFF352C4 (sub_FFF351D8) [Code_Near_Call]
;   <- 0xFFF35576 (sub_FFF35534) [Code_Near_Jump]
;   <- 0xFFF355B7 (sub_FFF3557A) [Code_Near_Call]
;   <- 0xFFF35606 (sub_FFF355BD) [Code_Near_Jump]
;   <- 0xFFF35638 (sub_FFF3560A) [Code_Near_Jump]
;   <- 0xFFF3564D (sub_FFF3563C) [Code_Near_Jump]
;   <- 0xFFF35662 (sub_FFF35651) [Code_Near_Jump]
;   <- 0xFFF35677 (sub_FFF35666) [Code_Near_Jump]
;   <- 0xFFF35872 (sub_FFF35855) [Code_Near_Call]
;   <- 0xFFF35960 (sub_FFF35924) [Code_Near_Call]
; ============================================================================

sub_FFF1AB9A:
  ; XREF IN: 0xFFF183A5(Code_Near_Jump), 0xFFF18430(Code_Near_Call), 0xFFF185F6(Code_Near_Call), 0xFFF19180(Code_Near_Call), 0xFFF197AA(Code_Near_Call), 0xFFF197D7(Code_Near_Call), 0xFFF34F56(Code_Near_Call), 0xFFF3505D(Code_Near_Call), ... (+13)
  FFF1AB9A  7EA6              push.l  r6
  FFF1AB9C  6014              sub     #1, r4
  FFF1AB9E  EF26              mov.l   r2, r6
  FFF1ABA0  EF42              mov.l   r4, r2
  FFF1ABA2  EF3F              mov.l   r3, r15
  FFF1ABA4  5F13              movu.w  r1, r3
loc_FFF1ABA6:
  ; XREF IN: 0xFFF1ABB1(Code_Near_Jump)
  FFF1ABA6  06C463            cmp     [r6].uw, r3
  FFF1ABA9  290A              blt.b   loc_FFF1ABB3  ; XREF OUT: 0xFFF1ABB3:loc_FFF1ABB3
  FFF1ABAB  6226              add     #2, r6
  FFF1ABAD  622F              add     #2, r15
  FFF1ABAF  6012              sub     #1, r2
  FFF1ABB1  21F5              bne.b   loc_FFF1ABA6  ; XREF OUT: 0xFFF1ABA6:loc_FFF1ABA6
loc_FFF1ABB3:
  ; XREF IN: 0xFFF1ABA9(Code_Near_Jump)
  FFF1ABB3  5CF5              movu.w  [r15], r5
  FFF1ABB5  5B44              movu.b  r4, r4
  FFF1ABB7  EF51              mov.l   r5, r1
  FFF1ABB9  4742              cmp     r4, r2
  FFF1ABBB  201B              beq.b   loc_FFF1ABD6  ; XREF OUT: 0xFFF1ABD6:loc_FFF1ABD6
  FFF1ABBD  7164FE            add     #-2, r6, r4
  FFF1ABC0  FD3DF2            movu.w  [-r15], r2
  FFF1ABC3  5C41              movu.w  [r4], r1
  FFF1ABC5  FF0425            sub     r2, r5, r4
  FFF1ABC8  5C65              movu.w  [r6], r5
  FFF1ABCA  4313              sub     r1, r3
  FFF1ABCC  4F34              mul     r3, r4
  FFF1ABCE  4315              sub     r1, r5
  FFF1ABD0  FC2754            divu    r5, r4
  FFF1ABD3  FF2142            add     r4, r2, r1
loc_FFF1ABD6:
  ; XREF IN: 0xFFF1ABBB(Code_Near_Jump)
  FFF1ABD6  5F11              movu.w  r1, r1
  FFF1ABD8  3F6601            rtsd    #4, r6-r6
