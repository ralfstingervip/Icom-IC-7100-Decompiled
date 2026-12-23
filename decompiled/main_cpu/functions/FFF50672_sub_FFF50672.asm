; ============================================================================
; Function: sub_FFF50672
; Address:  0xFFF50672 - 0xFFF50685 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4212C (sub_FFF41F9C) [Code_Near_Call]
; ============================================================================

sub_FFF50672:
  ; XREF IN: 0xFFF4212C(Code_Near_Call)
  FFF50672  FB42C83F0000      mov.l   #byte_3FC8, r4  ; XREF OUT: 0x00003FC8:byte_3FC8
  FFF50678  F84505            mov.w   #5, [r4]
  FFF5067B  FB42C8E90000      mov.l   #byte_E9C8, r4  ; XREF OUT: 0x0000E9C8:byte_E9C8
  FFF50681  F84403            mov.b   #3, [r4]
  FFF50684  02                rts
