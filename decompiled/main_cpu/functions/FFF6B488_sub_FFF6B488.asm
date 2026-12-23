; ============================================================================
; Function: sub_FFF6B488
; Address:  0xFFF6B488 - 0xFFF6B491 (size=9 bytes, chunks=1)
; Callers (16):
;   <- 0xFFF332B2 (sub_FFF3324E) [Code_Near_Call]
;   <- 0xFFF3B13D (sub_FFF3B12E) [Code_Near_Call]
;   <- 0xFFF67BD0 (sub_FFF67B96) [Code_Near_Call]
;   <- 0xFFF68067 (sub_FFF67B96) [Code_Near_Call]
;   <- 0xFFF69530 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69550 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF6967A (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69715 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69B8D (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6A3E0 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A42B (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A5B8 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6B304 (sub_FFF6B22F) [Code_Near_Call]
;   <- 0xFFF6B679 (sub_FFF6B639) [Code_Near_Call]
;   <- 0xFFF6B6CB (sub_FFF6B68D) [Code_Near_Call]
;   <- 0xFFF6BC9B (sub_FFF6BC85) [Code_Near_Call]
; ============================================================================

sub_FFF6B488:
  ; XREF IN: 0xFFF332B2(Code_Near_Call), 0xFFF3B13D(Code_Near_Call), 0xFFF67BD0(Code_Near_Call), 0xFFF68067(Code_Near_Call), 0xFFF69530(Code_Near_Call), 0xFFF69550(Code_Near_Call), 0xFFF6967A(Code_Near_Call), 0xFFF69715(Code_Near_Call), ... (+8)
  FFF6B488  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B48E  5C41              movu.w  [r4], r1
  FFF6B490  02                rts
