; ============================================================================
; Function: sub_FFF5D14A
; Address:  0xFFF5D14A - 0xFFF5D17C (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F725 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF61566 (sub_FFF61566) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF6158E (sub_FFF6158E) [Code_Near_Call]
; ============================================================================

sub_FFF5D14A:
  ; XREF IN: 0xFFF5F725(Code_Near_Call)
  FFF5D14A  7EA6              push.l  r6
  FFF5D14C  7100C4            add     #-3Ch, sp, sp
  FFF5D14F  EF16              mov.l   r1, r6
  FFF5D151  EF01              mov.l   sp, r1
  FFF5D153  39A7FC            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5D156  EF04              mov.l   sp, r4
  FFF5D158  710338            add     #3Ch+var_4, sp, r3
  FFF5D15B  6602              mov.l   #0, r2
  FFF5D15D  EF61              mov.l   r6, r1
  FFF5D15F  390744            bsr.w   sub_FFF61566  ; XREF OUT: 0xFFF61566:sub_FFF61566
  FFF5D162  754246            mov.l   #46h, r2 ; 'F'
  FFF5D165  39F9FD            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5D168  6101              cmp     #0, r1
  FFF5D16A  210F              bne.b   loc_FFF5D179  ; XREF OUT: 0xFFF5D179:loc_FFF5D179
  FFF5D16C  AB81              mov.l   3Ch+var_4[sp], r1
  FFF5D16E  6602              mov.l   #0, r2
  FFF5D170  391E44            bsr.w   sub_FFF6158E  ; XREF OUT: 0xFFF6158E:sub_FFF6158E
  FFF5D173  754246            mov.l   #46h, r2 ; 'F'
  FFF5D176  39E8FD            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
loc_FFF5D179:
  ; XREF IN: 0xFFF5D16A(Code_Near_Jump)
  FFF5D179  3F6610            rtsd    #40h, r6-r6
