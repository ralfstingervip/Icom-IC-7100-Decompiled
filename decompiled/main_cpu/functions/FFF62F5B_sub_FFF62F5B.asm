; ============================================================================
; Function: sub_FFF62F5B
; Address:  0xFFF62F5B - 0xFFF62F91 (size=54 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF63B5F (sub_FFF63AAA) [Code_Near_Call]
;   <- 0xFFF63B85 (sub_FFF63AAA) [Code_Near_Call]
;   <- 0xFFF64350 (sub_FFF641EA) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF61606 (sub_FFF61606) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
;   -> 0xFFF615DE (sub_FFF615DE) [Code_Near_Call]
; ============================================================================

sub_FFF62F5B:
  ; XREF IN: 0xFFF63B5F(Code_Near_Call), 0xFFF63B85(Code_Near_Call), 0xFFF64350(Code_Near_Call)
  FFF62F5B  6E68              pushm   r6-r8
  FFF62F5D  6080              sub     #8, sp
  FFF62F5F  EF35              mov.l   r3, r5
  FFF62F61  EF47              mov.l   r4, r7
  FFF62F63  EF28              mov.l   r2, r8
  FFF62F65  EF04              mov.l   sp, r4
  FFF62F67  6603              mov.l   #0, r3
  FFF62F69  EF52              mov.l   r5, r2
  FFF62F6B  EF16              mov.l   r1, r6
  FFF62F6D  0599E6FF          bsr.a   sub_FFF61606  ; XREF OUT: 0xFFF61606:sub_FFF61606
  FFF62F71  754246            mov.l   #46h, r2 ; 'F'
  FFF62F74  39A3F8            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF62F77  6101              cmp     #0, r1
  FFF62F79  2115              bne.b   loc_FFF62F8E  ; XREF OUT: 0xFFF62F8E:loc_FFF62F8E
  FFF62F7B  710404            add     #8+var_4, sp, r4
  FFF62F7E  EF61              mov.l   r6, r1
  FFF62F80  EF82              mov.l   r8, r2
  FFF62F82  EF73              mov.l   r7, r3
  FFF62F84  055AE6FF          bsr.a   sub_FFF615DE  ; XREF OUT: 0xFFF615DE:sub_FFF615DE
  FFF62F88  754246            mov.l   #46h, r2 ; 'F'
  FFF62F8B  398CF8            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
loc_FFF62F8E:
  ; XREF IN: 0xFFF62F79(Code_Near_Jump)
  FFF62F8E  3F6805            rtsd    #14h, r6-r8
