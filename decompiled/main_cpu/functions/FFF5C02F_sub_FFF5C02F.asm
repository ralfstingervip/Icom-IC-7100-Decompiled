; ============================================================================
; Function: sub_FFF5C02F
; Address:  0xFFF5C02F - 0xFFF5C048 (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5BC01 (sub_FFF5BBD1) [Code_Near_Call]
;   <- 0xFFF5BE0B (sub_FFF5BCDC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5649F (sub_FFF5649F) [Code_Near_Call]
; ============================================================================

sub_FFF5C02F:
  ; XREF IN: 0xFFF5BC01(Code_Near_Call), 0xFFF5BE0B(Code_Near_Call)
  FFF5C02F  7100F0            add     #-10h, sp, sp
  FFF5C032  6605              mov.l   #0, r5
  FFF5C034  C303              mov.b   r3, 10h+var_10[sp]
  FFF5C036  800D              mov.b   r5, 10h+var_F[sp]
  FFF5C038  8085              mov.b   r5, 10h+var_E[sp]
  FFF5C03A  8105              mov.b   r5, 10h+var_C[sp]
  FFF5C03C  8202              mov.b   r2, 10h+var_8[sp]
  FFF5C03E  A089              mov.l   r1, 10h+var_4[sp]
  FFF5C040  EF01              mov.l   sp, r1
  FFF5C042  055DA4FF          bsr.a   sub_FFF5649F  ; XREF OUT: 0xFFF5649F:sub_FFF5649F
  FFF5C046  6704              rtsd    #4
