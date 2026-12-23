; ============================================================================
; Function: sub_FFF29B19
; Address:  0xFFF29B19 - 0xFFF29B28 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0E60C (sub_FFF0E601) [Code_Near_Call]
; ============================================================================

sub_FFF29B19:
  ; XREF IN: 0xFFF0E60C(Code_Near_Call)
  FFF29B19  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF29B1F  F55502            btst    #5, 2[r5].b
  FFF29B22  FCDB52            scgeu.l r5
  FFF29B25  EF51              mov.l   r5, r1
  FFF29B27  02                rts
