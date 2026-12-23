; ============================================================================
; Function: sub_FFF5152F
; Address:  0xFFF5152F - 0xFFF5154E (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B9E6 (sub_FFF3B9E6) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF5152F:
  ; XREF IN: 0xFFF3B9E6(Code_Near_Jump)
  FFF5152F  FB529A22F5FF      mov.l   #sub_FFF5229A, r5  ; XREF OUT: 0xFFF5229A:sub_FFF5229A
  FFF51535  7EA5              push.l  r5
  FFF51537  6040              sub     #4, sp
  FFF51539  F80403            mov.b   #3, 4+var_4[sp]
  FFF5153C  FB329A0D0000      mov.l   #byte_D9A, r3  ; XREF OUT: 0x00000D9A:byte_D9A
  FFF51542  6684              mov.l   #8, r4
  FFF51544  6602              mov.l   #0, r2
  FFF51546  6671              mov.l   #7, r1
  FFF51548  05CF40FC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF5154C  6702              rtsd    #2
