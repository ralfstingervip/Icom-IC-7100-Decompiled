; ============================================================================
; Function: sub_FFF160A6
; Address:  0xFFF160A6 - 0xFFF160AD (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1603B (sub_FFF15FF2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF15DD7 (sub_FFF15DD7) [Code_Near_Call]
;   -> 0xFFF1604D (sub_FFF1604D) [Code_Near_Jump]
; ============================================================================

sub_FFF160A6:
  ; XREF IN: 0xFFF1603B(Code_Near_Call)
  FFF160A6  3931FD            bsr.w   sub_FFF15DD7  ; XREF OUT: 0xFFF15DD7:sub_FFF15DD7
  FFF160A9  6611              mov.l   #1, r1
  FFF160AB  2EA2              bra.b   sub_FFF1604D  ; XREF OUT: 0xFFF1604D:sub_FFF1604D
