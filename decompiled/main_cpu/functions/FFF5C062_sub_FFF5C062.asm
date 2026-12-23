; ============================================================================
; Function: sub_FFF5C062
; Address:  0xFFF5C062 - 0xFFF5C07A (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5BCF2 (sub_FFF5BCDC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5649F (sub_FFF5649F) [Code_Near_Call]
; ============================================================================

sub_FFF5C062:
  ; XREF IN: 0xFFF5BCF2(Code_Near_Call)
  FFF5C062  7100F0            add     #-10h, sp, sp
  FFF5C065  6605              mov.l   #0, r5
  FFF5C067  C302              mov.b   r2, 10h+var_10[sp]
  FFF5C069  800D              mov.b   r5, 10h+var_F[sp]
  FFF5C06B  8085              mov.b   r5, 10h+var_E[sp]
  FFF5C06D  3C0402            mov.b   #2, 10h+var_C[sp]
  FFF5C070  A089              mov.l   r1, 10h+var_4[sp]
  FFF5C072  EF01              mov.l   sp, r1
  FFF5C074  052BA4FF          bsr.a   sub_FFF5649F  ; XREF OUT: 0xFFF5649F:sub_FFF5649F
  FFF5C078  6704              rtsd    #4
