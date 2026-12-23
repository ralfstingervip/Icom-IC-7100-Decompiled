; ============================================================================
; Function: sub_FFF4DF2A
; Address:  0xFFF4DF2A - 0xFFF4DF46 (size=28 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0A439 (sub_FFF0A3BA) [Code_Near_Call]
;   <- 0xFFF4DC0C (sub_FFF4DBF6) [Code_Near_Call]
;   <- 0xFFF4DF54 (sub_FFF4DF46) [Code_Near_Call]
;   <- 0xFFF4DFCF (sub_FFF4DF92) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF4DF2A:
  ; XREF IN: 0xFFF0A439(Code_Near_Call), 0xFFF4DC0C(Code_Near_Call), 0xFFF4DF54(Code_Near_Call), 0xFFF4DFCF(Code_Near_Jump)
  FFF4DF2A  5B24              movu.b  r2, r4
  FFF4DF2C  6603              mov.l   #0, r3
  FFF4DF2E  6014              sub     #1, r4
  FFF4DF30  751414            mul     #14h, r4
  FFF4DF33  7335B9B501        add     #1B5B9h, r3, r5
  FFF4DF38  EF12              mov.l   r1, r2
  FFF4DF3A  FF2154            add     r5, r4, r1
  FFF4DF3D  4331              sub     r3, r1
  FFF4DF3F  754314            mov.l   #14h, r3
  FFF4DF42  040B96FC          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
