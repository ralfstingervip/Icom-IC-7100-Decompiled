; ============================================================================
; Function: sub_FFF514F1
; Address:  0xFFF514F1 - 0xFFF51510 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B9DE (sub_FFF3B9DE) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF514F1:
  ; XREF IN: 0xFFF3B9DE(Code_Near_Jump)
  FFF514F1  FB523B22F5FF      mov.l   #sub_FFF5223B, r5  ; XREF OUT: 0xFFF5223B:sub_FFF5223B
  FFF514F7  7EA5              push.l  r5
  FFF514F9  6040              sub     #4, sp
  FFF514FB  F80400            mov.b   #0, 4+var_4[sp]
  FFF514FE  FB328A0D0000      mov.l   #byte_D8A, r3  ; XREF OUT: 0x00000D8A:byte_D8A
  FFF51504  6684              mov.l   #8, r4
  FFF51506  6602              mov.l   #0, r2
  FFF51508  6651              mov.l   #5, r1
  FFF5150A  050D41FC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF5150E  6702              rtsd    #2
