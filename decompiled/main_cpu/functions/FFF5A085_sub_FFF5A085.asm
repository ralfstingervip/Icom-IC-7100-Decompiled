; ============================================================================
; Function: sub_FFF5A085
; Address:  0xFFF5A085 - 0xFFF5A09C (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59AC6 (sub_FFF59AB8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EEE5 (sub_FFF4EEE5) [Code_Near_Call]
; ============================================================================

sub_FFF5A085:
  ; XREF IN: 0xFFF59AC6(Code_Near_Call)
  FFF5A085  60C0              sub     #0Ch, sp
  FFF5A087  C302              mov.b   r2, 0Ch+var_C[sp]
  FFF5A089  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF5A08C  3D0108            mov.w   #8, 0Ch+var_A[sp]
  FFF5A08F  3C0400            mov.b   #0, 0Ch+var_8[sp]
  FFF5A092  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF5A094  EF01              mov.l   sp, r1
  FFF5A096  054F4EFF          bsr.a   sub_FFF4EEE5  ; XREF OUT: 0xFFF4EEE5:sub_FFF4EEE5
  FFF5A09A  6703              rtsd    #3
