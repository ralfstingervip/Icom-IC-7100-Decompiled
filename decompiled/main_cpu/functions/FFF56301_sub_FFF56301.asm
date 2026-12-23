; ============================================================================
; Function: sub_FFF56301
; Address:  0xFFF56301 - 0xFFF56322 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5632B (sub_FFF56322) [Code_Near_Jump]
; ============================================================================

sub_FFF56301:
  ; XREF IN: 0xFFF5632B(Code_Near_Jump)
  FFF56301  6040              sub     #4, sp
  FFF56303  5B33              movu.b  r3, r3
  FFF56305  6103              cmp     #0, r3
  FFF56307  11                beq.s   loc_FFF56310  ; XREF OUT: 0xFFF56310:loc_FFF56310
  FFF56308  F8122D2D2D2D      mov.l   #2D2D2D2Dh, [r1]
  FFF5630E  6701              rtsd    #1
loc_FFF56310:
  ; XREF IN: 0xFFF56307(Code_Near_Jump)
  FFF56310  E020              mov.l   [r2], 4+var_4[sp]
  FFF56312  C001              mov.b   4+var_4[sp], [r1]
  FFF56314  C5010101          mov.b   4+var_3[sp], 1[r1]
  FFF56318  C5010202          mov.b   4+var_2[sp], 2[r1]
  FFF5631C  C5010303          mov.b   4+var_1[sp], 3[r1]
  FFF56320  6701              rtsd    #1
