; ============================================================================
; Function: sub_FFF5CFEE
; Address:  0xFFF5CFEE - 0xFFF5D03E (size=80 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5D574 (sub_FFF5D47F) [Code_Near_Call]
;   <- 0xFFF5D5A7 (sub_FFF5D47F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7AB17 (sub_FFF7AB17) [Code_Near_Call]
; ============================================================================

sub_FFF5CFEE:
  ; XREF IN: 0xFFF5D574(Code_Near_Call), 0xFFF5D5A7(Code_Near_Call)
  FFF5CFEE  6E67              pushm   r6-r7
  FFF5CFF0  6080              sub     #8, sp
  FFF5CFF2  EF27              mov.l   r2, r7
  FFF5CFF4  A8A2              mov.l   8[r2], r2
  FFF5CFF6  754314            mov.l   #14h, r3
  FFF5CFF9  EF16              mov.l   r1, r6
  FFF5CFFB  7F8F              smovf
  FFF5CFFD  EF02              mov.l   sp, r2
  FFF5CFFF  99F5              mov.w   0Ch[r7], r5
  FFF5D001  8565              mov.b   r5, 14h[r6]
  FFF5D003  AA7D              mov.l   24h[r7], r5
  FFF5D005  856D              mov.b   r5, 15h[r6]
  FFF5D007  A9F1              mov.l   18h[r7], r1
  FFF5D009  050EDB01          bsr.a   sub_FFF7AB17  ; XREF OUT: 0xFFF7AB17:sub_FFF7AB17
  FFF5D00D  C40616            mov.b   8+var_8[sp], 16h[r6]
  FFF5D010  C5060117          mov.b   8+var_7[sp], 17h[r6]
  FFF5D014  C5060218          mov.b   8+var_6[sp], 18h[r6]
  FFF5D018  C506031A          mov.b   8+var_5[sp], 1Ah[r6]
  FFF5D01C  C506041B          mov.b   8+var_4[sp], 1Bh[r6]
  FFF5D020  C5060519          mov.b   8+var_3[sp], 19h[r6]
  FFF5D024  988B              mov.w   8+var_2[sp], r3
  FFF5D026  EF35              mov.l   r3, r5
  FFF5D028  FD748564          div     #64h, r5 ; 'd'
  FFF5D02C  751564            mul     #64h, r5 ; 'd'
  FFF5D02F  4353              sub     r5, r3
  FFF5D031  8763              mov.b   r3, 1Ch[r6]
  FFF5D033  988C              mov.w   8+var_2[sp], r4
  FFF5D035  FD748464          div     #64h, r4 ; 'd'
  FFF5D039  876C              mov.b   r4, 1Dh[r6]
  FFF5D03B  3F6704            rtsd    #10h, r6-r7
