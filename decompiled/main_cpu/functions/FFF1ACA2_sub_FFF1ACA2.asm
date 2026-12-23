; ============================================================================
; Function: sub_FFF1ACA2
; Address:  0xFFF1ACA2 - 0xFFF1ACD2 (size=48 bytes, chunks=1)
; ============================================================================

sub_FFF1ACA2:
  FFF1ACA2  6E67              pushm   r6-r7
  FFF1ACA4  EF2F              mov.l   r2, r15
  FFF1ACA6  6602              mov.l   #0, r2
  FFF1ACA8  EF47              mov.l   r4, r7
  FFF1ACAA  6616              mov.l   #1, r6
  FFF1ACAC  5B33              movu.b  r3, r3
loc_FFF1ACAE:
  ; XREF IN: 0xFFF1ACCB(Code_Near_Jump)
  FFF1ACAE  FD38F4            movu.b  [r15+], r4
  FFF1ACB1  5B11              movu.b  r1, r1
  FFF1ACB3  4741              cmp     r4, r1
  FFF1ACB5  2A0C              bgt.b   loc_FFF1ACC1  ; XREF OUT: 0xFFF1ACC1:loc_FFF1ACC1
  FFF1ACB7  A88D              mov.l   arg_0[sp], r5
  FFF1ACB9  C372              mov.b   r2, [r7]
  FFF1ACBB  C351              mov.b   r1, [r5]
  FFF1ACBD  6606              mov.l   #0, r6
  FFF1ACBF  2E0E              bra.b   loc_FFF1ACCD  ; XREF OUT: 0xFFF1ACCD:loc_FFF1ACCD
loc_FFF1ACC1:
  ; XREF IN: 0xFFF1ACB5(Code_Near_Jump)
  FFF1ACC1  6212              add     #1, r2
  FFF1ACC3  6214              add     #1, r4
  FFF1ACC5  5B22              movu.b  r2, r2
  FFF1ACC7  4341              sub     r4, r1
  FFF1ACC9  4732              cmp     r3, r2
  FFF1ACCB  2BE3              ble.b   loc_FFF1ACAE  ; XREF OUT: 0xFFF1ACAE:loc_FFF1ACAE
loc_FFF1ACCD:
  ; XREF IN: 0xFFF1ACBF(Code_Near_Jump)
  FFF1ACCD  EF61              mov.l   r6, r1
  FFF1ACCF  3F6702            rtsd    #8, r6-r7
