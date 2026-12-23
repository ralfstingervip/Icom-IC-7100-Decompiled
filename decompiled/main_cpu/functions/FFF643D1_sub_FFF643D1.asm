; ============================================================================
; Function: sub_FFF643D1
; Address:  0xFFF643D1 - 0xFFF643E3 (size=18 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF63B16 (sub_FFF63AAA) [Code_Near_Call]
;   <- 0xFFF6410F (sub_FFF6408C) [Code_Near_Call]
;   <- 0xFFF64318 (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF64844 (sub_FFF647EA) [Code_Near_Call]
;   <- 0xFFF648B0 (sub_FFF648A2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF61606 (sub_FFF61606) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
; ============================================================================

sub_FFF643D1:
  ; XREF IN: 0xFFF63B16(Code_Near_Call), 0xFFF6410F(Code_Near_Call), 0xFFF64318(Code_Near_Call), 0xFFF64844(Code_Near_Call), 0xFFF648B0(Code_Near_Call)
  FFF643D1  6040              sub     #4, sp
  FFF643D3  EF04              mov.l   sp, r4
  FFF643D5  6603              mov.l   #0, r3
  FFF643D7  052FD2FF          bsr.a   sub_FFF61606  ; XREF OUT: 0xFFF61606:sub_FFF61606
  FFF643DB  754246            mov.l   #46h, r2 ; 'F'
  FFF643DE  3939E4            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF643E1  6701              rtsd    #1
