; ============================================================================
; Function: sub_FFF5ABAC
; Address:  0xFFF5ABAC - 0xFFF5ABCC (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5AA78 (sub_FFF5AA23) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F197 (sub_FFF4F197) [Code_Near_Call]
; ============================================================================

sub_FFF5ABAC:
  ; XREF IN: 0xFFF5AA78(Code_Near_Call)
  FFF5ABAC  60C0              sub     #0Ch, sp
  FFF5ABAE  5B33              movu.b  r3, r3
  FFF5ABB0  C304              mov.b   r4, 0Ch+var_C[sp]
  FFF5ABB2  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF5ABB5  F909010101        mov.w   #101h, 0Ch+var_A[sp]
  FFF5ABBA  6103              cmp     #0, r3
  FFF5ABBC  1C                bne.s   loc_FFF5ABC0  ; XREF OUT: 0xFFF5ABC0:loc_FFF5ABC0
  FFF5ABBD  3C0300            mov.b   #0, 0Ch+var_9[sp]
loc_FFF5ABC0:
  ; XREF IN: 0xFFF5ABBC(Code_Near_Jump)
  FFF5ABC0  8102              mov.b   r2, 0Ch+var_8[sp]
  FFF5ABC2  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF5ABC4  EF01              mov.l   sp, r1
  FFF5ABC6  05D145FF          bsr.a   sub_FFF4F197  ; XREF OUT: 0xFFF4F197:sub_FFF4F197
  FFF5ABCA  6703              rtsd    #3
