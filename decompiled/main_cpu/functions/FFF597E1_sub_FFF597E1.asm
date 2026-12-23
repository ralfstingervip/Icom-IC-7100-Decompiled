; ============================================================================
; Function: sub_FFF597E1
; Address:  0xFFF597E1 - 0xFFF597FB (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59848 (sub_FFF59803) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
; ============================================================================

sub_FFF597E1:
  ; XREF IN: 0xFFF59848(Code_Near_Call)
  FFF597E1  7100EC            add     #-14h, sp, sp
  FFF597E4  C303              mov.b   r3, 14h+var_14[sp]
  FFF597E6  3C0100            mov.b   #0, 14h+var_13[sp]
  FFF597E9  3C0201            mov.b   #1, 14h+var_12[sp]
  FFF597EC  3C0400            mov.b   #0, 14h+var_10[sp]
  FFF597EF  9102              mov.w   r2, 14h+var_C[sp]
  FFF597F1  A089              mov.l   r1, 14h+var_8[sp]
  FFF597F3  EF01              mov.l   sp, r1
  FFF597F5  05736FFF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF597F9  6705              rtsd    #5
