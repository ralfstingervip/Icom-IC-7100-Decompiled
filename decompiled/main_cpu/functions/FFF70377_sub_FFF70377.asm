; ============================================================================
; Function: sub_FFF70377
; Address:  0xFFF70377 - 0xFFF70381 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7167F (sub_FFF7167D) [Code_Near_Call]
; ============================================================================

sub_FFF70377:
  ; XREF IN: 0xFFF7167F(Code_Near_Call)
  FFF70377  FB42B02B0100      mov.l   #byte_12BB0, r4  ; XREF OUT: 0x00012BB0:byte_12BB0
  FFF7037D  F84400            mov.b   #0, [r4]
  FFF70380  02                rts
