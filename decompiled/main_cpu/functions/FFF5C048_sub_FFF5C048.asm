; ============================================================================
; Function: sub_FFF5C048
; Address:  0xFFF5C048 - 0xFFF5C062 (size=26 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5C524 (sub_FFF5C4C1) [Code_Near_Call]
;   <- 0xFFF5C5C1 (sub_FFF5C4C1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5649F (sub_FFF5649F) [Code_Near_Call]
; ============================================================================

sub_FFF5C048:
  ; XREF IN: 0xFFF5C524(Code_Near_Call), 0xFFF5C5C1(Code_Near_Call)
  FFF5C048  7100F0            add     #-10h, sp, sp
  FFF5C04B  C303              mov.b   r3, 10h+var_10[sp]
  FFF5C04D  3C0100            mov.b   #0, 10h+var_F[sp]
  FFF5C050  3C0201            mov.b   #1, 10h+var_E[sp]
  FFF5C053  3C0400            mov.b   #0, 10h+var_C[sp]
  FFF5C056  8202              mov.b   r2, 10h+var_8[sp]
  FFF5C058  A089              mov.l   r1, 10h+var_4[sp]
  FFF5C05A  EF01              mov.l   sp, r1
  FFF5C05C  0543A4FF          bsr.a   sub_FFF5649F  ; XREF OUT: 0xFFF5649F:sub_FFF5649F
  FFF5C060  6704              rtsd    #4
