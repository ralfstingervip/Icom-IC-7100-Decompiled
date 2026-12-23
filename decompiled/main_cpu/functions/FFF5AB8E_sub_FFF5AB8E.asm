; ============================================================================
; Function: sub_FFF5AB8E
; Address:  0xFFF5AB8E - 0xFFF5ABAC (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5A904 (sub_FFF5A8AD) [Code_Near_Call]
;   <- 0xFFF5A941 (sub_FFF5A8AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F197 (sub_FFF4F197) [Code_Near_Call]
; ============================================================================

sub_FFF5AB8E:
  ; XREF IN: 0xFFF5A904(Code_Near_Call), 0xFFF5A941(Code_Near_Call)
  FFF5AB8E  60C0              sub     #0Ch, sp
  FFF5AB90  5B33              movu.b  r3, r3
  FFF5AB92  C304              mov.b   r4, 0Ch+var_C[sp]
  FFF5AB94  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF5AB97  3D0101            mov.w   #1, 0Ch+var_A[sp]
  FFF5AB9A  6103              cmp     #0, r3
  FFF5AB9C  1C                bne.s   loc_FFF5ABA0  ; XREF OUT: 0xFFF5ABA0:loc_FFF5ABA0
  FFF5AB9D  3C0300            mov.b   #0, 0Ch+var_9[sp]
loc_FFF5ABA0:
  ; XREF IN: 0xFFF5AB9C(Code_Near_Jump)
  FFF5ABA0  8102              mov.b   r2, 0Ch+var_8[sp]
  FFF5ABA2  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF5ABA4  EF01              mov.l   sp, r1
  FFF5ABA6  05F145FF          bsr.a   sub_FFF4F197  ; XREF OUT: 0xFFF4F197:sub_FFF4F197
  FFF5ABAA  6703              rtsd    #3
