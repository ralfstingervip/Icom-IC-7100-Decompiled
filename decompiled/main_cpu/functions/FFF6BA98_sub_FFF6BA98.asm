; ============================================================================
; Function: sub_FFF6BA98
; Address:  0xFFF6BA98 - 0xFFF6BAA2 (size=10 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF69509 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF695DC (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69BCD (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6A454 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6BAA9 (sub_FFF6BAA2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BA60 (sub_FFF6BA60) [Code_Near_Jump]
; ============================================================================

sub_FFF6BA98:
  ; XREF IN: 0xFFF69509(Code_Near_Call), 0xFFF695DC(Code_Near_Call), 0xFFF69BCD(Code_Near_Call), 0xFFF6A454(Code_Near_Call), 0xFFF6BAA9(Code_Near_Call)
  FFF6BA98  EF12              mov.l   r1, r2
  FFF6BA9A  FB12CC220000      mov.l   #byte_22CC, r1  ; XREF OUT: 0x000022CC:byte_22CC
  FFF6BAA0  2EC0              bra.b   sub_FFF6BA60  ; XREF OUT: 0xFFF6BA60:sub_FFF6BA60
