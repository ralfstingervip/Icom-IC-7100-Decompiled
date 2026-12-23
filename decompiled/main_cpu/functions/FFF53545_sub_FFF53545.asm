; ============================================================================
; Function: sub_FFF53545
; Address:  0xFFF53545 - 0xFFF5354F (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BBB2 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF53545:
  ; XREF IN: 0xFFF1BBB2(Code_Near_Call)
  FFF53545  FB42EBEB0000      mov.l   #byte_EBEB, r4  ; XREF OUT: 0x0000EBEB:byte_EBEB
  FFF5354B  F84400            mov.b   #0, [r4]
  FFF5354E  02                rts
