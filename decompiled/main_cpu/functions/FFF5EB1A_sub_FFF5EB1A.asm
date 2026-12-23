; ============================================================================
; Function: sub_FFF5EB1A
; Address:  0xFFF5EB1A - 0xFFF5EB27 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63B9F (sub_FFF63AAA) [Code_Near_Call]
; ============================================================================

sub_FFF5EB1A:
  ; XREF IN: 0xFFF63B9F(Code_Near_Call)
  FFF5EB1A  FB42BC140000      mov.l   #byte_14BC, r4  ; XREF OUT: 0x000014BC:byte_14BC
  FFF5EB20  EC45              mov.l   [r4], r5
  FFF5EB22  4B15              add     r1, r5
  FFF5EB24  E345              mov.l   r5, [r4]
  FFF5EB26  02                rts
