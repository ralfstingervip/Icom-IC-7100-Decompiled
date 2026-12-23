; ============================================================================
; Function: sub_FFF5C07A
; Address:  0xFFF5C07A - 0xFFF5C092 (size=24 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5B569 (sub_FFF5B4AB) [Code_Near_Jump]
;   <- 0xFFF5B621 (sub_FFF5B56C) [Code_Near_Jump]
;   <- 0xFFF5B70C (sub_FFF5B651) [Code_Near_Call]
;   <- 0xFFF5B74C (sub_FFF5B712) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF5649F (sub_FFF5649F) [Code_Near_Call]
; ============================================================================

sub_FFF5C07A:
  ; XREF IN: 0xFFF5B569(Code_Near_Jump), 0xFFF5B621(Code_Near_Jump), 0xFFF5B70C(Code_Near_Call), 0xFFF5B74C(Code_Near_Jump)
  FFF5C07A  7100F0            add     #-10h, sp, sp
  FFF5C07D  C302              mov.b   r2, 10h+var_10[sp]
  FFF5C07F  3C0100            mov.b   #0, 10h+var_F[sp]
  FFF5C082  3C0201            mov.b   #1, 10h+var_E[sp]
  FFF5C085  3C0402            mov.b   #2, 10h+var_C[sp]
  FFF5C088  A089              mov.l   r1, 10h+var_4[sp]
  FFF5C08A  EF01              mov.l   sp, r1
  FFF5C08C  0513A4FF          bsr.a   sub_FFF5649F  ; XREF OUT: 0xFFF5649F:sub_FFF5649F
  FFF5C090  6704              rtsd    #4
