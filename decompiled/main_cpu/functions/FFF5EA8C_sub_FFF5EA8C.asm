; ============================================================================
; Function: sub_FFF5EA8C
; Address:  0xFFF5EA8C - 0xFFF5EAF7 (size=107 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5EE27 (sub_FFF5ED70) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF5EA8C:
  ; XREF IN: 0xFFF5EE27(Code_Near_Call)
  FFF5EA8C  6E6D              pushm   r6-r13
  FFF5EA8E  7100E4            add     #-1Ch, sp, sp
  FFF5EA91  EF1A              mov.l   r1, r10
  FFF5EA93  6605              mov.l   #0, r5
  FFF5EA95  6241              add     #4, r1
  FFF5EA97  A109              mov.l   r1, 1Ch+var_8[sp]
  FFF5EA99  EF59              mov.l   r5, r9
  FFF5EA9B  EF2D              mov.l   r2, r13
  FFF5EA9D  2E53              bra.b   loc_FFF5EAF0  ; XREF OUT: 0xFFF5EAF0:loc_FFF5EAF0
loc_FFF5EA9F:
  ; XREF IN: 0xFFF5EAF2(Code_Near_Jump)
  FFF5EA9F  A90C              mov.l   1Ch+var_8[sp], r4
  FFF5EAA1  715C01            add     #1, r5, r12
  FFF5EAA4  4B94              add     r9, r4
  FFF5EAA6  EFC6              mov.l   r12, r6
  FFF5EAA8  EFC8              mov.l   r12, r8
  FFF5EAAA  A184              mov.l   r4, 1Ch+var_4[sp]
  FFF5EAAC  751614            mul     #14h, r6
  FFF5EAAF  FF2B9A            add     r9, r10, r11
  FFF5EAB2  2E35              bra.b   loc_FFF5EAE7  ; XREF OUT: 0xFFF5EAE7:loc_FFF5EAE7
loc_FFF5EAB4:
  ; XREF IN: 0xFFF5EAE9(Code_Near_Jump)
  FFF5EAB4  A90A              mov.l   1Ch+var_8[sp], r2
  FFF5EAB6  A981              mov.l   1Ch+var_4[sp], r1
  FFF5EAB8  4B62              add     r6, r2
  FFF5EABA  66F3              mov.l   #0Fh, r3
  FFF5EABC  053FCB01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5EAC0  6101              cmp     #0, r1
  FFF5EAC2  2B20              ble.b   loc_FFF5EAE2  ; XREF OUT: 0xFFF5EAE2:loc_FFF5EAE2
  FFF5EAC4  EFB2              mov.l   r11, r2
  FFF5EAC6  EF01              mov.l   sp, r1
  FFF5EAC8  754314            mov.l   #14h, r3
  FFF5EACB  7F8F              smovf
  FFF5EACD  FF27A6            add     r10, r6, r7
  FFF5EAD0  EF72              mov.l   r7, r2
  FFF5EAD2  EFB1              mov.l   r11, r1
  FFF5EAD4  754314            mov.l   #14h, r3
  FFF5EAD7  7F8F              smovf
  FFF5EAD9  EF02              mov.l   sp, r2
  FFF5EADB  EF71              mov.l   r7, r1
  FFF5EADD  754314            mov.l   #14h, r3
  FFF5EAE0  7F8F              smovf
loc_FFF5EAE2:
  ; XREF IN: 0xFFF5EAC2(Code_Near_Jump)
  FFF5EAE2  6218              add     #1, r8
  FFF5EAE4  716614            add     #14h, r6, r6
loc_FFF5EAE7:
  ; XREF IN: 0xFFF5EAB2(Code_Near_Jump)
  FFF5EAE7  47D8              cmp     r13, r8
  FFF5EAE9  29CB              blt.b   loc_FFF5EAB4  ; XREF OUT: 0xFFF5EAB4:loc_FFF5EAB4
  FFF5EAEB  EFC5              mov.l   r12, r5
  FFF5EAED  719914            add     #14h, r9, r9
loc_FFF5EAF0:
  ; XREF IN: 0xFFF5EA9D(Code_Near_Jump)
  FFF5EAF0  47D5              cmp     r13, r5
  FFF5EAF2  29AD              blt.b   loc_FFF5EA9F  ; XREF OUT: 0xFFF5EA9F:loc_FFF5EA9F
  FFF5EAF4  3F6D0F            rtsd    #3Ch, r6-r13
