; ============================================================================
; Function: sub_FFF359D1
; Address:  0xFFF359D1 - 0xFFF359DB (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BC8C (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF359D1:
  ; XREF IN: 0xFFF1BC8C(Code_Near_Call)
  FFF359D1  FB428CB10000      mov.l   #byte_B18C, r4  ; XREF OUT: 0x0000B18C:byte_B18C
  FFF359D7  F84400            mov.b   #0, [r4]
  FFF359DA  02                rts
