; ============================================================================
; Function: sub_FFF643B8
; Address:  0xFFF643B8 - 0xFFF643D1 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64912 (sub_FFF648E4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF615B6 (sub_FFF615B6) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
; ============================================================================

sub_FFF643B8:
  ; XREF IN: 0xFFF64912(Code_Near_Call)
  FFF643B8  7EA6              push.l  r6
  FFF643BA  6040              sub     #4, sp
  FFF643BC  EF36              mov.l   r3, r6
  FFF643BE  EC33              mov.l   [r3], r3
  FFF643C0  EF04              mov.l   sp, r4
  FFF643C2  05F4D1FF          bsr.a   sub_FFF615B6  ; XREF OUT: 0xFFF615B6:sub_FFF615B6
  FFF643C6  754246            mov.l   #46h, r2 ; 'F'
  FFF643C9  394EE4            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF643CC  E006              mov.l   4+var_4[sp], [r6]
  FFF643CE  3F6602            rtsd    #8, r6-r6
