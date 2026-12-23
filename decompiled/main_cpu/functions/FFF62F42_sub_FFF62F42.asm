; ============================================================================
; Function: sub_FFF62F42
; Address:  0xFFF62F42 - 0xFFF62F5B (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF63AF4 (sub_FFF63AAA) [Code_Near_Call]
;   <- 0xFFF640D7 (sub_FFF6408C) [Code_Near_Call]
;   <- 0xFFF642FA (sub_FFF641EA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF615DE (sub_FFF615DE) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
; ============================================================================

sub_FFF62F42:
  ; XREF IN: 0xFFF63AF4(Code_Near_Call), 0xFFF640D7(Code_Near_Call), 0xFFF642FA(Code_Near_Call)
  FFF62F42  7EA6              push.l  r6
  FFF62F44  6040              sub     #4, sp
  FFF62F46  EF36              mov.l   r3, r6
  FFF62F48  EC33              mov.l   [r3], r3
  FFF62F4A  EF04              mov.l   sp, r4
  FFF62F4C  0592E6FF          bsr.a   sub_FFF615DE  ; XREF OUT: 0xFFF615DE:sub_FFF615DE
  FFF62F50  754246            mov.l   #46h, r2 ; 'F'
  FFF62F53  39C4F8            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF62F56  E006              mov.l   4+var_4[sp], [r6]
  FFF62F58  3F6602            rtsd    #8, r6-r6
