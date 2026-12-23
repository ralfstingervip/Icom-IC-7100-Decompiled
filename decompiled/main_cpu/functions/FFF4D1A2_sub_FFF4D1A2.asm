; ============================================================================
; Function: sub_FFF4D1A2
; Address:  0xFFF4D1A2 - 0xFFF4D1B1 (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4C8A6 (sub_FFF4C857) [Code_Near_Call]
;   <- 0xFFF4C93A (sub_FFF4C92A) [Code_Near_Call]
; ============================================================================

sub_FFF4D1A2:
  ; XREF IN: 0xFFF4C8A6(Code_Near_Call), 0xFFF4C93A(Code_Near_Call)
  FFF4D1A2  FB42C8120000      mov.l   #byte_12C8, r4  ; XREF OUT: 0x000012C8:byte_12C8
  FFF4D1A8  5B11              movu.b  r1, r1
  FFF4D1AA  FE6141            mov.l   [r1, r4], r1
  FFF4D1AD  751164            mul     #64h, r1 ; 'd'
  FFF4D1B0  02                rts
