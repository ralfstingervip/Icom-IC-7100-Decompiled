; ============================================================================
; Function: sub_FFF04A1C
; Address:  0xFFF04A1C - 0xFFF04A25 (size=9 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF03830 (sub_FFF037BC) [Code_Near_Call]
;   <- 0xFFF03DC9 (sub_FFF03D18) [Code_Near_Call]
;   <- 0xFFF105BD (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF1BDA1 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF04A1C:
  ; XREF IN: 0xFFF03830(Code_Near_Call), 0xFFF03DC9(Code_Near_Call), 0xFFF105BD(Code_Near_Call), 0xFFF1BDA1(Code_Near_Call)
  FFF04A1C  FB52FB880000      mov.l   #byte_88FB, r5  ; XREF OUT: 0x000088FB:byte_88FB
  FFF04A22  C351              mov.b   r1, [r5]
  FFF04A24  02                rts
