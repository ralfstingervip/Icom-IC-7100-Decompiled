; ============================================================================
; Function: sub_FFF15FD6
; Address:  0xFFF15FD6 - 0xFFF15FF2 (size=28 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF15C1D (sub_FFF15BE8) [Code_Near_Call]
;   <- 0xFFF15CD3 (sub_FFF15C65) [Code_Near_Call]
;   <- 0xFFF16473 (sub_FFF16403) [Code_Near_Call]
;   <- 0xFFF164DB (sub_FFF1647D) [Code_Near_Call]
; ============================================================================

sub_FFF15FD6:
  ; XREF IN: 0xFFF15C1D(Code_Near_Call), 0xFFF15CD3(Code_Near_Call), 0xFFF16473(Code_Near_Call), 0xFFF164DB(Code_Near_Call)
  FFF15FD6  5B22              movu.b  r2, r2
  FFF15FD8  EF14              mov.l   r1, r4
  FFF15FDA  6613              mov.l   #1, r3
  FFF15FDC  6102              cmp     #0, r2
  FFF15FDE  13                beq.s   loc_FFF15FE1  ; XREF OUT: 0xFFF15FE1:loc_FFF15FE1
  FFF15FDF  6623              mov.l   #2, r3
loc_FFF15FE1:
  ; XREF IN: 0xFFF15FDE(Code_Near_Jump)
  FFF15FE1  FB12E0050000      mov.l   #byte_5E0, r1  ; XREF OUT: 0x000005E0:byte_5E0
  FFF15FE7  B11D              movu.b  5[r1], r5
  FFF15FE9  EC11              mov.l   [r1], r1
  FFF15FEB  EF42              mov.l   r4, r2
  FFF15FED  4B51              add     r5, r1
  FFF15FEF  7F8F              smovf
  FFF15FF1  02                rts
