; ============================================================================
; Function: sub_FFF6D89D
; Address:  0xFFF6D89D - 0xFFF6D8A4 (size=7 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5ECE1 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F23A (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF6361E (sub_FFF6357E) [Code_Near_Call]
; ============================================================================

sub_FFF6D89D:
  ; XREF IN: 0xFFF5ECE1(Code_Near_Call), 0xFFF5F23A(Code_Near_Call), 0xFFF6361E(Code_Near_Call)
  FFF6D89D  FB12E0250000      mov.l   #byte_25E0, r1  ; XREF OUT: 0x000025E0:byte_25E0
  FFF6D8A3  02                rts
