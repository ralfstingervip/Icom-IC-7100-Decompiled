; ============================================================================
; Function: sub_FFF1B3FF
; Address:  0xFFF1B3FF - 0xFFF1B42F (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0377F (sub_FFF03751) [Code_Near_Call]
; ============================================================================

sub_FFF1B3FF:
  ; XREF IN: 0xFFF0377F(Code_Near_Call)
  FFF1B3FF  6E67              pushm   r6-r7
  FFF1B401  EF2F              mov.l   r2, r15
  FFF1B403  6602              mov.l   #0, r2
  FFF1B405  EF47              mov.l   r4, r7
  FFF1B407  6616              mov.l   #1, r6
  FFF1B409  5B33              movu.b  r3, r3
loc_FFF1B40B:
  ; XREF IN: 0xFFF1B428(Code_Near_Jump)
  FFF1B40B  FD39F4            movu.w  [r15+], r4
  FFF1B40E  5F11              movu.w  r1, r1
  FFF1B410  4741              cmp     r4, r1
  FFF1B412  2A0C              bgt.b   loc_FFF1B41E  ; XREF OUT: 0xFFF1B41E:loc_FFF1B41E
  FFF1B414  A88D              mov.l   arg_0[sp], r5
  FFF1B416  C372              mov.b   r2, [r7]
  FFF1B418  D351              mov.w   r1, [r5]
  FFF1B41A  6606              mov.l   #0, r6
  FFF1B41C  2E0E              bra.b   loc_FFF1B42A  ; XREF OUT: 0xFFF1B42A:loc_FFF1B42A
loc_FFF1B41E:
  ; XREF IN: 0xFFF1B412(Code_Near_Jump)
  FFF1B41E  6212              add     #1, r2
  FFF1B420  6214              add     #1, r4
  FFF1B422  5B22              movu.b  r2, r2
  FFF1B424  4341              sub     r4, r1
  FFF1B426  4732              cmp     r3, r2
  FFF1B428  2BE3              ble.b   loc_FFF1B40B  ; XREF OUT: 0xFFF1B40B:loc_FFF1B40B
loc_FFF1B42A:
  ; XREF IN: 0xFFF1B41C(Code_Near_Jump)
  FFF1B42A  EF61              mov.l   r6, r1
  FFF1B42C  3F6702            rtsd    #8, r6-r7
