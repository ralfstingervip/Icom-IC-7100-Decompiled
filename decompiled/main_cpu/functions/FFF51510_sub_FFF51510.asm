; ============================================================================
; Function: sub_FFF51510
; Address:  0xFFF51510 - 0xFFF5152F (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B9E2 (sub_FFF3B9E2) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF51510:
  ; XREF IN: 0xFFF3B9E2(Code_Near_Jump)
  FFF51510  FB525322F5FF      mov.l   #sub_FFF52253, r5  ; XREF OUT: 0xFFF52253:sub_FFF52253
  FFF51516  7EA5              push.l  r5
  FFF51518  6040              sub     #4, sp
  FFF5151A  F80403            mov.b   #3, 4+var_4[sp]
  FFF5151D  FB32920D0000      mov.l   #byte_D92, r3  ; XREF OUT: 0x00000D92:byte_D92
  FFF51523  6684              mov.l   #8, r4
  FFF51525  6602              mov.l   #0, r2
  FFF51527  6661              mov.l   #6, r1
  FFF51529  05EE40FC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF5152D  6702              rtsd    #2
